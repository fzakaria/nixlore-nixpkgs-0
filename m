From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: Fix cross
Date: Wed, 10 Dec 2025 13:34:32 +0000
Message-ID: <469584.c3637120542@nixpkgs.nixlore.dev>
In-Reply-To: <469584@nixpkgs.nixlore.dev>
References: <469584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469584#issuecomment-3637120542
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `pkgsCross.x86_64-freebsd.postgresql`

```
nix-repl> pkgsCross.x86_64-freebsd.postgresql.stdenv.cc.bintools
«derivation /nix/store/7qqx3r4cidfiay41239qp8n09pp3fi5m-x86_64-unknown-freebsd-llvm-binutils-wrapper-21.1.2.drv»

nix-repl> pkgsCross.aarch64-multiplatform.postgresql.stdenv.cc.bintools
«derivation /nix/store/pfmm0sa8x550avwi37az29f4c43736vc-llvm-binutils-wrapper-20.1.8.drv»

nix-repl> pkgsCross.x86_64-freebsd.stdenv.cc.isClang
true
```

That platform uses clang by default so it doesn't hit this conditional https://github.com/NixOS/nixpkgs/blob/13b4a636ce64fa9619a3caefd2279ffccf5cc423/pkgs/servers/sql/postgresql/generic.nix#L174-L183
