From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests: respect meta.hydraPlatforms
Date: Fri, 27 Mar 2026 07:17:57 +0000
Message-ID: <503721.rc2999391679@nixpkgs.nixlore.dev>
In-Reply-To: <503721.rc2994845880@nixpkgs.nixlore.dev>
References: <503721@nixpkgs.nixlore.dev> <503721.rc2994845880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503721#discussion_r2999391679
X-GitHub-Login: Ma27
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

My reasoning is fairly simple: this generates the jobs inside a `allDrivers` attribute and the if/else only decides whether an attribute for `system` is added. To me it seems very wrong that this also switches the job from a test-driver to a test.

cc @wolfgangwalther who originally added this.
