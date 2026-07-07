From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cosmic: use oo7 for Secret portal
Date: Tue, 07 Jul 2026 11:25:55 +0000
Message-ID: <539086.rc3535987781@nixpkgs.nixlore.dev>
In-Reply-To: <539086.patch.06c8448645ee@nixpkgs.nixlore.dev>
References: <539086@nixpkgs.nixlore.dev> <539086.patch.06c8448645ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539086#discussion_r3535987781
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
> @@ -164,7 +168,9 @@ in
>      networking.networkmanager.enable = lib.mkDefault true;
>      services.acpid.enable = lib.mkDefault true;
>      services.avahi.enable = lib.mkDefault true;
> -    services.gnome.gnome-keyring.enable = lib.mkDefault true;
> +    # COSMIC's upstream portal config prefers oo7-portal for
> +    # org.freedesktop.impl.portal.Secret, with gnome-keyring only as fallback.
> +    services.gnome.gnome-keyring.enable = lib.mkDefault false;

1. Let's keep gnome-keyring enabled until 26.11 goes EoL. I'd prefer `lib.mkDefault (lib.versionAtLeast lib.version "27.05")`.
2. When gnome-keyring is enabled, lets display a warning that it will be disabled in 26.11 and that one should migrate to OO7 at their earliest convenience.
