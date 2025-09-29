From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gap: 4.14.0 -> 4.15.1
Date: Mon, 29 Sep 2025 11:49:24 +0000
Message-ID: <447048.c3346514913@nixpkgs.nixlore.dev>
In-Reply-To: <447048@nixpkgs.nixlore.dev>
References: <447048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447048#issuecomment-3346514913
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many new test failures on Sage, and a test which now takes almost 10 minutes to run on a fast computer:

```
sage -t --long --warn-long 30.0 --random-seed=48470199707196632862320241923438074047 /nix/store/lcqvpnmfb5p7j07wzxialg4315qv2k1p-sage-src-10.6/src/sage/schemes/elliptic_curves/descent_two_isogeny.pyx
    Killed due to segmentation fault
**********************************************************************

Tests run before process (pid=74823) failed:
sage: from sage.schemes.elliptic_curves.descent_two_isogeny import test_valuation as tv ## line 61 ##
sage: for i in [1..20]:
....:     print('{:>10} {} {} {}'.format(str(factor(i)), tv(i,2), tv(i,3), tv(i,5))) ## line 62 ##
         1 0 0 0
         2 1 0 0
         3 0 1 0
       2^2 2 0 0
         5 0 0 1
     2 * 3 1 1 0
         7 0 0 0
       2^3 3 0 0
       3^2 0 2 0
     2 * 5 1 0 1
        11 0 0 0
   2^2 * 3 2 1 0
        13 0 0 0
     2 * 7 1 0 0
     3 * 5 0 1 1
       2^4 4 0 0
        17 0 0 0
   2 * 3^2 1 2 0
        19 0 0 0
   2^2 * 5 2 0 1
sage: sig_on_count() # check sig_on/off pairings (virtual doctest) ## line 84 ##
0
sage: from sage.schemes.elliptic_curves.descent_two_isogeny import test_padic_square as ps ## line 123 ##
sage: for i in [1..300]:
....:     for p in prime_range(100):
....:          if Qp(p)(i).is_square() != bool(ps(i,p)):
....:              print(i, p) ## line 124 ##
sage: sig_on_count() # check sig_on/off pairings (virtual doctest) ## line 128 ##
0
sage: from sage.schemes.elliptic_curves.descent_two_isogeny import test_qpls as tq ## line 920 ##
sage: tq(1,2,3,4,5,7) ## line 921 ##
1
sage: sig_on_count() # check sig_on/off pairings (virtual doctest) ## line 923 ##
0
sage: from sage.schemes.elliptic_curves.descent_two_isogeny import test_els ## line 996 ##
sage: for _ in range(1000):
....:     a,b,c,d,e = randint(1,1000), randint(1,1000), randint(1,1000), randint(1,1000), randint(1,1000)
....:     if pari.Pol([a,b,c,d,e]).hyperellratpoints(1000, 1):
....:         try:
....:             if not test_els(a,b,c,d,e):
....:                 print("This never happened", a, b, c, d, e)
....:         except ValueError:
....:             continue ## line 997 ##
------------------------------------------------------------------------
sage -t --long --warn-long 30.0 --random-seed=48470199707196632862320241923438074047 /nix/store/lcqvpnmfb5p7j07wzxialg4315qv2k1p-sage-src-10.6/src/sage/groups/libgap_morphism.py
**********************************************************************
File "/nix/store/lcqvpnmfb5p7j07wzxialg4315qv2k1p-sage-src-10.6/src/sage/groups/libgap_morphism.py", line 452, in sage.groups.libgap_morphism.GroupMorphism_libgap._call_
Warning: slow doctest:
    f = O.hom([r*x*r_ for x in O.gens()])  # long time (19s on sage.math, 2011)
Test ran for 521.46s cpu, 524.36s wall
Check ran for 0.00s cpu, 0.00s wall
    [209 tests, 524.92s wall]
----------------------------------------------------------------------
sage -t --long --warn-long 30.0 --random-seed=48470199707196632862320241923438074047 /nix/store/lcqvpnmfb5p7j07wzxialg4315qv2k1p-sage-src-10.6/src/doc/en/constructions/rep_theory.rst  # 7 doctests failed
sage -t --long --warn-long 30.0 --random-seed=48470199707196632862320241923438074047 /nix/store/lcqvpnmfb5p7j07wzxialg4315qv2k1p-sage-src-10.6/src/doc/de/tutorial/tour_groups.rst  # 1 doctest failed
sage -t --long --warn-long 30.0 --random-seed=48470199707196632862320241923438074047 /nix/store/lcqvpnmfb5p7j07wzxialg4315qv2k1p-sage-src-10.6/src/doc/en/thematic_tutorials/lie/weyl_groups.rst  # 2 doctests failed
sage -t --long --warn-long 30.0 --random-seed=48470199707196632862320241923438074047 /nix/store/lcqvpnmfb5p7j07wzxialg4315qv2k1p-sage-src-10.6/src/doc/en/tutorial/tour_groups.rst  # 1 doctest failed
sage -t --long --warn-long 30.0 --random-seed=48470199707196632862320241923438074047 /nix/store/lcqvpnmfb5p7j07wzxialg4315qv2k1p-sage-src-10.6/src/doc/es/tutorial/tour_groups.rst  # 1 doctest failed
sage -t --long --warn-long 30.0 --random-seed=48470199707196632862320241923438074047 /nix/store/lcqvpnmfb5p7j07wzxialg4315qv2k1p-sage-src-10.6/src/doc/fr/tutorial/tour_groups.rst  # 1 doctest failed
sage -t --long --warn-long 30.0 --random-seed=48470199707196632862320241923438074047 /nix/store/lcqvpnmfb5p7j07wzxialg4315qv2k1p-sage-src-10.6/src/doc/ja/tutorial/tour_groups.rst  # 1 doctest failed
sage -t --long --warn-long 30.0 --random-seed=48470199707196632862320241923438074047 /nix/store/lcqvpnmfb5p7j07wzxialg4315qv2k1p-sage-src-10.6/src/doc/pt/tutorial/tour_groups.rst  # 1 doctest failed
sage -t --long --warn-long 30.0 --random-seed=48470199707196632862320241923438074047 /nix/store/lcqvpnmfb5p7j07wzxialg4315qv2k1p-sage-src-10.6/src/sage/algebras/lie_algebras/bgg_resolution.py  # 3 doctests failed
sage -t --long --warn-long 30.0 --random-seed=48470199707196632862320241923438074047 /nix/store/lcqvpnmfb5p7j07wzxialg4315qv2k1p-sage-src-10.6/src/doc/ru/tutorial/tour_groups.rst  # 1 doctest failed
sage -t --long --warn-long 30.0 --random-seed=48470199707196632862320241923438074047 /nix/store/lcqvpnmfb5p7j07wzxialg4315qv2k1p-sage-src-10.6/src/sage/combinat/root_system/hecke_algebra_representation.py  # 2 doctests failed
sage -t --long --warn-long 30.0 --random-seed=48470199707196632862320241923438074047 /nix/store/lcqvpnmfb5p7j07wzxialg4315qv2k1p-sage-src-10.6/src/sage/combinat/root_system/root_system.py  # 2 doctests failed
sage -t --long --warn-long 30.0 --random-seed=48470199707196632862320241923438074047 /nix/store/lcqvpnmfb5p7j07wzxialg4315qv2k1p-sage-src-10.6/src/sage/combinat/root_system/weyl_group.py  # 1 doctest failed
sage -t --long --warn-long 30.0 --random-seed=48470199707196632862320241923438074047 /nix/store/lcqvpnmfb5p7j07wzxialg4315qv2k1p-sage-src-10.6/src/sage/combinat/symmetric_group_algebra.py  # 1 doctest failed
sage -t --long --warn-long 30.0 --random-seed=48470199707196632862320241923438074047 /nix/store/lcqvpnmfb5p7j07wzxialg4315qv2k1p-sage-src-10.6/src/sage/combinat/tiling.py  # 3 doctests failed
sage -t --long --warn-long 30.0 --random-seed=48470199707196632862320241923438074047 /nix/store/lcqvpnmfb5p7j07wzxialg4315qv2k1p-sage-src-10.6/src/sage/groups/libgap_mixin.py  # 3 doctests failed
sage -t --long --warn-long 30.0 --random-seed=48470199707196632862320241923438074047 /nix/store/lcqvpnmfb5p7j07wzxialg4315qv2k1p-sage-src-10.6/src/sage/groups/class_function.py  # 2 doctests failed
sage -t --long --warn-long 30.0 --random-seed=48470199707196632862320241923438074047 /nix/store/lcqvpnmfb5p7j07wzxialg4315qv2k1p-sage-src-10.6/src/sage/groups/perm_gps/permgroup_named.py  # 3 doctests failed
sage -t --long --warn-long 30.0 --random-seed=48470199707196632862320241923438074047 /nix/store/lcqvpnmfb5p7j07wzxialg4315qv2k1p-sage-src-10.6/src/sage/groups/perm_gps/permgroup.py  # 2 doctests failed
sage -t --long --warn-long 30.0 --random-seed=48470199707196632862320241923438074047 /nix/store/lcqvpnmfb5p7j07wzxialg4315qv2k1p-sage-src-10.6/src/sage/groups/matrix_gps/finitely_generated_gap.py  # 14 doctests failed
sage -t --long --warn-long 30.0 --random-seed=48470199707196632862320241923438074047 /nix/store/lcqvpnmfb5p7j07wzxialg4315qv2k1p-sage-src-10.6/src/sage/modules/with_basis/representation.py  # 11 doctests failed
sage -t --long --warn-long 30.0 --random-seed=48470199707196632862320241923438074047 /nix/store/lcqvpnmfb5p7j07wzxialg4315qv2k1p-sage-src-10.6/src/sage/schemes/elliptic_curves/descent_two_isogeny.pyx  # Killed due to segmentation fault
----------------------------------------------------------------------
Total time for all tests: 619.1 seconds
    cpu time: 6452.8 seconds
    cumulative wall time: 6506.9 seconds
```

Marking as a draft for now.
