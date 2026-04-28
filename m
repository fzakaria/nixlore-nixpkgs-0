From: "eiis1000" <eiis1000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: sage
Date: Tue, 28 Apr 2026 20:03:32 +0000
Message-ID: <514531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514531
X-GitHub-Login: eiis1000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

`nix shell github:NixOS/nixpkgs/1c3fe55ad329cbcb28471bb30f05c9827f724c76#sage` will do it. The failing test is `sage -t --long --warn-long 30.0 --optional=pip,sage /nix/store/3nygwbawrmrchkw7g320wn9rvqjfy1s1-sage-src-10.7/src/sage/libs/ecl.pyx`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
Running doctests with ID 2026-04-28-16-01-59-2d260224.
Running with SAGE_LOCAL='/nix/store/3qav8bznx5s17gni5albm1m373b0v8ya-python3-3.13.12-env' and SAGE_VENV='/nix/store/3qav8bznx5s17gni5albm1m373b0v8ya-python3-3.13.12-env'
Using --optional=pip,sage
Features to be detected: 4ti2,SAGE_SRC,benzene,bliss,buckygen,conway_polynomials,coxeter3,csdp,cvxopt,cvxopt,database_cremona_ellcurve,database_cremona_mini_ellcurve,database_cubic_hecke,database_ellcurves,database_graphs,database_jones_numfield,database_knotinfo,dot2tex,dvipng,ecm,flatter,fpylll,fricas,gap_package_atlasrep,gap_package_design,gap_package_grape,gap_package_guava,gap_package_hap,gap_package_polenta,gap_package_polycyclic,gap_package_qpa,gap_package_quagroup,gfan,giac,glucose,graphviz,imagemagick,info,ipython,jmol,jupymake,jupyter_sphinx,kenzo,kissat,latte_int,lrcalc_python,lrslib,mathics,matroid_database,mcqd,meataxe,meson_editable,mpmath,msolve,nauty,networkx,numpy,palp,pandoc,pdf2svg,pdftocairo,pexpect,phitigra,pillow,plantri,polytopes_db,polytopes_db_4d,pplpy,primecountpy,ptyprocess,pycosat,pycryptosat,pynormaliz,pyparsing,python_igraph,requests,rpy2,rubiks,sage.combinat,sage.geometry.polyhedron,sage.graphs,sage.groups,sage.libs.braiding,sage.libs.ecl,sage.libs.flint,sage.libs.gap,sage.libs.giac,sage.libs.homfly,sage.libs.linbox,sage.libs.m4ri,sage.libs.ntl,sage.libs.pari,sage.libs.singular,sage.misc.cython,sage.modular,sage.modules,sage.numerical.mip,sage.plot,sage.rings.complex_double,sage.rings.finite_rings,sage.rings.function_field,sage.rings.number_field,sage.rings.padics,sage.rings.polynomial.pbori,sage.rings.real_double,sage.rings.real_mpfr,sage.sat,sage.schemes,sage.symbolic,sage_numerical_backends_coin,sagemath_doc_html,scipy,singular,sirocco,sloane_database,sphinx,symengine_py,sympy,tdlib,threejs,topcom
Doctesting 1 file.
sage -t --long --warn-long 30.0 --random-seed=332498678500406742461698778526313940215 /nix/store/3nygwbawrmrchkw7g320wn9rvqjfy1s1-sage-src-10.7/src/sage/libs/ecl.pyx
    Killed due to abort
**********************************************************************

