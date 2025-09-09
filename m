From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc902Binary: bump LLVM by wrapping `opt(1)`
Date: Tue, 09 Sep 2025 07:57:20 +0000
Message-ID: <440271.c3269397246@nixpkgs.nixlore.dev>
In-Reply-To: <440271@nixpkgs.nixlore.dev>
References: <440271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440271#issuecomment-3269397246
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says that 1bda5b199d3bf976e9367ea3c51d854f6e8bcbde `haskell.compiler.ghc{924,963,984}Binary: remove LLVM‐related dead code` caused eval failures in `master` for `ghc.bootPkgs.GlomeVec`:
```
$ nix-instantiate -A ghc.bootPkgs.GlomeVec
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'GlomeVec-0.2'
         whose name attribute is located at pkgs/stdenv/generic/make-derivation.nix:539:13

       … while evaluating attribute 'buildInputs' of derivation 'GlomeVec-0.2'
         at pkgs/stdenv/generic/make-derivation.nix:591:13:
          590|             depsHostHost = elemAt (elemAt dependencies 1) 0;
          591|             buildInputs = elemAt (elemAt dependencies 1) 1;
             |             ^
          592|             depsTargetTarget = elemAt (elemAt dependencies 2) 0;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: expected a set but found null: null
```
