From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.fenics-dolfinx: 0.9.0.post1 -> 0.10.0.post1
Date: Fri, 24 Oct 2025 22:51:01 +0000
Message-ID: <454312.rc2462175665@nixpkgs.nixlore.dev>
In-Reply-To: <454312.rc2462159256@nixpkgs.nixlore.dev>
References: <454312@nixpkgs.nixlore.dev> <454312.rc2462159256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454312#discussion_r2462175665
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fenics-ffcx/default.nix b/pkgs/development/python-modules/fenics-ffcx/default.nix
> @@ -42,6 +43,11 @@ buildPythonPackage rec {
>      fenics-basix
>    ];
>  
> +  # cffi need propagate gcc/clang to python-env
> +  propagatedBuildInputs = [
> +    (toPythonModule python.stdenv.cc)
> +  ];

try this example:
```
# mylib_build.py
from cffi import FFI

ffibuilder = FFI()

# Declare the C function signatures that Python will use.
ffibuilder.cdef("""
    int add(int a, int b);
    double multiply(double x, double y);
""")

# Provide the actual C implementation.
ffibuilder.set_source(
    "_mylib",  # name of the Python extension module
    r"""
    int add(int a, int b) {
        return a + b;
    }

    double multiply(double x, double y) {
        return x * y;
    }
    """,
)

if __name__ == "__main__":
    ffibuilder.compile(verbose=True)
```
then run python mylib_build.py. It will fail if no gcc in PATH.

In fact, cffi looks for the CC env ( which is gcc on linux and clang on darwin ) when python is compiled.
