From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests: respect meta.hydraPlatforms
Date: Thu, 26 Mar 2026 13:19:49 +0000
Message-ID: <503721.rc2994845880@nixpkgs.nixlore.dev>
In-Reply-To: <503721.patch.2bf826c902e4@nixpkgs.nixlore.dev>
References: <503721@nixpkgs.nixlore.dev> <503721.patch.2bf826c902e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503721#discussion_r2994845880
X-GitHub-Login: jfly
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

This is a material change. Previously we were passing `config.test`. Was this intentional?