Tests run before process (pid=430005) failed:
sage: from sage.libs.ecl import test_sigint_before_ecl_sig_on ## line 122 ##
sage: test_sigint_before_ecl_sig_on() ## line 123 ##
sage: sig_on_count() # check sig_on/off pairings (virtual doctest) ## line 127 ##
0
sage: from sage.libs.ecl import test_ecl_options ## line 145 ##
sage: test_ecl_options() ## line 146 ##
ECL_OPT_INCREMENTAL_GC = 0
ECL_OPT_TRAP_SIGSEGV = 1
ECL_OPT_TRAP_SIGFPE = 1
ECL_OPT_TRAP_SIGINT = 1
ECL_OPT_TRAP_SIGILL = 1
ECL_OPT_TRAP_SIGBUS = 1
ECL_OPT_TRAP_SIGPIPE = 1
ECL_OPT_TRAP_INTERRUPT_SIGNAL = 1
ECL_OPT_SIGNAL_HANDLING_THREAD = 0
ECL_OPT_SIGNAL_QUEUE_SIZE = 16
ECL_OPT_BOOTED = 1
ECL_OPT_BIND_STACK_SIZE = 8192
ECL_OPT_BIND_STACK_SAFETY_AREA = 1024
ECL_OPT_FRAME_STACK_SIZE = 2048
ECL_OPT_FRAME_STACK_SAFETY_AREA = 128
ECL_OPT_LISP_STACK_SIZE = 32768
ECL_OPT_LISP_STACK_SAFETY_AREA = 128
ECL_OPT_C_STACK_SIZE = 0
ECL_OPT_C_STACK_SAFETY_AREA = 32768
ECL_OPT_HEAP_SIZE = 4294967296
ECL_OPT_HEAP_SAFETY_AREA = 1048576
ECL_OPT_THREAD_INTERRUPT_SIGNAL = 0
ECL_OPT_SET_GMP_MEMORY_FUNCTIONS = 0
sage: sig_on_count() # check sig_on/off pairings (virtual doctest) ## line 170 ##
0
sage: from sage.libs.ecl import * ## line 229 ##
sage: init_ecl() ## line 234 ##
sage: sig_on_count() # check sig_on/off pairings (virtual doctest) ## line 238 ##
0
sage: from sage.libs.ecl import * ## line 302 ##
sage: from cysignals.tests import interrupt_after_delay ## line 303 ##
sage: ecl_eval("(setf i 0)") ## line 304 ##
<ECL: 0>
sage: inf_loop = ecl_eval("(defun infinite() (loop (incf i)))") ## line 306 ##
sage: interrupt_after_delay(1000) ## line 307 ##
sage: inf_loop() ## line 308 ##

Internal or unrecoverable error in:
Unable to mprotect environment.
  [22: Invalid argument]

