From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neolight: init at 1.4.0
Date: Sun, 17 Aug 2025 07:25:05 +0000
Message-ID: <434361.rc2280764191@nixpkgs.nixlore.dev>
In-Reply-To: <434361.patch.f414de75796d@nixpkgs.nixlore.dev>
References: <434361@nixpkgs.nixlore.dev> <434361.patch.f414de75796d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434361#discussion_r2280764191
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/neolight.nix b/nixos/modules/services/x11/neolight.nix
> @@ -0,0 +1,25 @@
> [...]
> +    enable = lib.mkEnableOption "Enable neolight xkb layout, extra keyboard layers for programming based on Neo";
> +  };
> +
> +  # implementation
> +  config = lib.mkIf cfg.enable {
> +    environment.systemPackages = [ cfg.package ];
> +    environment.sessionVariables.XKB_CONFIG_ROOT = lib.mkForce "${cfg.package}/share/X11/xkb";
> +  };

Also must add yourself to the module maintainers: https://github.com/NixOS/nixpkgs/tree/master/nixos#new-modules

> Maintainers should be declared in `meta.maintainers`.
