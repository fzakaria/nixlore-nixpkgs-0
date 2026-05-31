From: "Kirottu" <Kirottu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/keycloak: Add option for configuring a vault
Date: Sun, 31 May 2026 07:05:41 +0000
Message-ID: <513785.rc3329842185@nixpkgs.nixlore.dev>
In-Reply-To: <513785.rc3230558969@nixpkgs.nixlore.dev>
References: <513785@nixpkgs.nixlore.dev> <513785.rc3230558969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513785#discussion_r3329842185
X-GitHub-Login: Kirottu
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

I changed the vault to use systemd credentials in the same way that it is used for SSL certs.

Unfortunately I could not find a simple enough API for looking up vault secrets externally, so the test I created only checks that the file is correctly created (and re-created on restart).
