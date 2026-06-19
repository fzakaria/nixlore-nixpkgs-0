From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Gfan: 0.6.2->0.7, license update
Date: Fri, 19 Jun 2026 04:38:22 +0000
Message-ID: <531438.c4748532969@nixpkgs.nixlore.dev>
In-Reply-To: <531438@nixpkgs.nixlore.dev>
References: <531438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531438#issuecomment-4748532969
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the patch one would have the following error. My guess is that we ended up encountering an `int64_t` somewhere in the code path, as `int64_t` is `long long` on macOS but `long int` on Linux. From that perspective, the patch from Macaulay2's Homebrew tap (which I didn't even know existed!) seems like the more robust solution.
```shell
src/gfanlib_circuittableint.h:617:12: error: implicit instantiation of undefined template 'gfan::MyMakeUnsigned<long long>'
  617 |                 typename MyMakeUnsigned<longword>::type positiveResultBoundTimesD=extMul(negabs(s).v,boundA.v);
      |                          ^
src/gfanlib_tableau.h:466:15: note: in instantiation of member function 'gfan::CircuitTableIntPOD<int, long long>::scaleVector' requested here
  466 |                                                         mvtyp::scaleVector(&combinedMatrix[k][0],combinedMatrix[i][j],divisorObject,getWidth(),boundK)
      |                                                                ^
src/gfanlib_tableau.h:554:20: note: in instantiation of member function 'gfan::Tableau<gfan::CircuitTableInt32>::exchange' requested here
  554 |                         Tableau<mvtyp>::exchange(i,j);
      |                                         ^
src/gfanlib_tableau.h:1093:12: note: in instantiation of member function 'gfan::GeneratedCone<gfan::CircuitTableInt32>::exchange' requested here
 1093 |                                         this->exchange(i,j);
      |                                               ^
src/gfanlib_tableau.h:1722:5: note: in instantiation of member function 'gfan::GeneratedCone<gfan::CircuitTableInt32>::findOrthogonalComplementAndDimension' requested here
 1722 |                                 findOrthogonalComplementAndDimension();
      |                                 ^
src/gfanlib_tableau.h:1889:4: note: in instantiation of member function 'gfan::GeneratedCone<gfan::CircuitTableInt32>::ensureStateAsMinimum' requested here
 1889 |                         ensureStateAsMinimum(2);
      |                         ^
src/gfanlib_tableau.h:2548:20: note: in instantiation of member function 'gfan::GeneratedCone<gfan::CircuitTableInt32>::getGenericSupportingHyperplane' requested here
 2548 |                         return dualCone.getGenericSupportingHyperplane(mr);
      |                                         ^
src/divisionobject.h:676:28: note: in instantiation of member function 'gfan::Cone<gfan::CircuitTableInt32>::getRelativeInteriorPoint' requested here
  676 |         return toIntegerVector(C2.getRelativeInteriorPoint());
      |                                   ^
src/gfanlib_circuittableint.h:25:29: note: template is declared here
   25 |   template<typename> struct MyMakeUnsigned;
      |                             ^
```
