From: "bokicoder" <bokicoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove redundant `lib.mkOption` calls
Date: Mon, 06 Jul 2026 18:21:17 +0000
Message-ID: <538431.rc3531164433@nixpkgs.nixlore.dev>
In-Reply-To: <538431.rc3531056492@nixpkgs.nixlore.dev>
References: <538431@nixpkgs.nixlore.dev> <538431.rc3531056492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538431#discussion_r3531164433
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/waybar.nix b/nixos/modules/programs/wayland/waybar.nix
> @@ -11,11 +11,9 @@ in
> [...]
>      enable = lib.mkEnableOption "waybar, a highly customizable Wayland bar for Sway and Wlroots based compositors";
> -    package =
> -      lib.mkPackageOption pkgs "waybar" { }
> -      // lib.mkOption {
> -        apply = pkg: pkg.override { systemdSupport = true; };
> -      };
> +    package = lib.mkPackageOption pkgs "waybar" { } // {
> +      apply = pkg: pkg.override { systemdSupport = true; };

Done.
