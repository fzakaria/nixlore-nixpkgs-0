From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/userborn: import legacy /var/lib/nixos state on first run
Date: Sun, 26 Jul 2026 21:51:39 +0000
Message-ID: <510342.rc3653514960@nixpkgs.nixlore.dev>
In-Reply-To: <510342.patch.3d3e3dbfc497@nixpkgs.nixlore.dev>
References: <510342@nixpkgs.nixlore.dev> <510342.patch.3d3e3dbfc497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510342#discussion_r3653514960
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/userborn.nix b/nixos/modules/services/system/userborn.nix
> @@ -135,6 +149,34 @@ in
>              ) userCfg.users
>            );
>  
> +      # One-shot import of update-users-groups.pl state. Runs before
> +      # userborn so removed users' ids are reserved before allocation.
> +      # Remove once the perl path has been gone for two releases.
> +      services.userborn-import-legacy = lib.mkIf (!cfg.static && cfg.importLegacyState) {

Thus should only rely on the option

```suggestion
      services.userborn-import-legacy = lib.mkIf (cfg.importLegacyState) {
```
