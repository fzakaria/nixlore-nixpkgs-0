From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] top-level/release-attrpaths-superset: remove __attrsFailEvaluation
Date: Thu, 24 Jul 2025 13:22:25 +0000
Message-ID: <428015.rc2228511837@nixpkgs.nixlore.dev>
In-Reply-To: <428015.rc2228503105@nixpkgs.nixlore.dev>
References: <428015@nixpkgs.nixlore.dev> <428015.rc2228503105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428015#discussion_r2228511837
X-GitHub-Login: wolfgangwalther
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

I don't think `pkgs.luaPackages` was added here - but it took me a while to figure this exact case out while I was editing as well.

It extends `lp.luaPackages` without fallback, so that must already exist. And that will be the same as `pkgs.luaPackages`.

This is just a simple override with multiple layers.

TLDR: The answer is "yes".
