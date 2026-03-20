From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: Fix libffi error in cross-compiler build
Date: Fri, 20 Mar 2026 09:00:42 +0000
Message-ID: <501439.c4096693088@nixpkgs.nixlore.dev>
In-Reply-To: <501439@nixpkgs.nixlore.dev>
References: <501439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501439#issuecomment-4096693088
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is compatible with the qemu-based iserv-proxy external-interpreter
``` 
$ nix-build -A pkgsCross.riscv64.haskell.packages.ghc912.th-orphans
/nix/store/cd58fv3lh6jplfszy2kq0w3i0pv517gq-th-orphans-riscv64-unknown-linux-gnu-0.13.17
```

and fixes the cross-compiler to `loongarch`
```
$ nix-build -A pkgsCross.loongarch64-linux.haskell.packages.ghc912.hello
/nix/store/i2x4k92jb2pazyqdavff780qxdy53xl6-hello-loongarch64-unknown-linux-gnu-1.0.0.2
$ ./result-qemu-user/bin/qemu-loongarch64 result/bin/hello
Hello, World!
``` 

though `iserv-proxy` doesn't work there
```
$ nix-build -A pkgsCross.loongarch64-linux.haskell.packages.ghc912.th-orphans
...
Listening on port 5123
iserv-proxy-interpreter: tmp/nix/store/vbsbv60r8rghzqivlg764dddk8d7nf5n-loongarch64-unknown-linux-gnu-ghc-9.12.2/lib/loongarch64-unknown-linux-gnu-ghc-9.12.2/lib/loongarch64-linux-ghc-9.12.2-2f9c/ghc-prim-0.13.0-0a50/libHSghc-prim-0.13.0-0a50.a: RTS linker not implemented on loongarch64
iserv-proxy-interpreter: Uncaught exception ghc-internal:GHC.Internal.Exception.ErrorCall:
``` 
as it hits
https://gitlab.haskell.org/ghc/ghc/-/blob/f8817879f94e4ea3e603808fd6370b8365818911/rts/linker/Elf.c#L442
