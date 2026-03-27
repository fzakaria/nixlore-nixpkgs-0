From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests: respect meta.hydraPlatforms
Date: Fri, 27 Mar 2026 08:07:10 +0000
Message-ID: <503721.rc2999563094@nixpkgs.nixlore.dev>
In-Reply-To: <503721.rc2994845880@nixpkgs.nixlore.dev>
References: <503721@nixpkgs.nixlore.dev> <503721.rc2994845880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503721#discussion_r2999563094
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release.nix b/nixos/release.nix
> @@ -58,12 +63,17 @@ let
> [...]
> -              ${system} = hydraJob config.driver;
> -            };
> +          let
> +            inherit (config) driver;
> +          in
> +          lib.optionalAttrs (builtins.elem system (getPlatforms driver)) (
> +            if attrNamesOnly then
> +              hydraJob driver

Looks like that was a copy&paste mistake in my commit e3f583c5bf44c1bf8f62ae2e2dae2b65e7ca0500.
