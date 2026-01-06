From: "zacharyarnaise" <zacharyarnaise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ly: add support for auto-login
Date: Tue, 06 Jan 2026 22:34:34 +0000
Message-ID: <473013.rc2666501944@nixpkgs.nixlore.dev>
In-Reply-To: <473013.rc2661043476@nixpkgs.nixlore.dev>
References: <473013@nixpkgs.nixlore.dev> <473013.rc2661043476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473013#discussion_r2666501944
X-GitHub-Login: zacharyarnaise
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

Right, wouldn't have hurt if it was always included but it's not needed anyway so I made the changes.
