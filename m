From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/lk-jwt-service:_update_configuration_opti?= =?utf-8?q?ons_to_align_with_upst=E2=80=A6?=
Date: Sun, 02 Aug 2026 15:23:03 +0000
Message-ID: <548367.rc3699503103@nixpkgs.nixlore.dev>
In-Reply-To: <548367.patch.6bc4cc7845f3@nixpkgs.nixlore.dev>
References: <548367@nixpkgs.nixlore.dev> <548367.patch.6bc4cc7845f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548367#discussion_r3699503103
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/lk-jwt-service.nix b/nixos/modules/services/matrix/lk-jwt-service.nix
> @@ -48,14 +114,11 @@ in
> [...]
> -        LIVEKIT_KEY_FILE = "/run/credentials/lk-jwt-service.service/livekit-secrets";
> -      };
> +
> +      environment = cfg.environment;
>  
>        serviceConfig = {
> -        LoadCredential = [ "livekit-secrets:${cfg.keyFile}" ];
> +        EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;

Does this actually do anything more than `EnvironmentFile = cfg.environmentFile`? Because I believe `lib.optional` returns `null` if the condition is false, therefore this doesn't do anything.
