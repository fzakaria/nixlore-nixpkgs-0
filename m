From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add Ringboard pkg and service module
Date: Wed, 01 Oct 2025 00:22:31 +0000
Message-ID: <445583.rc2393123648@nixpkgs.nixlore.dev>
In-Reply-To: <445583.patch.d1a084e77792@nixpkgs.nixlore.dev>
References: <445583@nixpkgs.nixlore.dev> <445583.patch.d1a084e77792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445583#discussion_r2393123648
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ringboard.nix b/nixos/modules/services/misc/ringboard.nix
> @@ -0,0 +1,79 @@
> [...]
> +  cfg = config.services.ringboard;
> +in
> +{
> +  options.services.ringboard = {
> +    x11.enable = lib.mkEnableOption "X11 support for Ringboard";
> +    wayland.enable = lib.mkEnableOption "Wayland support for Ringboard";
> +    x11Package = lib.mkPackageOption pkgs "ringboard" { };
> +    waylandPackage = lib.mkPackageOption pkgs "ringboard-wayland" { };

Not a big deal, but it feels a bit weird to have `x11.enable` but not `x11.package`. I think it would be better to either have `x11.enable` and `x11.package` or `enableX11` and `x11Package` for consistency.
