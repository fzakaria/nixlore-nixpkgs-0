From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/komodo-periphery: v2.0.0+ support
Date: Thu, 16 Apr 2026 23:02:45 +0000
Message-ID: <482922.rc3096872251@nixpkgs.nixlore.dev>
In-Reply-To: <482922.patch.ba380a05c9bb@nixpkgs.nixlore.dev>
References: <482922@nixpkgs.nixlore.dev> <482922.patch.ba380a05c9bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482922#discussion_r3096872251
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/komodo-periphery.nix b/nixos/modules/services/admin/komodo-periphery.nix
> @@ -292,37 +745,67 @@ in
> [...]
> +        ];
> +
> +        # Load environment files in order:
> +        # 1. Generated environment file with sensitive data (all *File options and direct config)
> +        # 2. User-provided environmentFile (if specified)
> +        EnvironmentFile =
> +          lib.optional needsEnvScript "-/run/komodo-periphery/env"
> +          ++ lib.optional (cfg.environmentFile != null) cfg.environmentFile;

This should use lib.mkIf to not leave an empty EnvironmentFile
