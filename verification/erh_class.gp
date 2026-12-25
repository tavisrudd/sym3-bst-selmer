\\ GRH-certified class-group replay for the three BST degree-24 character fields.
\\ Uses PARI bnfinit(f, 1, [0.3, 4]), verifying all prime ideals up to the
\\ Grenie-Molteni uniform GRH bound 4 * (log |D_M|)^2 together with PARI's
\\ analytic Euler-product check for h_M * R_M (requires ERH for the Hilbert
\\ class field H_M of M, i.e., for zeta_M and all characters of Cl(M), and RH
\\ for zeta(s)).

{
default(breakloop, 0);
data = read("witnesses.txt");

for(idx = 1, #data,
  name = data[idx][1];
  f = data[idx][4];
  bnf = bnfinit(f, 1, [0.3, 4]);
  if(bnf.cyc != [2] || bnf.no != 2, error("ERH class group mismatch"));
  print(name, ": PASS (Grenie-Molteni GRH c2=4 bnfinit cyc=", bnf.cyc, ", h=", bnf.no, ", Cl[5]=0)");
);
}
quit
