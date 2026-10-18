From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/river: init, kwm: init at 0.3.0, kwim: init at 0.2.0
Date: Sun, 18 Oct 2026 19:12:02 +0000
Message-ID: <550395.rc4308343634@nixpkgs.nixlore.dev>
In-Reply-To: <550395.rc4307595611@nixpkgs.nixlore.dev>
References: <550395@nixpkgs.nixlore.dev> <550395.rc4307595611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550395#discussion_r4308343634
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/kwm.nix b/nixos/modules/programs/wayland/kwm.nix
> @@ -0,0 +1,50 @@
> [...]
> +let
> +  cfg = config.programs.kwm;
> +in
> +{
> +  options.programs.kwm = {
> +    enable = lib.mkEnableOption "kwm";
> +    package = lib.mkPackageOption pkgs "kwm" { };
> +    withUWSM = lib.mkEnableOption "uwsm (Unified Wayland Session Manager) to run river without a display manager, activating `graphical-session.target` for the portal and XDG autostart services";

kwm only reads `$XDG_CONFIG_HOME/kwm/config.zon` or `~/.config/kwm/config.zon`, so a runtime config is per-user and fits Home Manager better than a NixOS module.  For a system-wide config, the package now takes `conf` (a path or text) and compiles it in, and the `package` option's example shows `pkgs.kwm.override { conf = ./config.zon; }`.
