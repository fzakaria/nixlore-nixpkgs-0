From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/lk-jwt-service:_update_configuration_opti?= =?utf-8?q?ons_to_align_with_upst=E2=80=A6?=
Date: Sun, 02 Aug 2026 15:21:51 +0000
Message-ID: <548367.rc3699499830@nixpkgs.nixlore.dev>
In-Reply-To: <548367.patch.6bc4cc7845f3@nixpkgs.nixlore.dev>
References: <548367@nixpkgs.nixlore.dev> <548367.patch.6bc4cc7845f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548367#discussion_r3699499830
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/lk-jwt-service.nix b/nixos/modules/services/matrix/lk-jwt-service.nix
> @@ -48,14 +114,11 @@ in
> [...]
>        after = [ "network-online.target" ];
> -      environment = {
> -        LIVEKIT_URL = cfg.livekitUrl;
> -        LIVEKIT_JWT_BIND = ":${toString cfg.port}";
> -        LIVEKIT_KEY_FILE = "/run/credentials/lk-jwt-service.service/livekit-secrets";
> -      };
> +
> +      environment = cfg.environment;

Could this be `inherit (cfg) environment`?
