From: "t0yv0" <t0yv0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sage: disable ntl threading on darwin
Date: Tue, 14 Jul 2026 02:46:27 +0000
Message-ID: <541155.rc3575688211@nixpkgs.nixlore.dev>
In-Reply-To: <541155.rc3568203870@nixpkgs.nixlore.dev>
References: <541155@nixpkgs.nixlore.dev> <541155.rc3568203870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541155#discussion_r3575688211
X-GitHub-Login: t0yv0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sage/sage-env.nix b/pkgs/by-name/sa/sage/sage-env.nix
> @@ -179,12 +181,17 @@ writeTextFile rec {
> [...]
> +        [
> +          stdenv.cc.libc
> +          singular
> +          giac
> +          gap
> +        ]
> +        ++ lib.optionals isDarwinAarch64 [
> +          maxima.lisp-compiler

Still necessary. Without this change I get:
```
❯ ./result/bin/sage
┌────────────────────────────────────────────────────────────────────┐
│ SageMath version 10.9, Release Date: 2026-05-04                    │
│ Using Python 3.14.6. Type "help()" for help.                       │
└────────────────────────────────────────────────────────────────────┘
sage: x = var('x')
sage: solve(x + 1 ==2, x)
---------------------------------------------------------------------------
ImportError                               Traceback (most recent call last)
Cell In[2], line 1
----> 1 solve(x + Integer(1) ==Integer(2), x)

File /nix/store/x6cq01571mapwv22jh0k8cvfax12rfvp-python3-3.14.6-env/lib/python3.14/site-packages/sage/symbolic/relation.py:1288, in solve(f, explicit_solutions, multiplicities, to_poly_solve, solution_dict, algorithm, domain, *args)
   1285     return [[]]
   1287 if len(f) == 1:
-> 1288     return _solve_expression(f[0], x, explicit_solutions, multiplicities, to_poly_solve, solution_dict, algorithm, domain)
   1290 if algorithm == 'sympy':
   1291     from sympy import solve as ssolve

File /nix/store/x6cq01571mapwv22jh0k8cvfax12rfvp-python3-3.14.6-env/lib/python3.14/site-packages/sage/symbolic/relation.py:1512, in _solve_expression(f, x, explicit_solutions, multiplicities, to_poly_solve, solution_dict, algorithm, domain)
   1509     return _giac_solver(f, x, solution_dict)
   1511 # from here on, maxima is used for solution
-> 1512 m = f._maxima_()
   1513 P = m.parent()
   1514 if explicit_solutions:

File sage/symbolic/expression.pyx:1151, in sage.symbolic.expression.Expression._maxima_()
-> 1151             return super()._interface_(maxima)

File sage/structure/sage_object.pyx:711, in sage.structure.sage_object.SageObject._interface_()
--> 711         nm = I.name()

File sage/misc/lazy_import.pyx:381, in sage.misc.lazy_import.LazyImport.__getattr__()
--> 381         return getattr(self.get_object(), attr)

File sage/misc/lazy_import.pyx:231, in sage.misc.lazy_import.LazyImport.get_object()
--> 231         return self._get_object()

File sage/misc/lazy_import.pyx:272, in sage.misc.lazy_import.LazyImport._get_object()
--> 272             raise

File sage/misc/lazy_import.pyx:266, in sage.misc.lazy_import.LazyImport._get_object()
--> 266             self._object = getattr(__import__(self._module, {}, {}, [self._name]), self._name)

File /nix/store/x6cq01571mapwv22jh0k8cvfax12rfvp-python3-3.14.6-env/lib/python3.14/site-packages/sage/interfaces/maxima_lib.py:128
    120 from sage.env import MAXIMA_FAS, MAXIMA_PREFIX
    121 from sage.interfaces.maxima_abstract import (
    122     MaximaAbstract,
    123     MaximaAbstractElement,
   (...)    126     MaximaAbstractFunctionElement,
    127 )
--> 128 from sage.libs.ecl import EclObject, ecl_eval
    129 from sage.misc.instancedoc import instancedoc
    130 from sage.rings.number_field.number_field_element_base import NumberFieldElement_base

ImportError: dlopen(/nix/store/x6cq01571mapwv22jh0k8cvfax12rfvp-python3-3.14.6-env/lib/python3.14/site-packages/sage/libs/ecl.cpython-314-darwin.so, 0x0002): Library not loaded: @rpath/libecl.26.5.dylib
  Referenced from: <9E7484DF-8B52-3924-A286-6ECB0675DC36> /nix/store/mrr08iqjl3sz8yf489hbmghd7pzsa755-python3.14-sagelib-10.9/lib/python3.14/site-packages/sage/libs/ecl.cpython-314-darwin.so
  Reason: tried: '/nix/store/sqzmim2imqnfz4qzvsrf572b169wfnvv-libSystem-B/lib/libecl.26.5.dylib' (no such file), '/nix/store/917bav07l3wwbfpp4gdh5dkwcnzj2mnq-singular-4.4.1/lib/libecl.26.5.dylib' (no such file), '/nix/store/0pz1nn89cqggnff6pipi742qhhk7f6ps-giac-2.0.0-19/lib/libecl.26.5.dylib' (no such file), '/nix/store/33dmd1zhwd7km9clv3hb4zh6dbhqis4d-gap-4.15.1/lib/libecl.26.5.dylib' (no such file)```