;;; ECL C Backtrace
;;; /nix/store/1kqpbd4imidgnqklfa3k7mrzdksz1mfj-ecl-26.3.27/lib/libecl.so.26.3(_ecl_dump_c_backtrace+0x2b) [0x790f3943988b]
;;; /nix/store/1kqpbd4imidgnqklfa3k7mrzdksz1mfj-ecl-26.3.27/lib/libecl.so.26.3(ecl_internal_error+0x4a) [0x790f393e31ea]
;;; /nix/store/1kqpbd4imidgnqklfa3k7mrzdksz1mfj-ecl-26.3.27/lib/libecl.so.26.3(+0x1fcc64) [0x790f393fcc64]
;;; /nix/store/1kqpbd4imidgnqklfa3k7mrzdksz1mfj-ecl-26.3.27/lib/libecl.so.26.3(+0x1fcce7) [0x790f393fcce7]
;;; /nix/store/fjkx1l5cnskzrqacf08z7i8z17256w0j-glibc-2.42-61/lib/libc.so.6(+0x42790) [0x790fbe842790]
;;; /nix/store/fjkx1l5cnskzrqacf08z7i8z17256w0j-glibc-2.42-61/lib/ld-linux-x86-64.so.2(__tls_get_addr+0x17) [0x790fbf30f397]
;;; /nix/store/pqlnrd1qwvz37qry3g33b3zjx31kcddd-boehm-gc-8.2.12/lib/libgc.so.1(GC_malloc_kind+0x27) [0x790f3971ac97]
;;; /nix/store/1kqpbd4imidgnqklfa3k7mrzdksz1mfj-ecl-26.3.27/lib/libecl.so.26.3(ecl_cons+0x2d) [0x790f3943b7dd]
;;; /nix/store/1kqpbd4imidgnqklfa3k7mrzdksz1mfj-ecl-26.3.27/lib/libecl.so.26.3(ecl_interpret+0x1675) [0x790f393d3605]
;;; /nix/store/1kqpbd4imidgnqklfa3k7mrzdksz1mfj-ecl-26.3.27/lib/libecl.so.26.3(ecl_apply_from_stack_frame+0xc5) [0x790f393d1495]
;;; /nix/store/1kqpbd4imidgnqklfa3k7mrzdksz1mfj-ecl-26.3.27/lib/libecl.so.26.3(cl_apply+0x151) [0x790f393d18e1]
;;; /nix/store/3qav8bznx5s17gni5albm1m373b0v8ya-python3-3.13.12-env/lib/python3.13/site-packages/sage/libs/ecl.cpython-313-x86_64-linux-gnu.so(+0xcf7a) [0x790f39774f7a]
;;; /nix/store/3qav8bznx5s17gni5albm1m373b0v8ya-python3-3.13.12-env/lib/python3.13/site-packages/sage/libs/ecl.cpython-313-x86_64-linux-gnu.so(+0x1ada9) [0x790f39782da9]
;;; /nix/store/3qav8bznx5s17gni5albm1m373b0v8ya-python3-3.13.12-env/lib/python3.13/site-packages/sage/libs/ecl.cpython-313-x86_64-linux-gnu.so(+0x1b4d2) [0x790f397834d2]
;;; /nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/lib/libpython3.13.so.1.0(_PyObject_MakeTpCall+0x1a2) [0x790fbed88f42]
;;; /nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/lib/libpython3.13.so.1.0(_PyEval_EvalFrameDefault+0x11cb) [0x790fbefd6a5b]
;;; /nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/lib/libpython3.13.so.1.0(PyEval_EvalCode+0x153) [0x790fbefe83d3]
;;; /nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/lib/libpython3.13.so.1.0(+0x3fdc09) [0x790fbeffdc09]
;;; /nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/lib/libpython3.13.so.1.0(_PyEval_EvalFrameDefault+0x17e7) [0x790fbefd7077]
;;; /nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/lib/libpython3.13.so.1.0(+0x18919e) [0x790fbed8919e]
;;; /nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/lib/libpython3.13.so.1.0(+0x18ac54) [0x790fbed8ac54]
;;; /nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/lib/libpython3.13.so.1.0(_PyObject_MakeTpCall+0x1a2) [0x790fbed88f42]
;;; /nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/lib/libpython3.13.so.1.0(_PyEval_EvalFrameDefault+0x36be) [0x790fbefd8f4e]
;;; /nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/lib/libpython3.13.so.1.0(+0x1890f2) [0x790fbed890f2]
;;; /nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/lib/libpython3.13.so.1.0(+0x19cbe4) [0x790fbed9cbe4]
;;; /nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/lib/libpython3.13.so.1.0(+0x161ef7) [0x790fbed61ef7]
;;; /nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/lib/libpython3.13.so.1.0(_PyObject_MakeTpCall+0x1a2) [0x790fbed88f42]
;;; /nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/lib/libpython3.13.so.1.0(_PyEval_EvalFrameDefault+0x11cb) [0x790fbefd6a5b]
;;; /nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/lib/libpython3.13.so.1.0(PyEval_EvalCode+0x153) [0x790fbefe83d3]
;;; /nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/lib/libpython3.13.so.1.0(+0x3ef4bb) [0x790fbefef4bb]
;;; /nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/lib/libpython3.13.so.1.0(+0x3ef6d7) [0x790fbefef6d7]
;;; /nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/lib/libpython3.13.so.1.0(+0x3f1c8e) [0x790fbeff1c8e]
;;; /nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/lib/libpython3.13.so.1.0(Py_RunMain+0x144e) [0x790fbeff416e]
;;; /nix/store/fjkx1l5cnskzrqacf08z7i8z17256w0j-glibc-2.42-61/lib/libc.so.6(+0x2b285) [0x790fbe82b285]
;;; /nix/store/fjkx1l5cnskzrqacf08z7i8z17256w0j-glibc-2.42-61/lib/libc.so.6(__libc_start_main+0x88) [0x790fbe82b338]
;;; /nix/store/3qav8bznx5s17gni5albm1m373b0v8ya-python3-3.13.12-env/bin/python3(_start+0x25) [0x647632c30085]

**********************************************************************
----------------------------------------------------------------------
sage -t --long --warn-long 30.0 --random-seed=332498678500406742461698778526313940215 /nix/store/3nygwbawrmrchkw7g320wn9rvqjfy1s1-sage-src-10.7/src/sage/libs/ecl.pyx  # Killed due to abort
----------------------------------------------------------------------
Total time for all tests: 3.6 seconds
    cpu time: 0.0 seconds
    cumulative wall time: 0.0 seconds
Features detected for doctesting:
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.1, NixOS, 26.05 (Yarara), 26.05.20260422.0726a0e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - channels(root): `"nixos-25.11, nixos-hardware"`
 - nixpkgs: `/nix/store/75bkaivfbwq3x8cs7155hag7hs1chjcx-source`

### Notify maintainers

@timokau @7c6f434c @collares

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/514531
