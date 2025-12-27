From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tandoor-recipes: fix database leak when serving media
Date: Sat, 27 Dec 2025 12:17:07 +0000
Message-ID: <427845.rc2649112147@nixpkgs.nixlore.dev>
In-Reply-To: <427845.patch.a77e2c167239@nixpkgs.nixlore.dev>
References: <427845@nixpkgs.nixlore.dev> <427845.patch.a77e2c167239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427845#discussion_r2649112147
X-GitHub-Login: Scrumplex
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

I am a little unsure about the docs link here. As this won't be in the stable manual until 26.05, this is technically incorrect. What should we do?
