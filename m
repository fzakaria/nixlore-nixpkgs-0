From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: fix clang builds
Date: Thu, 09 Oct 2025 07:56:10 +0000
Message-ID: <449689.c3384602746@nixpkgs.nixlore.dev>
In-Reply-To: <449689@nixpkgs.nixlore.dev>
References: <449689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449689#issuecomment-3384602746
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this happening on nixos-unstable on Linux with the following MRE:
```nix
let
  pkgs = import ./. { };
in
pkgs.runCommand "meson-sincos-check"
  {
    nativeBuildInputs = [
      pkgs.clang
      pkgs.meson
      pkgs.ninja
      pkgs.pkg-config
    ];
  }
  ''
    cat > meson.build <<'EOF'
    project('sincos-check', 'c')

    cc = meson.get_compiler('c')
    libm = cc.find_library('m', required: false)

    check_functions = ['sincos']

    cdata = configuration_data()
    foreach func : check_functions
      if cc.has_function(func, dependencies: libm)
        cdata.set('HAVE_' + func.underscorify().to_upper(), 1)
      endif
    endforeach

    configure_file(output: 'config.h', configuration: cdata)

    executable('test-sincos', 'test-sincos.c', dependencies: libm)
    EOF

    cat > test-sincos.c <<'EOF'
    #include "config.h"
    #include <math.h>
    #include <stdio.h>

    #ifndef HAVE_SINCOS
    static void sincos(double x, double *_sin, double *_cos) {
      *_sin = sin (x);
      *_cos = cos (x);
    }
    #endif

    int main(void) {
      double s, c;
      sincos(0.5, &s, &c);
      printf("s=%f c=%f\n", s, c);
      return 0;
    }
    EOF

    mkdir _build
    meson setup _build
    meson compile -C _build
    cat _build/config.h > "$out"
  ''
```
```ShellSession
$ nix-build test.nix
this derivation will be built:
  /nix/store/qgq0qsndvlamx3kyj3fdxfbnvj79m6bl-meson-sincos-check.drv
building '/nix/store/qgq0qsndvlamx3kyj3fdxfbnvj79m6bl-meson-sincos-check.drv'...
The Meson build system
Version: 1.9.0
Source dir: /build
Build dir: /build/_build
Build type: native build
Project name: sincos-check
Project version: undefined
C compiler for the host machine: clang (clang 21.1.1 "clang version 21.1.1")
C linker for the host machine: clang ld.bfd 2.44
Host machine cpu family: x86_64
Host machine cpu: x86_64
Library m found: YES
Checking for function "sincos" with dependency -lm: YES 
Configuring config.h using configuration
Build targets in project: 1

Found ninja-1.13.1 at /nix/store/kkk2nf522g9yi9xk7848sav0ji2jzhcv-ninja-1.13.1/bin/ninja
INFO: autodetecting backend as ninja
INFO: calculating backend command to run: /nix/store/kkk2nf522g9yi9xk7848sav0ji2jzhcv-ninja-1.13.1/bin/ninja -C /build/_build
ninja: Entering directory `/build/_build'
[1/2] Compiling C object test-sincos.p/test-sincos.c.o
FAILED: [code=1] test-sincos.p/test-sincos.c.o 
clang -Itest-sincos.p -I. -I.. -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -O0 -g -MD -MQ test-sincos.p/test-sincos.c.o -MF test-sincos.p/test-sincos.c.o.d -o test-sincos.p/test-sincos.c.o -c ../test-sincos.c
In file included from ../test-sincos.c:2:
In file included from /nix/store/0zv32kh0zb4s1v4ld6mc99vmzydj9nm9-glibc-2.40-66-dev/include/math.h:27:
In file included from /nix/store/0zv32kh0zb4s1v4ld6mc99vmzydj9nm9-glibc-2.40-66-dev/include/bits/libc-header-start.h:33:
/nix/store/0zv32kh0zb4s1v4ld6mc99vmzydj9nm9-glibc-2.40-66-dev/include/features.h:422:4: warning: _FORTIFY_SOURCE requires compiling with optimization (-O) [-W#warnings]
  422 | #  warning _FORTIFY_SOURCE requires compiling with optimization (-O)
      |    ^
../test-sincos.c:14:3: error: call to undeclared library function 'sincos' with type 'void (double, double *, double *)'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
   14 |   sincos(0.5, &s, &c);
      |   ^
../test-sincos.c:14:3: note: include the header <math.h> or explicitly provide a declaration for 'sincos'
1 warning and 1 error generated.
ninja: build stopped: subcommand failed.
```
