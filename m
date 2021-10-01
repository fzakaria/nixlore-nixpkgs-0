From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The `hardeningDisable` environment variable does nothing
Date: Fri, 01 Oct 2021 17:35:59 +0000
Message-ID: <101979.c932427275@nixpkgs.nixlore.dev>
In-Reply-To: <101979@nixpkgs.nixlore.dev>
References: <101979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101979#issuecomment-932427275
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I worked around this (I think) for myself per nh2's example with:
```
$ nix-shell -E '((import <nixpkgs> {}).mkShell { hardeningDisable = ["all"]; })' --run "NIX_DEBUG=1 g++ vec.cpp -Wall -Wextra -Werror -Wconversion && ./a.out"           [23/671]
HARDENING: disabled flags: fortify stackprotector strictoverflow format pic pie

extra flags before to /nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/bin/g++:

-Wl,-dynamic-linker=/nix/store/hp8wcylqr14hrrpqap4wdrwzq092wfln-glibc-2.32-37/lib/ld-linux-x86-64.so.2
original flags to /nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/bin/g++:
vec.cpp

-Wall
-Wextra

-Werror
-Wconversion
extra flags after to /nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/bin/g++:
-B/nix/store/z5l2fm9byiz5yr82iznkv2rynr85ajnv-gcc-10.2.0-lib/lib
-B/nix/store/hp8wcylqr14hrrpqap4wdrwzq092wfln-glibc-2.32-37/lib/
-idirafter
/nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include
-idirafter

/nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/lib/gcc/x86_64-unknown-linux-gnu/10.2.0/include-fixed
-B/nix/store/ca37d3qrydh0wpw40kswsx30j8dyzxh2-gcc-wrapper-10.2.0/bin/

-frandom-seed=3nlmmf96wh
-Wl,-rpath

-Wl,/nix/store/3nlmmf96wh5g1mqfg6imfb8kqr0g9i75-nix-shell/lib64
-Wl,-rpath

-Wl,/nix/store/3nlmmf96wh5g1mqfg6imfb8kqr0g9i75-nix-shell/lib
-L/nix/store/hp8wcylqr14hrrpqap4wdrwzq092wfln-glibc-2.32-37/lib
-L/nix/store/z5l2fm9byiz5yr82iznkv2rynr85ajnv-gcc-10.2.0-lib/lib

HARDENING: disabled flags: bindnow relro pie
extra flags before to /nix/store/cp1sa3xxvl71cypiinw2c62i5s33chlr-binutils-2.35.1/bin/ld:
''
original flags to /nix/store/cp1sa3xxvl71cypiinw2c62i5s33chlr-binutils-2.35.1/bin/ld:
-plugin
/nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/libexec/gcc/x86_64-unknown-linux-gnu/10.2.0/liblto_plugin.so
-plugin-opt=/nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/libexec/gcc/x86_64-unknown-linux-gnu/10.2.0/lto-wrapper
-plugin-opt=-fresolution=/run/user/1000/ccrEaUen.res
-plugin-opt=-pass-through=-lgcc_s
-plugin-opt=-pass-through=-lgcc
-plugin-opt=-pass-through=-lc
-plugin-opt=-pass-through=-lgcc_s
-plugin-opt=-pass-through=-lgcc
--eh-frame-hdr
-m
elf_x86_64
-dynamic-linker
/nix/store/hp8wcylqr14hrrpqap4wdrwzq092wfln-glibc-2.32-37/lib64/ld-linux-x86-64.so.2
/nix/store/hp8wcylqr14hrrpqap4wdrwzq092wfln-glibc-2.32-37/lib/crt1.o
/nix/store/hp8wcylqr14hrrpqap4wdrwzq092wfln-glibc-2.32-37/lib/crti.o
/nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/lib/gcc/x86_64-unknown-linux-gnu/10.2.0/crtbegin.o
-L/nix/store/hp8wcylqr14hrrpqap4wdrwzq092wfln-glibc-2.32-37/lib
-L/nix/store/z5l2fm9byiz5yr82iznkv2rynr85ajnv-gcc-10.2.0-lib/lib
-L/nix/store/z5l2fm9byiz5yr82iznkv2rynr85ajnv-gcc-10.2.0-lib/lib
-L/nix/store/hp8wcylqr14hrrpqap4wdrwzq092wfln-glibc-2.32-37/lib
-L/nix/store/ca37d3qrydh0wpw40kswsx30j8dyzxh2-gcc-wrapper-10.2.0/bin
-L/nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/lib/gcc/x86_64-unknown-linux-gnu/10.2.0
-L/nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/lib/gcc/x86_64-unknown-linux-gnu/10.2.0/../../../../lib64
-L/nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/lib/gcc/x86_64-unknown-linux-gnu/10.2.0/../../..
-dynamic-linker=/nix/store/hp8wcylqr14hrrpqap4wdrwzq092wfln-glibc-2.32-37/lib/ld-linux-x86-64.so.2
/run/user/1000/ccWksvvp.o
-rpath
/nix/store/3nlmmf96wh5g1mqfg6imfb8kqr0g9i75-nix-shell/lib64
-rpath
/nix/store/3nlmmf96wh5g1mqfg6imfb8kqr0g9i75-nix-shell/lib
-lstdc++
-lm
-lgcc_s
-lgcc
-lc
-lgcc_s
-lgcc
/nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/lib/gcc/x86_64-unknown-linux-gnu/10.2.0/crtend.o
/nix/store/hp8wcylqr14hrrpqap4wdrwzq092wfln-glibc-2.32-37/lib/crtn.o
extra flags after to /nix/store/cp1sa3xxvl71cypiinw2c62i5s33chlr-binutils-2.35.1/bin/ld:
-rpath
/nix/store/hp8wcylqr14hrrpqap4wdrwzq092wfln-glibc-2.32-37/lib
-rpath
/nix/store/z5l2fm9byiz5yr82iznkv2rynr85ajnv-gcc-10.2.0-lib/lib
Hell world.
```
