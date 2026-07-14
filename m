From: "t0yv0" <t0yv0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sage: disable ntl threading on darwin
Date: Tue, 14 Jul 2026 02:42:24 +0000
Message-ID: <541155.rc3575675103@nixpkgs.nixlore.dev>
In-Reply-To: <541155.rc3568199566@nixpkgs.nixlore.dev>
References: <541155@nixpkgs.nixlore.dev> <541155.rc3568199566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541155#discussion_r3575675103
X-GitHub-Login: t0yv0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sage/package.nix b/pkgs/by-name/sa/sage/package.nix
> @@ -12,12 +12,26 @@
>  let
>    inherit (pkgs) symlinkJoin callPackage mathjax;
>  
> +  isDarwinAarch64 = pkgs.stdenv.hostPlatform.isDarwin && pkgs.stdenv.hostPlatform.isAarch64;
> +
> +  ntl =

Without this change `nix build .#sage` still gives me this, so perhaps it is a needed change:

``` 
error: Cannot build '/nix/store/011zr5g88khxa8n4sckq9yrg86s74xid-python3.14-sagelib-10.9.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/0pyv6bpw4gndnacdgw879rsmsmm31zbw-python3.14-sagelib-10.9
         /nix/store/gy0nlfsdadf4px7bcy4ljm3j79hn2vlz-python3.14-sagelib-10.9-dist
       Last 25 log lines:
       > src/sage/symbolic/expression.cpython-314-darwin.so.p/src/sage/symbolic/expression.pyx.cpp:18711:18: warning: unused function '__pyx_f_4sage_8symbolic_10expression_py_binomial_int' [-Wunused-function]
       >  18711 | static PyObject *__pyx_f_4sage_8symbolic_10expression_py_binomial_int(int __pyx_v_n, unsigned int __pyx_v_k) {
       >        |                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > src/sage/symbolic/expression.cpython-314-darwin.so.p/src/sage/symbolic/expression.pyx.cpp:20700:18: warning: unused function '__pyx_f_4sage_8symbolic_10expression_py_conjugate' [-Wunused-function]
       >  20700 | static PyObject *__pyx_f_4sage_8symbolic_10expression_py_conjugate(PyObject *__pyx_v_x) {
       >        |                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > src/sage/symbolic/expression.cpython-314-darwin.so.p/src/sage/symbolic/expression.pyx.cpp:24186:18: warning: unused function '__pyx_f_4sage_8symbolic_10expression_py_RDF_from_double' [-Wunused-function]
       >  24186 | static PyObject *__pyx_f_4sage_8symbolic_10expression_py_RDF_from_double(double __pyx_v_x) {
       >        |                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > src/sage/symbolic/expression.cpython-314-darwin.so.p/src/sage/symbolic/expression.pyx.cpp:32638:18: warning: unused function '__pyx_f_4sage_8symbolic_10expression_py_abs' [-Wunused-function]
       >  32638 | static PyObject *__pyx_f_4sage_8symbolic_10expression_py_abs(PyObject *__pyx_v_x) {
       >        |                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > src/sage/symbolic/expression.cpython-314-darwin.so.p/src/sage/symbolic/expression.pyx.cpp:33138:18: warning: unused function '__pyx_f_4sage_8symbolic_10expression_py_iquo' [-Wunused-function]
       >  33138 | static PyObject *__pyx_f_4sage_8symbolic_10expression_py_iquo(PyObject *__pyx_v_x, PyObject *__pyx_v_n) {
       >        |                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > src/sage/symbolic/expression.cpython-314-darwin.so.p/src/sage/symbolic/expression.pyx.cpp:33213:18: warning: unused function '__pyx_f_4sage_8symbolic_10expression_py_iquo2' [-Wunused-function]
       >  33213 | static PyObject *__pyx_f_4sage_8symbolic_10expression_py_iquo2(PyObject *__pyx_v_x, PyObject *__pyx_v_n) {
       >        |                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > src/sage/symbolic/expression.cpython-314-darwin.so.p/src/sage/symbolic/expression.pyx.cpp:33429:12: warning: unused function '__pyx_f_4sage_8symbolic_10expression_py_int_length' [-Wunused-function]
       >  33429 | static int __pyx_f_4sage_8symbolic_10expression_py_int_length(PyObject *__pyx_v_x) {
       >        |            ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > 9 warnings generated.
       > ninja: build stopped: subcommand failed.
       >
       > ERROR Backend subprocess exited when trying to invoke build_wheel
       For full logs, run:
         nix log /nix/store/011zr5g88khxa8n4sckq9yrg86s74xid-python3.14-sagelib-10.9.drv
```
