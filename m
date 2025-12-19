From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler: Apply patches to fix PPC64 ELFv2 support
Date: Fri, 19 Dec 2025 17:21:42 +0000
Message-ID: <462247.c3675907138@nixpkgs.nixlore.dev>
In-Reply-To: <462247@nixpkgs.nixlore.dev>
References: <462247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462247#issuecomment-3675907138
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-build -A pkgsCross.ppc64-musl.haskellPackages.hello
/nix/store/xfklsd7j6ks01ybz4rk5jmx4zdl06xfr-hello-powerpc64-unknown-linux-musl-1.0.0.2

$(nix-build -A qemu-user)/bin/qemu-ppc64 /nix/store/xfklsd7j6ks01ybz4rk5jmx4zdl06xfr-hello-powerpc64-unknown-linux-musl-1.0.0.2/bin/hello
Hello, World!
```

```
$ nix-build -A pkgsCross.ppc64-elfv2.haskellPackages.hello
/nix/store/8ymx3z3g75sgfsfn5pfqvl43g6k1fbj2-hello-powerpc64-unknown-linux-gnuabielfv2-1.0.0.2

$ $(nix-build -A qemu-user)/bin/qemu-ppc64 /nix/store/8ymx3z3g75sgfsfn5pfqvl43g6k1fbj2-hello-powerpc64-unknown-linux-gnuabielfv2-1.0.0.2/bin/hello
qemu: uncaught target signal 11 (Segmentation fault) - core dumped
[1]    2457937 segmentation fault (core dumped)  ./result-qemu-user/bin/qemu-ppc64 result/bin/hello
```
```
$ nix-build -A pkgsCross.ppc64-elfv2.haskell.compiler.ghc94 --keep-going
error: builder for '/nix/store/lhivz1xls2qlz8mhi7l1s064hqrfif90-gcc-15.2.0-powerpc64-unknown-linux-gnuabielfv2.drv' failed with exit code 2;
```
