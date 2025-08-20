From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neolight: init at 1.4.0
Date: Wed, 20 Aug 2025 14:47:11 +0000
Message-ID: <434361.rc2288427954@nixpkgs.nixlore.dev>
In-Reply-To: <434361.patch.f414de75796d@nixpkgs.nixlore.dev>
References: <434361@nixpkgs.nixlore.dev> <434361.patch.f414de75796d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434361#discussion_r2288427954
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/neolight.nix b/nixos/modules/services/x11/neolight.nix
> @@ -0,0 +1,23 @@
> [...]
> +  options.services.xserver.xkb.neolight = {
> +    package = lib.mkPackageOption pkgs "neolight" { };
> +    enable = lib.mkEnableOption "neolight xkb layout, extra keyboard layers for programming based on Neo";
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    environment.systemPackages = [ cfg.package ];
> +    environment.sessionVariables.XKB_CONFIG_ROOT = lib.mkForce "${cfg.package}/share/X11/xkb";

Since this is incompatible with extraLayouts there should be a warning of some kind. Maybe an assertion.
