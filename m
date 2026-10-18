From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/river: init, kwm: init at 0.3.0, kwim: init at 0.2.0
Date: Sun, 18 Oct 2026 15:22:39 +0000
Message-ID: <550395.rc4307578741@nixpkgs.nixlore.dev>
In-Reply-To: <550395.patch.a1b0991d4dad@nixpkgs.nixlore.dev>
References: <550395@nixpkgs.nixlore.dev> <550395.patch.a1b0991d4dad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550395#discussion_r4307578741
X-GitHub-Login: evanwporter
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

Why is this pulling in these packages by default? Not everyone uses foot, not do they use swaylock. Is KWM automatically configured to use swaylock?

Also dmenu is x11 only, so running this would require xwayland.

Tbh I think the default list of packages should be scrapped.
