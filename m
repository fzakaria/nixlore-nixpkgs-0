From: "pelikanade" <pelikanade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: add xwayland-satellite option
Date: Sat, 25 Oct 2025 12:48:28 +0000
Message-ID: <442948.rc2462766692@nixpkgs.nixlore.dev>
In-Reply-To: <442948.patch.71ba0309fafb@nixpkgs.nixlore.dev>
References: <442948@nixpkgs.nixlore.dev> <442948.patch.71ba0309fafb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442948#discussion_r2462766692
X-GitHub-Login: pelikanade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/niri/xwayland-satellite.nix b/nixos/modules/programs/wayland/niri/xwayland-satellite.nix
> @@ -0,0 +1,27 @@
> [...]
> +}:
> +let
> +  cfg = config.programs.niri.xwayland-satellite;
> +in
> +{
> +  options.programs.niri.xwayland-satellite = {
> +    enable = lib.mkEnableOption "xwayland-satellite for Niri" // {
> +      default = true;

Will this install `xwayland-satellite` for *everyone* even if they don't have niri enabled? 🤔

or should it be `config.programs.niri.enable`
