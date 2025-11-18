From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] maintainers/scripts/check-hydra-by-maintainer: cleanup
Date: Tue, 18 Nov 2025 10:43:13 +0000
Message-ID: <452553.rc2537479479@nixpkgs.nixlore.dev>
In-Reply-To: <452553.rc2441358527@nixpkgs.nixlore.dev>
References: <452553@nixpkgs.nixlore.dev> <452553.rc2441358527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452553#discussion_r2537479479
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/check-hydra-by-maintainer.nix b/maintainers/scripts/check-hydra-by-maintainer.nix
> @@ -53,14 +57,21 @@ pkgs.stdenvNoCC.mkDerivation {
> [...]
>    '';
>    shellHook =
>      let
> -      command = "hydra-check ${lib.escapeShellArgs packages}";
> +      # trying to only add spaces as necessary for optional args
> +      # with optStr don't need spaces between nix templating
> +      optStr = cond: string: lib.optionalString cond "${string} ";
> +      command = "hydra-check ${optStr short "--short"}${optStr (extra != "") extra}${lib.escapeShellArgs packages}";

rebased & adopted :)
