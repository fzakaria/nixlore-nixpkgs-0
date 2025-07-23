From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wpa_supplicant: harden and run as unprivileged user
Date: Wed, 23 Jul 2025 21:36:13 +0000
Message-ID: <427528.rc2226737882@nixpkgs.nixlore.dev>
In-Reply-To: <427528.rc2226659555@nixpkgs.nixlore.dev>
References: <427528@nixpkgs.nixlore.dev> <427528.rc2226659555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427528#discussion_r2226737882
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wpa_supplicant.nix b/nixos/modules/services/networking/wpa_supplicant.nix
> @@ -123,30 +106,92 @@ let
> [...]
> +        UMask = "0077";
> +
> +        ExecStartPre =
> +          lib.optionals (cfg.allowAuxiliaryImperativeNetworks || !hasDeclarative) [
> +            # set up imperative config file
> +            "+${pkgs.coreutils}/bin/touch /etc/wpa_supplicant/imperative.conf"
> +            "+${pkgs.coreutils}/bin/chmod 664 /etc/wpa_supplicant/imperative.conf"
> +            "+${pkgs.coreutils}/bin/chown -R wpa_supplicant:wpa_supplicant /etc/wpa_supplicant"

It would be a bit strange: I know NixOS has already butchered the FHS, but configuration files should be in `/etc`, not in `/var`.

Anyway, this is only used when the daemon is managed imperatively, which is optional.
