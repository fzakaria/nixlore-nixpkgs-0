From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sage: sage-tests take too long to run (24+ hrs) on aarch64-darwin
Date: Sun, 26 Jul 2026 11:24:40 +0000
Message-ID: <545650.c5083261370@nixpkgs.nixlore.dev>
In-Reply-To: <545650@nixpkgs.nixlore.dev>
References: <545650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545650#issuecomment-5083261370
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems plausible, because Sage does not even build on x86_64-linux if I unscope the change that disabled NTL threads. It fails with:

```
[1193/1773] Linking target src/sage/libs/eclib/mwrank.cpython-314-x86_64-linux-gnu.so
FAILED: [code=1] src/sage/libs/eclib/mwrank.cpython-314-x86_64-linux-gnu.so 
g++  -o src/sage/libs/eclib/mwrank.cpython-314-x86_64-linux-gnu.so src/sage/libs/eclib/mwrank.cpython-314-x86_64-linux-gnu.so.p/meson-generated_src_sage_libs_eclib_mwrank.pyx.cpp.o -Wl,--as-needed -Wl,--allow-shlib-undefined -Wl,-O1 -shared -fPIC -Wl,--start-group /nix/store/3b6hnqqpp6pi9lqqs60plhmjs3zgcz7j-eclib-20250627/lib/libec.so -lecl /nix/store/y6g9i1jv7j1x20dj16xnqy3cidjq77fk-flint-3.6.0/lib/libflint.so /nix/store/hd4cbx3hbjsmfyvw68y02gp4rcvs150s-gmp-with-cxx-6.3.0/lib/libgmp.so /nix/store/mx560cjkbif8b1r7q4mr7s01jm4zvkcb-mpfr-4.2.2/lib/libmpfr.so -Wl,--end-group
/nix/store/b01rwyg0ii5v8r50yrikcs5af64x0v0q-binutils-2.46/bin/ld.bfd: _ZN3NTL2RR4precE: TLS reference in /nix/store/3b6hnqqpp6pi9lqqs60plhmjs3zgcz7j-eclib-20250627/lib/libec.so mismatches non-TLS reference in src/sage/libs/eclib/mwrank.cpython-314-x86_64-linux-gnu.so.p/meson-generated_src_sage_libs_eclib_mwrank.pyx.cpp.o
/nix/store/b01rwyg0ii5v8r50yrikcs5af64x0v0q-binutils-2.46/bin/ld.bfd: /nix/store/3b6hnqqpp6pi9lqqs60plhmjs3zgcz7j-eclib-20250627/lib/libec.so: error adding symbols: bad value
collect2: error: ld returned 1 exit status
```
