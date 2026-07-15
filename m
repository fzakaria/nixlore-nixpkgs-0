From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keycloak: move build step to make derivation reproducible
Date: Wed, 15 Jul 2026 02:05:57 +0000
Message-ID: <446474.rc3583986427@nixpkgs.nixlore.dev>
In-Reply-To: <446474.patch.8d72175e6c4f@nixpkgs.nixlore.dev>
References: <446474@nixpkgs.nixlore.dev> <446474.patch.8d72175e6c4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446474#discussion_r3583986427
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
> @@ -757,13 +765,24 @@ in
>              # sequences.
>              sed -i '/db-/ s|\\|\\\\|g' /run/keycloak/conf/keycloak.conf
>  
> +            # The Keycloak build phase changes Quarkus JAR files.
> +            # Only copy them in if they don't initially exist.
> +            mkdir -p /var/lib/keycloak/lib
> +            cp --no-preserve=all --update=none -r ${pkgs.keycloak}/lib/quarkus* /var/lib/keycloak/lib/

```suggestion
            cp --no-preserve=all --update=none -r ${cfg.package}/lib/quarkus* /var/lib/keycloak/lib/
```
