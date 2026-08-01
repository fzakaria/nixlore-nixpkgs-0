From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.markdown: loosen lua dependency to allow 5.4
Date: Sat, 01 Aug 2026 13:16:46 +0000
Message-ID: <547964.c5151588360@nixpkgs.nixlore.dev>
In-Reply-To: <547964@nixpkgs.nixlore.dev>
References: <547964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547964#issuecomment-5151588360
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lua54Packages.luaposix` is used in pinnacle but blocked by `markdown` on master. So it this PR doesn't technically block 547965, but another fix besides that one is needed.

```
𑁱 nix build -f . lua54Packages.luaposix
error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'lua5.4-luaposix-36.3-1'
         whose name attribute is located at /home/adam/git/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:651:11

       … while evaluating attribute 'LUAROCKS_CONFIG' of derivation 'lua5.4-luaposix-36.3-1'

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Refusing to evaluate package 'lua5.4-markdown-0.33-1' in /home/adam/git/nixpkgs/pkgs/development/lua-modules/generated-packages.nix:4684 because it has problems:
       - broken: This package is broken.
```
