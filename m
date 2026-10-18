From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/river: init, kwm: init at 0.3.0, kwim: init at 0.2.0
Date: Sun, 18 Oct 2026 19:11:59 +0000
Message-ID: <550395.rc4308343386@nixpkgs.nixlore.dev>
In-Reply-To: <550395.rc4307578741@nixpkgs.nixlore.dev>
References: <550395@nixpkgs.nixlore.dev> <550395.rc4307578741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550395#discussion_r4308343386
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/kwm.nix b/nixos/modules/programs/wayland/kwm.nix
> @@ -0,0 +1,50 @@
> [...]
> +    package = lib.mkPackageOption pkgs "kwm" { };
> +    withUWSM = lib.mkEnableOption "uwsm (Unified Wayland Session Manager) to run river without a display manager, activating `graphical-session.target` for the portal and XDG autostart services";
> +    extraPackages = lib.mkOption {
> +      type = with lib.types; listOf package;
> +      default = with pkgs; [
> +        swaylock
> +        foot
> +        dmenu

Fair point.  kwm's default config (`config.def.zon`) only launches `foot` and `wmenu-run`, so the defaults are now `[ foot wmenu ]`, and swaylock and dmenu are gone.  The river module now defaults to an empty list, since river itself doesn't launch anything.
