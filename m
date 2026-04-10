From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.ghc: fix attr pointing to package set sometimes
Date: Fri, 10 Apr 2026 19:56:18 +0000
Message-ID: <507998.c4226401932@nixpkgs.nixlore.dev>
In-Reply-To: <507998@nixpkgs.nixlore.dev>
References: <507998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507998#issuecomment-4226401932
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On this PR 
```
nix-repl> pkgsStatic.ghc
error: GHC >= 9.6 can't be cross-compiled. If you meant to build a GHC cross-compiler, use `buildPackages`.
```
On master after merging
```
nix-repl> pkgsStatic.ghc
error: 'haskell.compiler.ghc810' has been removed.
nix-repl> haskell.compiler.native-bignum.ghc912
error: 'haskell.compiler.ghc810' has been removed.
```
Seems like the alias changes from https://github.com/NixOS/nixpkgs/pull/460845  ?
