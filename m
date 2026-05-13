From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/keycloak: Add option for configuring a vault
Date: Wed, 13 May 2026 00:01:22 +0000
Message-ID: <513785.rc3230558969@nixpkgs.nixlore.dev>
In-Reply-To: <513785.patch.8843bbe07e77@nixpkgs.nixlore.dev>
References: <513785@nixpkgs.nixlore.dev> <513785.patch.8843bbe07e77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513785#discussion_r3230558969
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
> @@ -711,8 +726,18 @@ in
>                "L+".argument = "${f}";
>              };
>            }) cfg.realmFiles;
> +          vaultList =
> +            if (cfg.vault != null) then
> +              (lib.mapAttrsToList (name: value: {
> +                name = "/run/keycloak/secrets/${name}";

The unit has `RuntimeDirectory = "keycloak"` with the default `RuntimeDirectoryPreserve = no`, so `/run/keycloak` is wiped every time the service stops. `systemd-tmpfiles --create` only runs at boot, which means a plain `systemctl restart keycloak` leaves this directory empty until the next reboot. I believe vault lookups happen continuously at runtime, so this will manifest as production secrets going missing on restart.

We should probably do either of these two things:
1. set `RuntimeDirectoryPreserve = "yes"` on the keycloak unit, or
2. create the symlinks inline in the unit's `script` (I think the SSL cert copy a few lines below already uses this pattern).

Either way, could we add a NixOS test that restarts keycloak with a vault entry configured and verifies a lookup still resolves?
