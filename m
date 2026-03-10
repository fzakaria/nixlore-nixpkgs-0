From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3: propagate overrides of spliced pythons
Date: Tue, 10 Mar 2026 11:31:32 +0000
Message-ID: <498251.rc2911102035@nixpkgs.nixlore.dev>
In-Reply-To: <498251.rc2910855319@nixpkgs.nixlore.dev>
References: <498251@nixpkgs.nixlore.dev> <498251.rc2910855319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498251#discussion_r2911102035
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -165,21 +165,41 @@ let
>          );
>        }
>        // __splices;
> +      # When we override the interpreter we also need to override the spliced versions of the interpreter
> +      inputs' = lib.filterAttrs (

> If I understand correctly, this would still have the surprising override-dropping behaviour if inputs to the python package are overridden, e.g. `python.override { sqlite = sqlite-interactive; }`?

That behavior was present before https://github.com/NixOS/nixpkgs/commit/64214826833482bb3b4fd89b77aabf1248abe33b , due to the `!lib.isDerivation` condition used in the filter. TBH I'm not sure why that filter function was breaking the splicing for `pkgsCross.armv7l-hf-multiplatform.buildPackages.python3Packages.setuptools-rust`. After opening the current PR, I noticed the Lua ecosystem also uses the same filter and pretty much the same code:

https://github.com/NixOS/nixpkgs/blob/f3f83f3659992b4fb6c6d9840908a0516855a14d/pkgs/development/interpreters/lua-5/interpreter.nix#L191-L202

[I'm involved in cross compilation of lua packages too](https://github.com/NixOS/nixpkgs/pull/481511), and I haven't noticed equivalent issues. Maybe that's due to the `@inputs` in `lua-5/interpreter.nix` v.s `cpython/default.nix`.  

Do you think the correct thing to do now would be to investigate why this `lib.filter` won't work for Python? Or maybe add a `NOTE` comment?
