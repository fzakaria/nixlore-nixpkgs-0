From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove redundant `lib.mkOption` calls
Date: Mon, 06 Jul 2026 18:00:20 +0000
Message-ID: <538431.rc3531056492@nixpkgs.nixlore.dev>
In-Reply-To: <538431.patch.a6a0a9c36782@nixpkgs.nixlore.dev>
References: <538431@nixpkgs.nixlore.dev> <538431.patch.a6a0a9c36782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538431#discussion_r3531056492
X-GitHub-Login: FlorianFranzen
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

In all other changed package options the functional argument is name after the package. So either we use `pkg`  everywhere or we rename this `pkg` variable to `waybar`.
