From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wireless: add pkcs11 option for smartcard/TPM EAP-TLS
Date: Thu, 27 Aug 2026 00:37:51 +0000
Message-ID: <550650.rc3867807278@nixpkgs.nixlore.dev>
In-Reply-To: <550650.patch.2dca23ab8aa0@nixpkgs.nixlore.dev>
References: <550650@nixpkgs.nixlore.dev> <550650.patch.2dca23ab8aa0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550650#discussion_r3867807278
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wpa_supplicant.nix b/nixos/modules/services/networking/wpa_supplicant.nix
> @@ -154,14 +170,27 @@ let
>            "/dev/rfkill"
>          ]
>          ++ lib.optional cfg.dbusControlled "/run/dbus"
> -        ++ lib.optional cfg.allowAuxiliaryImperativeNetworks "/etc/wpa_supplicant";
> +        ++ lib.optional cfg.allowAuxiliaryImperativeNetworks "/etc/wpa_supplicant"
> +        # token access for the PKCS#11 backends
> +        ++ lib.optionals cfg.pkcs11.enable [
> +          "-/dev/tpmrm0"

I guess there's no wildcard pattern we could use here to give access to all kernel TPM resource managers? It's fairly uncommon to have more than one TPM, but possible with software emulation.
