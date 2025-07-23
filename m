From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wpa_supplicant: harden and run as unprivileged user
Date: Wed, 23 Jul 2025 20:48:41 +0000
Message-ID: <427528.rc2226659555@nixpkgs.nixlore.dev>
In-Reply-To: <427528.patch.d7535dd04305@nixpkgs.nixlore.dev>
References: <427528@nixpkgs.nixlore.dev> <427528.patch.d7535dd04305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427528#discussion_r2226659555
X-GitHub-Login: illdefined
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

Would it perhaps make sense to put this in `/var/lib` instead?

It might not be a particularly common use case, but I personally keep my `/etc` read‐only, and wpa_supplicant does not require it to be placed there.
