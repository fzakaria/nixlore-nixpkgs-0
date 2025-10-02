From: "Th0ught09" <Th0ught09@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_libp11_0.4.13_=E2=86=92_0.4.16?=
Date: Thu, 02 Oct 2025 19:54:12 +0000
Message-ID: <448004.c3362718375@nixpkgs.nixlore.dev>
In-Reply-To: <448004@nixpkgs.nixlore.dev>
References: <448004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448004#issuecomment-3362718375
X-GitHub-Login: Th0ught09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried using
```diff
stdenv.mkDerivation rec {
  pname = "libp11";
-  version = "0.4.13"
+  version = "0.4.16";

  src = fetchFromGitHub {
    owner = "OpenSC";
    repo = "libp11";
    rev = "${pname}-${version}";
-    sha256 = "sha256-teYXlPtCt6ifQDArbCJWGrYl9pdr6V7HVpU4HXTPIco=";
+    sha256 = "0sjd3jxpyp61d85n4drmw9rf3bh7hwhrplr5nw6lmcpr2xr4gqds";
  };
```

I attained the hash by running `nix-prefetch-url  --unpack https://github.com/OpenSC/libp11/archive/refs/tags/libp11-0.4.16.tar.gz --type sha256`, but when trying to build this in an isolated environment I get an error I can't really understand

```
make[2]: Leaving directory '/build/source/src'
make[1]: *** [Makefile:1080: install-am] Error 2
make[1]: Leaving directory '/build/source/src'
make: *** [Makefile:491: install-recursive] Error 1
error: builder for '/nix/store/n322v5m86gk971jvgzlyd5vwyzh650vh-libp11-0.4.16.drv' failed with exit code 2;
       last 25 log lines:
       > make[2]: *** [Makefile:635: install-providersexecLTLIBRARIES] Error 1
       > make[2]: *** Waiting for unfinished jobs....
       > libtool: install: /nix/store/rry6qingvsrqmc7ll7jgaqpybcbdgf5v-coreutils-9.7/bin/install -c .libs/pkcs11.lai /nix/store/pg8l9qj9m6y5245w29pcrr55xqwb5wvq-libp11-0.4.16/lib/engines/pkcs11.la
       > libtool: finish: PATH="/nix/store/v3l2zqz13i63nzkd2nrqps0y2i74pr10-autoconf-2.72/bin:/nix/store/3ah4cvhhimlxvb2dqk07n1xlbb0dk81f-automake-1.16.5/bin:/nix/store/ava9h9a35fg419f4r1h3ib2hwqx6lr8k-gettext-0.22.5/bin:/nix/store/b7kv2xx2ga3w0fa4h7g0c3y64wkr3i57-libtool-2.5.4/bin:/nix/store/16yz1jny3j9irq4g8zkcx39nr77xwnvx-gnum4-1.4.19/bin:/nix/store/9rsc6g3vlfnp7lvq3pl1xpir5acd1ax0-file-5.45/bin:/nix/store/284df5f5mq01h1wmsz9grrqzraa3r9vi-pkg-config-wrapper-0.29.2/bin:/nix/store/g7i75czfbw9sy5f8v7rjbama6lr3ya3s-patchelf-0.15.0/bin:/nix/store/kaj8d1zcn149m40s9h0xi0khakibiphz-gcc-wrapper-14.3.0/bin:/nix/store/8adzgnxs3s0pbj22qhk9zjxi1fqmz3xv-gcc-14.3.0/bin:/nix/store/p2ixvjsas4qw58dcwk01d22skwq4fyka-glibc-2.40-66-bin/bin:/nix/store/rry6qingvsrqmc7ll7jgaqpybcbdgf5v-coreutils-9.7/bin:/nix/store/87zpmcmwvn48z4lbrfba74b312h22s6c-binutils-wrapper-2.44/bin:/nix/store/ap35np2bkwaba3rxs3qlxpma57n2awyb-binutils-2.44/bin:/nix/store/5yz8z98k3azjmv4f2idgzaprnw5600gn-openssl-3.4.2-bin/bin:/nix/store/rry6qingvsrqmc7ll7jgaqpybcbdgf5v-coreutils-9.7/bin:/nix/store/392hs9nhm6wfw4imjllbvb1wil1n39qx-findutils-4.10.0/bin:/nix/store/xw0mf3shymq3k7zlncf09rm8917sdi4h-diffutils-3.12/bin:/nix/store/4rpiqv9yr2pw5094v4wc33ijkqjpm9sa-gnused-4.9/bin:/nix/store/l2wvwyg680h0v2la18hz3yiznxy2naqw-gnugrep-3.11/bin:/nix/store/c1z5j28ndxljf1ihqzag57bwpfpzms0g-gawk-5.3.2/bin:/nix/store/w60s4xh1pjg6dwbw7j0b4xzlpp88q5qg-gnutar-1.35/bin:/nix/store/xd9m9jkvrs8pbxvmkzkwviql33rd090j-gzip-1.14/bin:/nix/store/w1pxx760yidi7n9vbi5bhpii9xxl5vdj-bzip2-1.0.8-bin/bin:/nix/store/xk0d14zpm0njxzdm182dd722aqhav2cc-gnumake-4.4.1/bin:/nix/store/cfqbabpc7xwg8akbcchqbq3cai6qq2vs-bash-5.2p37/bin:/nix/store/gj54zvf7vxll1mzzmqhqi1p4jiws3mfb-patch-2.7.6/bin:/nix/store/22rpb6790f346c55iqi6s9drr5qgmyjf-xz-5.8.1-bin/bin:/nix/store/xlmpcglsq8l09qh03rf0virz0331pjdc-file-5.45/bin:/sbin" ldconfig -n /nix/store/pg8l9qj9m6y5245w29pcrr55xqwb5wvq-libp11-0.4.16/lib/engines
       > ----------------------------------------------------------------------
       > Libraries have been installed in:
       >    /nix/store/pg8l9qj9m6y5245w29pcrr55xqwb5wvq-libp11-0.4.16/lib/engines
       >
       > If you ever happen to want to link against installed libraries
       > in a given directory, LIBDIR, you must either use libtool, and
       > specify the full pathname of the library, or use the '-LLIBDIR'
       > flag during linking and do at least one of the following:
       >    - add LIBDIR to the 'LD_LIBRARY_PATH' environment variable
       >      during execution
       >    - add LIBDIR to the 'LD_RUN_PATH' environment variable
       >      during linking
       >    - use the '-Wl,-rpath -Wl,LIBDIR' linker flag
       >
       > See any operating system documentation about shared libraries for
       > more information, such as the ld(1) and ld.so(8) manual pages.
       > ----------------------------------------------------------------------
       > make[2]: Leaving directory '/build/source/src'
       > make[1]: *** [Makefile:1080: install-am] Error 2
       > make[1]: Leaving directory '/build/source/src'
       > make: *** [Makefile:491: install-recursive] Error 1
       For full logs, run:
         nix log /nix/store/n322v5m86gk971jvgzlyd5vwyzh650vh-libp11-0.4.16.drv
```
It built perfectly fine on the previous diff
I would guess the old way of building the package no longer applies (maybe with the `configureFlags` option) but I'm not sure where to start on testing that
I'd like to help with maintaining packages in future, if a maintainer could help me where I went wrong I would appreciate it :)
