From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: Add accentColor and cursorTheme options
Date: Mon, 12 Jan 2026 10:04:54 +0000
Message-ID: <452174.rc2681585566@nixpkgs.nixlore.dev>
In-Reply-To: <452174.patch.b840599dd29b@nixpkgs.nixlore.dev>
References: <452174@nixpkgs.nixlore.dev> <452174.patch.b840599dd29b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452174#discussion_r2681585566
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/gdm.nix b/nixos/modules/services/display-managers/gdm.nix
> @@ -241,6 +285,11 @@ in
>      environment.systemPackages = [
>        pkgs.adwaita-icon-theme
>        pkgs.gdm # For polkit rules
> +      lib.optionals
> +      (cfg.cursorTheme != null && cfg.cursorTheme.package != null)
> +      [
> +        cfg.cursorTheme.package
> +      ] # For cursor theme

These will be three separate list items.
