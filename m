From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ly: add support for auto-login
Date: Mon, 05 Jan 2026 10:37:46 +0000
Message-ID: <473013.rc2661043476@nixpkgs.nixlore.dev>
In-Reply-To: <473013.patch.8ea20e5812c2@nixpkgs.nixlore.dev>
References: <473013@nixpkgs.nixlore.dev> <473013.patch.8ea20e5812c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473013#discussion_r2661043476
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/ly.nix b/nixos/modules/services/display-managers/ly.nix
> @@ -82,17 +88,31 @@ in
> [...]
> +    security.pam.services = {
> +      ly = {
> +        startSession = true;
> +        unixAuth = true;
> +        enableGnomeKeyring = lib.mkDefault config.services.gnome.gnome-keyring.enable;
> +      };
> +
> +      ly-autologin.text = ''

So this is included unconditionally?
