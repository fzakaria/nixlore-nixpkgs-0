From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wpa_supplicant: harden and run as unprivileged user
Date: Thu, 24 Jul 2025 11:30:39 +0000
Message-ID: <427528.rc2228250212@nixpkgs.nixlore.dev>
In-Reply-To: <427528.rc2226659555@nixpkgs.nixlore.dev>
References: <427528@nixpkgs.nixlore.dev> <427528.rc2226659555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427528#discussion_r2228250212
X-GitHub-Login: SuperSandro2000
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

I don't think that would be a good idea to deviate a lot from the upstream default.
