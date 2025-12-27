From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tandoor-recipes: fix database leak when serving media
Date: Sat, 27 Dec 2025 14:52:59 +0000
Message-ID: <427845.rc2649174096@nixpkgs.nixlore.dev>
In-Reply-To: <427845.rc2649112147@nixpkgs.nixlore.dev>
References: <427845@nixpkgs.nixlore.dev> <427845.rc2649112147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427845#discussion_r2649174096
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/tandoor-recipes.nix b/nixos/modules/services/misc/tandoor-recipes.nix
> @@ -101,6 +106,10 @@ in
>    };
> 
>    config = lib.mkIf cfg.enable {
> +    warnings = lib.mkIf (!useNewMediaRoot && !(cfg.extraConfig ? MEDIA_ROOT)) [
> +      "`services.tandoor-recipes.extraConfig.MEDIA_ROOT` is unset. This is considered insecure for `system.stateVersion` < 26.05. See https://nixos.org/manual/nixos/stable/#module-services-tandoor-recipes-migrating-media for migration instructions."

You can link to the unstable manual, which should always have this section.
