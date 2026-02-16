From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsi686Linux.nodejs-slim: fix build
Date: Mon, 16 Feb 2026 22:48:44 +0000
Message-ID: <491194.r3810807094@nixpkgs.nixlore.dev>
In-Reply-To: <491194@nixpkgs.nixlore.dev>
References: <491194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491194#pullrequestreview-3810807094
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the hash syntax fails to eval:

```
$ nix build github:NixOS/nixpkgs/pull/491194/merge#pkgsi686Linux.nodejs-slim
error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'nodejs-slim-24.13.1'
         whose name attribute is located at «github:NixOS/nixpkgs/1a44ff79e571abc95cdd4248a30e8ea97901a786»/pkgs/stdenv/generic/make-derivation.nix:537:13

       … while evaluating attribute 'patches' of derivation 'nodejs-slim-24.13.1'
         at «github:NixOS/nixpkgs/1a44ff79e571abc95cdd4248a30e8ea97901a786»/pkgs/stdenv/generic/make-derivation.nix:611:21:
          610|
          611|             inherit patches;
             |                     ^
          612|

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: hash '1f09k6f01h468lk9w1krlvfa4gqlcyik2jzd85ishm3pqvifwy9m' does not include a type, nor is the type otherwise known from context
```
