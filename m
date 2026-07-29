From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vaultwarden: respect DATA_FOLDER override in backup service
Date: Wed, 29 Jul 2026 19:20:45 +0000
Message-ID: <518425.rc3677407735@nixpkgs.nixlore.dev>
In-Reply-To: <518425.patch.f5c3d4f9ddc4@nixpkgs.nixlore.dev>
References: <518425@nixpkgs.nixlore.dev> <518425.patch.f5c3d4f9ddc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518425#discussion_r3677407735
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vaultwarden/default.nix b/nixos/modules/services/security/vaultwarden/default.nix
> @@ -323,7 +323,7 @@ in
>        services.backup-vaultwarden = lib.mkIf (cfg.backupDir != null) {
>          description = "Backup vaultwarden";
>          environment = {
> -          DATA_FOLDER = dataDir;
> +          DATA_FOLDER = configEnv.DATA_FOLDER;

```suggestion
          inherit (configEnv) DATA_FOLDER;
```
