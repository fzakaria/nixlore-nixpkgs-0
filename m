From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux-pam: fix platform checks for audit/logind
Date: Wed, 27 Aug 2025 23:01:32 +0000
Message-ID: <432924.c3230008776@nixpkgs.nixlore.dev>
In-Reply-To: <432924@nixpkgs.nixlore.dev>
References: <432924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432924#issuecomment-3230008776
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this somehow broke `x86_64-freebsd` (at least cross building from x86_64-linux)
```
002e2897e6eeeaeee41735e3e3259eb74275126b is the first bad commit
commit 002e2897e6eeeaeee41735e3e3259eb74275126b (HEAD)
Author: Grimmauld <Grimmauld@grimmauld.de>
Date:   2025-08-11T22:45:43 GMT

    util-linux: don't build pam support on static

 pkgs/by-name/ut/util-linux/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)
```
before this commit:
```sh
$ nix eval .#pkgsCross.x86_64-freebsd.stdenv
«derivation /nix/store/3fiqmrrj4gzm1cyscrbrna80mch4xfab-stdenv-linux.drv»
```
since this commit:
```sh
$ nix eval .#pkgsCross.x86_64-freebsd.stdenv
error:
       … while evaluating an expression to select 'drvPath' on it
         at «internal»:1:552:
       … while evaluating strict
         at «internal»:1:552:
       (stack trace truncated; use '--show-trace' to show the full trace)

       error: infinite recursion encountered
       at /nix/store/d8gyg6hlsmh2823fl3dfvq222a0k0w40-source/pkgs/os-specific/bsd/freebsd/pkgs/mkDerivation.nix:116:44:
          115|     // (builtins.removeAttrs attrs [ "env" ])
          116|     // lib.optionalAttrs (stdenv'.hasCC && stdenv'.cc.isClang or false && attrs.clangFixup or true) {
             |                                            ^
          117|       preBuild = ''
```
