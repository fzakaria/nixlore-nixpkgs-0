From: "v3rm1n0" <v3rm1n0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] omniroute: init at 3.8.53, add nixos module
Date: Wed, 11 Nov 2026 10:12:08 +0000
Message-ID: <548454.rc4536583492@nixpkgs.nixlore.dev>
In-Reply-To: <548454.rc4536579547@nixpkgs.nixlore.dev>
References: <548454@nixpkgs.nixlore.dev> <548454.rc4536579547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548454#discussion_r4536583492
X-GitHub-Login: v3rm1n0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/omniroute.nix b/nixos/modules/services/web-apps/omniroute.nix
> @@ -0,0 +1,125 @@
> [...]
> +        Useful for secrets.
> +      '';
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    services.omniroute.settings.DATA_DIR = dataDir;
> +

Add this here so the cli package doesn't have to be added separately when the service is enabled
