From: "lennis-dev" <lennis-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: Add accentColor and cursorTheme options
Date: Mon, 12 Jan 2026 13:54:12 +0000
Message-ID: <452174.rc2682378452@nixpkgs.nixlore.dev>
In-Reply-To: <452174.rc2681585566@nixpkgs.nixlore.dev>
References: <452174@nixpkgs.nixlore.dev> <452174.rc2681585566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452174#discussion_r2682378452
X-GitHub-Login: lennis-dev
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

Thanks for the feedback! I understand the concerns and agree that the proposed solution using user configuration is the better option. I’ll close this pull request.
