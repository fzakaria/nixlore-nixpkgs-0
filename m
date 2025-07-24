From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] top-level/release-attrpaths-superset: remove __attrsFailEvaluation
Date: Thu, 24 Jul 2025 13:19:08 +0000
Message-ID: <428015.rc2228503105@nixpkgs.nixlore.dev>
In-Reply-To: <428015.patch.59233ecd0d0d@nixpkgs.nixlore.dev>
References: <428015@nixpkgs.nixlore.dev> <428015.patch.59233ecd0d0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428015#discussion_r2228503105
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/default.nix b/pkgs/development/interpreters/lua-5/default.nix
> @@ -90,16 +90,7 @@ let
> [...]
> -        in
> -        lp
> -        // {
> -          luaPackages = lp.luaPackages // {
> -            __attrsFailEvaluation = true;
> -          };
> -        };
> +      pkgs = luaPackages;

Does this retain the `pkgs.luaPackages` alias that was previously done manually?

I.e.

```nix
pkgs = luaPackages // { inherit luaPackages; };
```
