From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bezel: 1.0.0 -> 1.1.0, nixos/bezel: init
Date: Fri, 26 Jun 2026 03:39:20 +0000
Message-ID: <534821.rc3478997438@nixpkgs.nixlore.dev>
In-Reply-To: <534821.rc3472986686@nixpkgs.nixlore.dev>
References: <534821@nixpkgs.nixlore.dev> <534821.rc3472986686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534821#discussion_r3478997438
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/bezel.nix b/nixos/modules/services/hardware/bezel.nix
> @@ -0,0 +1,35 @@
> [...]
> +{
> +  options.services.bezel = {
> +    enable = lib.mkEnableOption "Bezel trackpad gesture daemon";
> +    package = lib.mkPackageOption pkgs "bezel" { };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    systemd.user.services.bezel = {

I added `extraPrograms` to the programs modules, since I think that's more appropriate.  That way, the user isn't inclined to use the service modules if all they want is for bezel to be installed to `PATH` and with proper `udev` rules.
