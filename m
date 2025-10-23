From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] duckdb: 1.3.2 -> 1.4.1; python3Packages.duckdb: 1.3.2 -> 1.4.1; python3Packages.{sqlglot,narwhals,frictionless}: fixes
Date: Thu, 23 Oct 2025 13:23:34 +0000
Message-ID: <444225.rc2455125262@nixpkgs.nixlore.dev>
In-Reply-To: <444225.rc2455049178@nixpkgs.nixlore.dev>
References: <444225@nixpkgs.nixlore.dev> <444225.rc2455049178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444225#discussion_r2455125262
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlfmt/default.nix b/pkgs/development/python-modules/sqlfmt/default.nix
> @@ -68,8 +68,14 @@ buildPythonPackage rec {
>    ++ lib.flatten (builtins.attrValues optional-dependencies);
>    versionCheckProgramArg = "--version";
>  
> +  preCheck = ''
> +    export PATH="$PATH:$out/bin";
> +  '';
> +

> Can you also guide me how I can run the nice `nixpkgs-review` which @cameronraysmith did above?

You can either run it locally, using your own compute to build the derivations.
Simply `nix-shell -p nixpkgs-review` to get it. (Or add it to your packages).

If you want to test for all architectures, you might want to use [nixpkgs-review-gha](https://github.com/Defelo/nixpkgs-review-gha) which lets you leverage GitHub runners.
While it supports all four main platforms, build capacity if very limited (not suited) for this PR.
