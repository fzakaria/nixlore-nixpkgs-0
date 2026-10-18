From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/river: init, kwm: init at 0.3.0, kwim: init at 0.2.0
Date: Sun, 18 Oct 2026 15:27:53 +0000
Message-ID: <550395.rc4307595611@nixpkgs.nixlore.dev>
In-Reply-To: <550395.patch.a1b0991d4dad@nixpkgs.nixlore.dev>
References: <550395@nixpkgs.nixlore.dev> <550395.patch.a1b0991d4dad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550395#discussion_r4307595611
X-GitHub-Login: evanwporter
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

Also it would be nice to have a config option. Where the user can either specify a path to the `config.zon` or a text or a nix attr structure (there's probably something out there to assist in serializing nix attr into zig zon files).

Then it would automatically link the config zon to the `XDG_CONFIG_HOME` config directory (see https://github.com/kewuaa/kwm#runtime). But maybe this is something that belongs in home manager?

Also see my comments on compiling the config.zon into the exe.
