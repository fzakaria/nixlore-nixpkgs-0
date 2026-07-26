From: "ETCaton" <ETCaton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: sage
Date: Sun, 26 Jul 2026 23:50:38 +0000
Message-ID: <546123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546123
X-GitHub-Login: ETCaton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

This feels a little flakey but there's no particular steps needed; it either times out (hangs) or fails

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/339305283

### Relevant log output
```console
../../../../store/109a9x68571galxny1ck3z22z0snvigl-sage-with-env-10.9/bin/sage -t --long --warn-long 30.0 --random-seed=126546099148516864847034192146191965743 /nix/store/nkd5xy7nkflmhslqzw15v4fm97iac65v-sage-src-10.9/src/doc/en/thematic_tutorials/explicit_methods_in_number_theory/elliptic_curves.rst
    SignalError in doctesting framework
**********************************************************************

Tests run before exception:
sage: EllipticCurve('5077a1') ## line 20 ##
Elliptic Curve defined by y^2 + y = x^3 - 7*x + 6 over Rational Field
sage: C = CremonaDatabase() ## line 22 ##
sage: C[37]['allcurves'] ## line 23 ##
{'a1': [[0, 0, 1, -1, 0], 1, 1],
 'b1': [[0, 1, 1, -23, -50], 0, 3],
 'b2': [[0, 1, 1, -1873, -31833], 0, 1],
 'b3': [[0, 1, 1, -3, 1], 0, 3]}
sage: C.isogeny_class('37b') ## line 28 ##
[Elliptic Curve defined by y^2 + y = x^3 + x^2 - 23*x - 50 over Rational Field,
 Elliptic Curve defined by y^2 + y = x^3 + x^2 - 1873*x - 31833 over Rational Field,
 Elliptic Curve defined by y^2 + y = x^3 + x^2 - 3*x + 1 over Rational Field]
sage: sig_on_count() # check sig_on/off pairings (virtual doctest) ## line 32 ##
0
sage: v = cremona_optimal_curves([11..37]) ## line 49 ##
sage: w = [E.plot(thickness=10,rgbcolor=(random(),random(),random())) for E in v] ## line 50 ##
sage: graphics_array(w, 4, 5).show(axes=False) ## line 51 ##
sage: sig_on_count() # check sig_on/off pairings (virtual doctest) ## line 54 ##
0
sage: k = GF(next_prime(10^20)) ## line 102 ##
sage: E = EllipticCurve_from_j(k.random_element()) ## line 110 ##
sage: E.cardinality()                   # random, less than a second ## line 111 ##
99999999994503749460
sage: sig_on_count() # check sig_on/off pairings (virtual doctest) ## line 114 ##
0
sage: E = EllipticCurve('389a') ## line 141 ##
sage: E.padic_regulator(5, 10) ## line 142 ##
5^2 + 2*5^3 + 2*5^4 + 4*5^5 + 3*5^6 + 4*5^7 + 3*5^8 + 5^9 + O(5^11)
sage: E.padic_regulator(997, 10) ## line 144 ##

**********************************************************************
Traceback (most recent call last):
  File "/nix/store/yvh9d3wcvrgjifi0ar30ry7d544plif8-python3-3.14.6-env/lib/python3.14/site-packages/sage/doctest/forker.py", line 2646, in __call__
    doctests, extras = self._run(runner, options, results)
                       ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/yvh9d3wcvrgjifi0ar30ry7d544plif8-python3-3.14.6-env/lib/python3.14/site-packages/sage/doctest/forker.py", line 2694, in _run
    result = runner.run(test)
  File "/nix/store/yvh9d3wcvrgjifi0ar30ry7d544plif8-python3-3.14.6-env/lib/python3.14/site-packages/sage/doctest/forker.py", line 916, in run
    return self._run(test, compileflags, out)
           ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/yvh9d3wcvrgjifi0ar30ry7d544plif8-python3-3.14.6-env/lib/python3.14/site-packages/sage/doctest/forker.py", line 724, in _run
    self.compile_and_execute(example, compiler, test.globs)
    ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/yvh9d3wcvrgjifi0ar30ry7d544plif8-python3-3.14.6-env/lib/python3.14/site-packages/sage/doctest/forker.py", line 1148, in compile_and_execute
    exec(compiled, globs)
    ~~~~^^^^^^^^^^^^^^^^^
  File "<doctest doc.en.thematic_tutorials.explicit_methods_in_number_theory.elliptic_curves[2]>", line 1, in <module>
  File "/nix/store/yvh9d3wcvrgjifi0ar30ry7d544plif8-python3-3.14.6-env/lib/python3.14/site-packages/sage/schemes/elliptic_curves/padics.py", line 336, in padic_regulator
    height = self.padic_height(p, prec, check_hypotheses=False)
  File "/nix/store/yvh9d3wcvrgjifi0ar30ry7d544plif8-python3-3.14.6-env/lib/python3.14/site-packages/sage/schemes/elliptic_curves/padics.py", line 819, in padic_height
    sigma = self.padic_sigma(p, adjusted_prec, check_hypotheses=False)
  File "/nix/store/yvh9d3wcvrgjifi0ar30ry7d544plif8-python3-3.14.6-env/lib/python3.14/site-packages/sage/schemes/elliptic_curves/padics.py", line 1147, in padic_sigma
    E2 = self.padic_E2(p, N-2, check_hypotheses=False)
  File "/nix/store/yvh9d3wcvrgjifi0ar30ry7d544plif8-python3-3.14.6-env/lib/python3.14/site-packages/sage/schemes/elliptic_curves/padics.py", line 1541, in padic_E2
    frob_p = X.matrix_of_frobenius(p, prec, check, check_hypotheses, algorithm).change_ring(Integers(p**prec))
             ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/yvh9d3wcvrgjifi0ar30ry7d544plif8-python3-3.14.6-env/lib/python3.14/site-packages/sage/schemes/elliptic_curves/padics.py", line 1689, in matrix_of_frobenius
    frob_p = sage.schemes.hyperelliptic_curves.hypellfrob.hypellfrob(p, prec, Q)
  File "sage/schemes/hyperelliptic_curves/hypellfrob.pyx", line 239, in sage.schemes.hyperelliptic_curves.hypellfrob.hypellfrob
    sig_on()
cysignals.signals.SignalError: Segmentation fault
...
    Killed due to abort
**********************************************************************

Tests run before process (pid=3811) failed:
sage: Q.<i,j,k> = QuaternionAlgebra(QQ, -5, -2) ## line 32 ##
sage: Q == loads(dumps(Q)) ## line 33 ##
True
sage: sig_on_count() # check sig_on/off pairings (virtual doctest) ## line 35 ##
0
sage: QuaternionAlgebra(-2,-3) ## line 139 ##
Quaternion Algebra (-2, -3) with base ring Rational Field
sage: QuaternionAlgebra(GF(5)(2), GF(5)(3)) ## line 141 ##
Quaternion Algebra (2, 3) with base ring Finite Field of size 5
sage: QuaternionAlgebra(2, GF(5)(3)) ## line 143 ##
Quaternion Algebra (2, 3) with base ring Finite Field of size 5
sage: QuaternionAlgebra(QQ[sqrt(2)](-1), -5) ## line 145 ##
Quaternion Algebra (-1, -5) with base ring Number Field in sqrt2 with defining polynomial x^2 - 2 with sqrt2 = 1.414213562373095?
sage: QuaternionAlgebra(sqrt(-1), sqrt(-3)) ## line 148 ##
Quaternion Algebra (I, sqrt(-3)) with base ring Symbolic Ring
sage: QuaternionAlgebra(1r,1) ## line 150 ##
Quaternion Algebra (1, 1) with base ring Rational Field
sage: A.<t> = ZZ[] ## line 152 ##
sage: QuaternionAlgebra(-1, t) ## line 153 ##
Quaternion Algebra (-1, t) with base ring Fraction Field of Univariate Polynomial Ring in t over Integer Ring
sage: QuaternionAlgebra(1r,1) ## line 163 ##
Quaternion Algebra (1, 1) with base ring Rational Field
sage: QuaternionAlgebra(1,1.0r) ## line 165 ##
Quaternion Algebra (1.00000000000000, 1.00000000000000) with base ring Real Field with 53 bits of precision
sage: QuaternionAlgebra(0,0) ## line 168 ##
sage: QuaternionAlgebra(GF(2)(1),1) ## line 173 ##
sage: a = PermutationGroupElement([1,2,3]) ## line 177 ##
sage: QuaternionAlgebra(a, a) ## line 178 ##
sage: QuaternionAlgebra(QQ, -7, -21) ## line 186 ##
Quaternion Algebra (-7, -21) with base ring Rational Field
sage: QuaternionAlgebra(QQ[sqrt(2)], -2, -3) ## line 188 ##
Quaternion Algebra (-2, -3) with base ring Number Field in sqrt2 with defining polynomial x^2 - 2 with sqrt2 = 1.414213562373095?
sage: QuaternionAlgebra(1) ## line 195 ##
Quaternion Algebra (-1, 1) with base ring Rational Field
sage: QuaternionAlgebra(2) ## line 197 ##
Quaternion Algebra (-1, -1) with base ring Rational Field
sage: QuaternionAlgebra(7) ## line 199 ##
Quaternion Algebra (-1, -7) with base ring Rational Field
sage: QuaternionAlgebra(2*3*5*7) ## line 201 ##
Quaternion Algebra (-22, 210) with base ring Rational Field
sage: QuaternionAlgebra(QQ, [2, 3], [0]) ## line 208 ##
Quaternion Algebra (-1, 3) with base ring Rational Field
sage: QuaternionAlgebra(QQ, [2, 3], [1/2]) ## line 210 ##
sage: x = polygen(ZZ, 'x') ## line 215 ##
sage: K.<w> = NumberField(x^2 - x - 1) ## line 216 ##
sage: P = K.prime_above(2) ## line 217 ##
sage: Q = K.prime_above(3) ## line 218 ##
sage: A = QuaternionAlgebra(K, [P, Q], [0, 0]) ## line 219 ##
sage: A.discriminant() ## line 220 ##
Fractional ideal (6)
sage: A = QuaternionAlgebra(K, [P, Q], [1/2, 0]) ## line 222 ##
sage: QuaternionAlgebra(RR, [], []) ## line 230 ##
sage: QuaternionAlgebra(QuadraticField(5), [], [0]) ## line 238 ##
sage: QuaternionAlgebra(QuadraticField(5), [], [0, 1]) ## line 246 ##
sage: QuaternionAlgebra(QuadraticField(5), ['water', 2], []) ## line 254 ##
sage: type(QuaternionAlgebra(-1, -3).0) ## line 263 ##
<class 'sage.algebras.quatalg.quaternion_algebra_element.QuaternionAlgebraElement_rational_field'>
sage: type(QuaternionAlgebra(-1, -3/2).0) ## line 265 ##
<class 'sage.algebras.quatalg.quaternion_algebra_element.QuaternionAlgebraElement_generic'>
sage: A = QuaternionAlgebra(2, 3); A ## line 270 ##
Quaternion Algebra (2, 3) with base ring Rational Field
sage: B = QuaternionAlgebra(GF(5)(2), GF(5)(3)); B ## line 272 ##
Quaternion Algebra (2, 3) with base ring Finite Field of size 5
sage: A is QuaternionAlgebra(2, 3) ## line 274 ##
True
sage: B is QuaternionAlgebra(GF(5)(2), GF(5)(3)) ## line 276 ##
True
sage: Q = QuaternionAlgebra(2); Q ## line 278 ##
Quaternion Algebra (-1, -1) with base ring Rational Field
sage: Q is QuaternionAlgebra(QQ, -1, -1) ## line 280 ##
True
sage: Q is QuaternionAlgebra(-1, -1) ## line 282 ##
True
sage: Q.<ii,jj,kk> = QuaternionAlgebra(15); Q.variable_names() ## line 284 ##
('ii', 'jj', 'kk')
sage: QuaternionAlgebra(15).variable_names() ## line 286 ##
('i', 'j', 'k')
sage: Q = QuaternionAlgebra(-1, -1); Q ## line 294 ##
Quaternion Algebra (-1, -1) with base ring Rational Field
sage: parent(Q._a) ## line 296 ##
Rational Field
sage: parent(Q._b) ## line 298 ##
Rational Field
sage: x = polygen(ZZ, 'x') ## line 304 ##
sage: K.<v> = NumberField(-3*x^5 - 11*x^4 - 4*x^3 + 1) ## line 305 ##
sage: inv_arch = [1/2, 0, 1/2] ## line 306 ##
sage: emb_arch = K.embeddings(AA)[0:3:2] ## line 307 ##
sage: ram = QuaternionAlgebra(K, [], inv_arch).ramified_places() ## line 308 ##
sage: ram[0] == [] and ram[1] == emb_arch ## line 309 ##
True
sage: x = polygen(ZZ, 'x') ## line 315 ##
sage: K.<j> = NumberField(5*x^4 - 50*x^2 + 5) ## line 316 ##
sage: P = K.prime_above(2) ## line 317 ##
sage: Q = K.prime_above(5) ## line 318 ##
sage: inv_arch = [1/2, 1/2, 0, 0] ## line 319 ##
sage: emb_arch = K.embeddings(AA)[0:2] ## line 320 ##
sage: ram = QuaternionAlgebra(K, [P, Q], inv_arch).ramified_places() ## line 321 ##
sage: set(ram[0]) == set([P,Q]) and ram[1] == emb_arch ## line 322 ##
True
sage: sig_on_count() # check sig_on/off pairings (virtual doctest) ## line 324 ##
0
sage: QuaternionAlgebra.create_key(-1,-1) ## line 331 ##
(Rational Field, -1, -1, ('i', 'j', 'k'))
sage: sig_on_count() # check sig_on/off pairings (virtual doctest) ## line 333 ##
0
sage: QuaternionAlgebra.create_object("6.0", (QQ, -1, -1, ('i', 'j', 'k'))) ## line 448 ##
Quaternion Algebra (-1, -1) with base ring Rational Field
sage: sig_on_count() # check sig_on/off pairings (virtual doctest) ## line 450 ##
0
sage: sage.algebras.quatalg.quaternion_algebra.QuaternionAlgebra_abstract(QQ)._repr_() ## line 467 ##
'Quaternion Algebra with base ring Rational Field'
sage: sig_on_count() # check sig_on/off pairings (virtual doctest) ## line 469 ##
0
sage: Q.<i,j,k> = QuaternionAlgebra(-5, -2) ## line 482 ##
sage: Q.ngens() ## line 483 ##
3
sage: Q.gens() ## line 485 ##
(i, j, k)
sage: sig_on_count() # check sig_on/off pairings (virtual doctest) ## line 487 ##
0
sage: Q.<i,j,k> = QuaternionAlgebra(-5, -2) ## line 498 ##
sage: Q.basis() ## line 499 ##
(1, i, j, k)
sage: Q.<xyz,abc,theta> = QuaternionAlgebra(GF(9,'a'),-5,-2) ## line 502 ##
sage: Q.basis() ## line 503 ##
(1, xyz, abc, theta)
sage: Q.basis() is Q.basis() ## line 508 ##
True
sage: sig_on_count() # check sig_on/off pairings (virtual doctest) ## line 510 ##
0
sage: Q.<i,j,k> = QuaternionAlgebra(-5,-19) ## line 527 ##
sage: Q.inner_product_matrix() ## line 528 ##
[  2   0   0   0]
[  0  10   0   0]
[  0   0  38   0]
[  0   0   0 190]
sage: R.<a,b> = QQ[]; Q.<i,j,k> = QuaternionAlgebra(Frac(R),a,b) ## line 536 ##
sage: Q.gram_matrix() ## line 537 ##
[    2     0     0     0]
[    0  -2*a     0     0]
[    0     0  -2*b     0]
[    0     0     0 2*a*b]
sage: sig_on_count() # check sig_on/off pairings (virtual doctest) ## line 542 ##
0
sage: QuaternionAlgebra(-5, -2).is_division_algebra() ## line 560 ##
True
sage: QuaternionAlgebra(2,9).is_division_algebra() ## line 562 ##
False
sage: K.<z> = QuadraticField(3) ## line 564 ##
sage: QuaternionAlgebra(K, 1+z, 3-z).is_division_algebra() ## line 565 ##
False
sage: L = QuadraticField(5) ## line 572 ##
sage: A = QuaternionAlgebra(L, -1, -1) ## line 573 ##
sage: A.discriminant() ## line 574 ##
Fractional ideal (1)
sage: A.is_division_algebra() ## line 576 ##
True
sage: QuaternionAlgebra(RR(2.),1).is_division_algebra() ## line 581 ##
sage: sig_on_count() # check sig_on/off pairings (virtual doctest) ## line 585 ##
0
sage: QuaternionAlgebra(-5, -2).is_matrix_ring() ## line 601 ##
False
sage: QuaternionAlgebra(2, 9).is_matrix_ring() ## line 603 ##
True
sage: K.<z> = QuadraticField(3) ## line 605 ##
sage: QuaternionAlgebra(K, 1+z, 3-z).is_matrix_ring() ## line 606 ##
True
sage: L = QuadraticField(5) ## line 613 ##
sage: A = QuaternionAlgebra(L, -1, -1) ## line 614 ##
sage: A.discriminant() ## line 615 ##
Fractional ideal (1)
sage: A.is_matrix_ring() ## line 617 ##
False
sage: QuaternionAlgebra(RR(2.),1).is_matrix_ring() ## line 622 ##
sage: sig_on_count() # check sig_on/off pairings (virtual doctest) ## line 626 ##
0
sage: Q.<i,j,k> = QuaternionAlgebra(-3, -7) ## line 640 ##
sage: Q.is_exact() ## line 641 ##
True
sage: Q.<i,j,k> = QuaternionAlgebra(Qp(7), -3, -7) ## line 643 ##
sage: Q.is_exact() ## line 644 ##
False
sage: sig_on_count() # check sig_on/off pairings (virtual doctest) ## line 646 ##
0
sage: Q.<i,j,k> = QuaternionAlgebra(-3, -7) ## line 656 ##
sage: Q.is_field() ## line 657 ##
False
sage: sig_on_count() # check sig_on/off pairings (virtual doctest) ## line 659 ##
0
sage: Q.<i,j,k> = QuaternionAlgebra(-3, -7) ## line 671 ##
sage: Q.is_finite() ## line 672 ##
False
sage: Q.<i,j,k> = QuaternionAlgebra(GF(5), -3, -7) ## line 674 ##
sage: Q.is_finite() ## line 675 ##
True
sage: sig_on_count() # check sig_on/off pairings (virtual doctest) ## line 677 ##
0
sage: Q.<i,j,k> = QuaternionAlgebra(-3, -7) ## line 687 ##
sage: Q.is_integral_domain() ## line 688 ##
False
sage: sig_on_count() # check sig_on/off pairings (virtual doctest) ## line 690 ##
0
sage: Q.<i,j,k> = QuaternionAlgebra(-3, -7) ## line 700 ##
sage: Q.is_noetherian() ## line 701 ##
True
sage: sig_on_count() # check sig_on/off pairings (virtual doctest) ## line 703 ##
0
sage: Q.<i,j,k> = QuaternionAlgebra(-3, -7) ## line 713 ##
sage: Q.order() ## line 714 ##
+Infinity
sage: Q.<i,j,k> = QuaternionAlgebra(GF(5), -3, -7) ## line 716 ##
sage: Q.order() ## line 717 ##
625
sage: sig_on_count() # check sig_on/off pairings (virtual doctest) ## line 719 ##
0
sage: g = QuaternionAlgebra(QQ[sqrt(2)], -3, 7).random_element() ## line 731 ##
sage: g.parent() is QuaternionAlgebra(QQ[sqrt(2)], -3, 7) ## line 732 ##
True
sage: g = QuaternionAlgebra(-3, 19).random_element() ## line 734 ##
sage: g.parent() is QuaternionAlgebra(-3, 19) ## line 735 ##
True
sage: g = QuaternionAlgebra(GF(17)(2), 3).random_element() ## line 737 ##
sage: g.parent() is QuaternionAlgebra(GF(17)(2), 3) ## line 738 ##
True
sage: g = QuaternionAlgebra(-3,19).random_element(10^6, 10^6) ## line 743 ##
sage: for h in g:
....:     assert h.numerator() in range(-10^6, 10^6 + 1)
....:     assert h.denominator() in range(10^6 + 1) ## line 744 ##
sage: g = QuaternionAlgebra(-3,19).random_element(5, 4) ## line 748 ##
sage: for h in g:
....:     assert h.numerator() in range(-5, 5 + 1)
....:     assert h.denominator() in range(4 + 1) ## line 749 ##
sage: sig_on_count() # check sig_on/off pairings (virtual doctest) ## line 752 ##
0
sage: A.<t> = LaurentPolynomialRing(GF(3)) ## line 766 ##
sage: B = QuaternionAlgebra(A, -1, t) ## line 767 ##
sage: B.free_module() ## line 768 ##
Ambient free quadratic module of rank 4 over the principal ideal domain Univariate Laurent Polynomial Ring in t over Finite Field of size 3
Inner product matrix:
[2 0 0 0]
[0 2 0 0]
[0 0 t 0]
[0 0 0 t]
sage: QuaternionAlgebra(-3,19).vector_space() ## line 776 ##
Ambient quadratic space of dimension 4 over Rational Field
Inner product matrix:
[   2    0    0    0]
[   0    6    0    0]
[   0    0  -38    0]
[   0    0    0 -114]
sage: sig_on_count() # check sig_on/off pairings (virtual doctest) ## line 783 ##
0
sage: QuaternionAlgebra(QQ, -7, -21)  # indirect doctest ## line 808 ##
Quaternion Algebra (-7, -21) with base ring Rational Field
sage: sig_on_count() # check sig_on/off pairings (virtual doctest) ## line 810 ##
0
sage: Q.<i,j,k> = QuaternionAlgebra(QQ, -1, -2) ## line 820 ##
sage: a = Q(2/3); a ## line 821 ##
2/3
...
```
### Additional context

It looks like a ton of doctests are failing; I copied some but the log is full of them

### System metadata

fetching path input 'path:/nix/store/swsq9fz5xzbzqd2864z9k0xkq009cpg6-source'
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.5.0, macOS 26.5.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: aarch64-darwin
Additional system types: x86_64-darwin
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/etcaton/.config/nix/nix.conf:/Users/etcaton/.nix-profile/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/4dw2mganmnsxy31wyjll1vrn3gp5x345-lix-2.95.2/share`
 - nixpkgs: `/nix/store/swsq9fz5xzbzqd2864z9k0xkq009cpg6-source`

### Notify maintainers

Last I remember I can't ping teams; if someone could ping the maintainer team that'd be helpful

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/546123
