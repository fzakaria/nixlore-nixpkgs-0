From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libcap_ng: 0.9.3 -> 0.9.5
Date: Sun, 13 Sep 2026 00:58:02 +0000
Message-ID: <555423.c5649811155@nixpkgs.nixlore.dev>
In-Reply-To: <555423@nixpkgs.nixlore.dev>
References: <555423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555423#issuecomment-5649811155
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could it be that the update broke static compilation and though binfmt with static qemu?

pkgsStatic.libcap_ng

```
make  lib_test thread_test change_id_test file_caps_test securebits_test
make[3]: Entering directory '/build/source/src/test'
x86_64-unknown-linux-musl-gcc -DHAVE_CONFIG_H -I. -I../..  -I../.. -I../../src   -g -O2 -c -o lib_test.o lib_test.c
x86_64-unknown-linux-musl-gcc -DHAVE_CONFIG_H -I. -I../..  -I../.. -I../../src   -g -O2 -c -o thread_test.o thread_test.c
x86_64-unknown-linux-musl-gcc -DHAVE_CONFIG_H -I. -I../..  -I../.. -I../../src   -g -O2 -c -o change_id_test.o change_id_test.c
x86_64-unknown-linux-musl-gcc -DHAVE_CONFIG_H -I. -I../..  -I../.. -I../../src   -g -O2 -c -o file_caps_test.o file_caps_test.c
x86_64-unknown-linux-musl-gcc -DHAVE_CONFIG_H -I. -I../..  -I../.. -I../../src   -g -O2 -c -o securebits_test.o securebits_test.c
/nix/store/svx59425zxp552p2b8gm11qj5r09b56i-bash-5.3p15/bin/bash ../../libtool  --tag=CC   --mode=link x86_64-unknown-linux-musl-gcc  -g -O2   -o thread_test thread_test.o ../../src/libcap-ng.la -lpthread
/nix/store/svx59425zxp552p2b8gm11qj5r09b56i-bash-5.3p15/bin/bash ../../libtool  --tag=CC   --mode=link x86_64-unknown-linux-musl-gcc  -g -O2   -o securebits_test securebits_test.o ../../src/libcap-ng.la
/nix/store/svx59425zxp552p2b8gm11qj5r09b56i-bash-5.3p15/bin/bash ../../libtool  --tag=CC   --mode=link x86_64-unknown-linux-musl-gcc  -g -O2   -o file_caps_test file_caps_test.o ../../src/libcap-ng.la
libtool: link: x86_64-unknown-linux-musl-gcc -g -O2 -o thread_test thread_test.o  ../../src/.libs/libcap-ng.a -lpthread
libtool: link: x86_64-unknown-linux-musl-gcc -g -O2 -o securebits_test securebits_test.o  ../../src/.libs/libcap-ng.a
libtool: link: x86_64-unknown-linux-musl-gcc -g -O2 -o file_caps_test file_caps_test.o  ../../src/.libs/libcap-ng.a
/nix/store/60lv8wlcr99wv4ck3sk9fzcbb4jbk2n6-x86_64-unknown-linux-musl-binutils-2.46/bin/x86_64-unknown-linux-musl-ld.bfd: /nix/store/x3ga6nq5bxfnip0lz80zb2pi111y914a-musl-static-x86_64-unknown-linux-musl-1.2.6/lib/libc.a(xattr.lo): in function `fgetxattr':
(.text.fgetxattr+0x0): multiple definition of `fgetxattr'; file_caps_test.o:/build/source/src/test/file_caps_test.c:78: first defined here
/nix/store/60lv8wlcr99wv4ck3sk9fzcbb4jbk2n6-x86_64-unknown-linux-musl-binutils-2.46/bin/x86_64-unknown-linux-musl-ld.bfd: /nix/store/x3ga6nq5bxfnip0lz80zb2pi111y914a-musl-static-x86_64-unknown-linux-musl-1.2.6/lib/libc.a(xattr.lo): in function `fsetxattr':
(.text.fsetxattr+0x0): multiple definition of `fsetxattr'; file_caps_test.o:/build/source/src/test/file_caps_test.c:129: first defined here
collect2: error: ld returned 1 exit status
make[3]: *** [Makefile:634: file_caps_test] Error 1
make[3]: *** Waiting for unfinished jobs....
make[3]: Leaving directory '/build/source/src/test'
make[2]: *** [Makefile:995: check-am] Error 2
make[2]: Leaving directory '/build/source/src/test'
make[1]: *** [Makefile:622: check-recursive] Error 1
make[1]: Leaving directory '/build/source/src'
make: *** [Makefile:466: check-recursive] Error 1
```
