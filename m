From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] greenlight: init at 3.8.2.4; nixos/greenlight: init
Date: Tue, 01 Sep 2026 13:39:54 +0000
Message-ID: <550046.rc3904681507@nixpkgs.nixlore.dev>
In-Reply-To: <550046.patch.24673210d004@nixpkgs.nixlore.dev>
References: <550046@nixpkgs.nixlore.dev> <550046.patch.24673210d004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550046#discussion_r3904681507
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/greenlight.nix b/nixos/modules/services/web-apps/greenlight.nix
> @@ -0,0 +1,574 @@
> [...]
> +      }
> +      redisEnv
> +    ];
> +
> +    systemd.services.greenlight-init-credentials = lib.mkIf needsGenCredentialsUnit {
> +      script = ''
> +        umask 077
> +      ''

This can be replaced with `serviceConfig.UMask = "0077";`, and then this entire service can be made conditional on whether `cfg.secretKeyBaseFile == null;`, or add it as a dependency only when this is the case.
