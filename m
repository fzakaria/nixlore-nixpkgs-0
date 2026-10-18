From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/lk-jwt-service:_update_configuration_opti?= =?utf-8?q?ons_to_align_with_upst=E2=80=A6?=
Date: Sun, 18 Oct 2026 01:12:50 +0000
Message-ID: <548367.rc4305232372@nixpkgs.nixlore.dev>
In-Reply-To: <548367.patch.6bc4cc7845f3@nixpkgs.nixlore.dev>
References: <548367@nixpkgs.nixlore.dev> <548367.patch.6bc4cc7845f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548367#discussion_r4305232372
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/lk-jwt-service.nix b/nixos/modules/services/matrix/lk-jwt-service.nix
> @@ -4,41 +4,158 @@
> [...]
> +
> +              This replaces the upstream `LIVEKIT_JWT_PORT` variable, which has been deprecated.
> +            '';
> +          };
> +          LIVEKIT_FULL_ACCESS_HOMESERVERS = lib.mkOption {
> +            type = lib.types.either (lib.types.enum [ "*" ]) (lib.types.listOf lib.types.str);
> +
> +            default = "*";

This default should absolutely not be `*`, upstream dropped that default and marked it as a security issue.
