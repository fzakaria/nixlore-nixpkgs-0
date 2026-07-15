From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keycloak: move build step to make derivation reproducible
Date: Wed, 15 Jul 2026 02:14:39 +0000
Message-ID: <446474.rc3584014073@nixpkgs.nixlore.dev>
In-Reply-To: <446474.patch.8d72175e6c4f@nixpkgs.nixlore.dev>
References: <446474@nixpkgs.nixlore.dev> <446474.patch.8d72175e6c4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446474#discussion_r3584014073
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
> @@ -500,16 +500,24 @@ in
> [...]
> -            quarkus-systemd-notify
> -            quarkus-systemd-notify-deployment
> -          ]);
> -      };
> +      providers =
> +        pkgs.runCommand "keycloak-providers"
> +          {
> +            plugins = cfg.plugins ++ [

the old `keycloakBuild` override had `enabledPlugins ++ cfg.plugins`, so i think this will make `keycloak.override { plugins = ... }` stop working and forces people to use `services.keycloak.plugins` instead. same thing for `extraFeatures/disabledFeatures` removing the associated `keycloak.override { ... }` path.

this might be worthy of a release note?
