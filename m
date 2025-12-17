From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rlwrap: 0.46.2 -> 0.48
Date: Wed, 17 Dec 2025 17:48:32 +0000
Message-ID: <452874.c3666489285@nixpkgs.nixlore.dev>
In-Reply-To: <452874@nixpkgs.nixlore.dev>
References: <452874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452874#issuecomment-3666489285
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That sage test seems to be timing related...
```
2025-12-17T16:06:51.8182343Z sage-tests> sage -t --long --warn-long 30.0 --random-seed=94404275991814684980009114887390135205 /nix/store/66ya9krjw1ljmh4660xyacjqmbdx5ilv-sage-src-10.7/src/sage/doctest/test.py
2025-12-17T16:06:51.8187526Z sage-tests> **********************************************************************
2025-12-17T16:06:51.8201365Z sage-tests> File "/nix/store/66ya9krjw1ljmh4660xyacjqmbdx5ilv-sage-src-10.7/src/sage/doctest/test.py", line 53, in sage.doctest.test
2025-12-17T16:06:51.8230161Z sage-tests> Failed example:
2025-12-17T16:06:51.8239691Z sage-tests>     subprocess.call(["python3", "-m", "sage.doctest", "--warn-long",     # long time
2025-12-17T16:06:51.8251854Z sage-tests>           "--random-seed=0", "--optional=sage", "sleep2.rst"], **kwds)
2025-12-17T16:06:51.8254020Z sage-tests> Expected:
2025-12-17T16:06:51.8255790Z sage-tests>     Running doctests...
2025-12-17T16:06:51.8258041Z sage-tests>     Doctesting 1 file.
2025-12-17T16:06:51.8260198Z sage-tests>     sage -t --warn-long --random-seed=0 sleep2.rst
2025-12-17T16:06:51.8262445Z sage-tests>     **********************************************************************
2025-12-17T16:06:51.8264591Z sage-tests>     File "sleep2.rst", line 4, in sage.doctest.tests.sleep2
2025-12-17T16:06:51.8273749Z sage-tests>     Warning: slow doctest:
2025-12-17T16:06:51.8274480Z sage-tests>         while walltime(t) < 2: pass
2025-12-17T16:06:51.8275032Z sage-tests>     Test ran for ...s cpu, ...s wall
2025-12-17T16:06:51.8275544Z sage-tests>     Check ran for ...s cpu, ...s wall
2025-12-17T16:06:51.8276057Z sage-tests>         [2 tests, ...s wall]
2025-12-17T16:06:51.8276641Z sage-tests>     ----------------------------------------------------------------------
2025-12-17T16:06:51.8277240Z sage-tests>     All tests passed!
2025-12-17T16:06:51.8278801Z sage-tests>     ----------------------------------------------------------------------
2025-12-17T16:06:51.8279410Z sage-tests>     ...
2025-12-17T16:06:51.8279749Z sage-tests>     0
2025-12-17T16:06:51.8280106Z sage-tests> Got:
2025-12-17T16:06:51.8280595Z sage-tests>     Running doctests with ID 2025-12-17-16-06-44-6012237e.
2025-12-17T16:06:51.8282205Z sage-tests>     Running with SAGE_LOCAL='/nix/store/7a09gsjbw2bcfybrmb50d9a7l91sf10p-python3-3.13.9-env' and SAGE_VENV='/nix/store/7a09gsjbw2bcfybrmb50d9a7l91sf10p-python3-3.13.9-env'
2025-12-17T16:06:51.8283694Z sage-tests>     Using --optional=sage
2025-12-17T16:06:51.8295232Z sage-tests>     Features to be detected: 4ti2,SAGE_SRC,benzene,bliss,buckygen,conway_polynomials,coxeter3,csdp,cvxopt,cvxopt,database_cremona_ellcurve,database_cremona_mini_ellcurve,database_cubic_hecke,database_ellcurves,database_graphs,database_jones_numfield,database_knotinfo,dot2tex,dvipng,ecm,flatter,fpylll,fricas,gap_package_atlasrep,gap_package_design,gap_package_grape,gap_package_guava,gap_package_hap,gap_package_polenta,gap_package_polycyclic,gap_package_qpa,gap_package_quagroup,gfan,giac,glucose,graphviz,imagemagick,info,ipython,jmol,jupymake,jupyter_sphinx,kenzo,kissat,latte_int,lrcalc_python,lrslib,mathics,matroid_database,mcqd,meataxe,meson_editable,mpmath,msolve,nauty,networkx,numpy,palp,pandoc,pdf2svg,pdftocairo,pexpect,phitigra,pillow,plantri,polytopes_db,polytopes_db_4d,pplpy,primecountpy,ptyprocess,pycosat,pycryptosat,pynormaliz,pyparsing,python_igraph,requests,rpy2,rubiks,sage.combinat,sage.geometry.polyhedron,sage.graphs,sage.groups,sage.libs.braiding,sage.libs.ecl,sage.libs.flint,sage.libs.gap,sage.libs.giac,sage.libs.homfly,sage.libs.linbox,sage.libs.m4ri,sage.libs.ntl,sage.libs.pari,sage.libs.singular,sage.misc.cython,sage.modular,sage.modules,sage.numerical.mip,sage.plot,sage.rings.complex_double,sage.rings.finite_rings,sage.rings.function_field,sage.rings.number_field,sage.rings.padics,sage.rings.polynomial.pbori,sage.rings.real_double,sage.rings.real_mpfr,sage.sat,sage.schemes,sage.symbolic,sage_numerical_backends_coin,sagemath_doc_html,scipy,singular,sirocco,sloane_database,sphinx,symengine_py,sympy,tdlib,threejs,topcom
2025-12-17T16:06:51.8305975Z sage-tests>     Doctesting 1 file.
2025-12-17T16:06:51.8306428Z sage-tests>     sage -t --warn-long --random-seed=0 sleep2.rst
2025-12-17T16:06:51.8306881Z sage-tests>         [2 tests, 2.01s wall]
2025-12-17T16:06:51.8307330Z sage-tests>     ----------------------------------------------------------------------
2025-12-17T16:06:51.8309860Z sage-tests>     All tests passed!
2025-12-17T16:06:51.8310319Z sage-tests>     ----------------------------------------------------------------------
2025-12-17T16:06:51.8310851Z sage-tests>     Total time for all tests: 2.1 seconds
2025-12-17T16:06:51.8311292Z sage-tests>         cpu time: 0.9 seconds
2025-12-17T16:06:51.8311674Z sage-tests>         cumulative wall time: 2.0 seconds
2025-12-17T16:06:51.8312110Z sage-tests>     Features detected for doctesting:
2025-12-17T16:06:51.8312515Z sage-tests>     0
```
