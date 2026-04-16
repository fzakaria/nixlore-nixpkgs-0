From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/userborn: import legacy /var/lib/nixos state on first run
Date: Thu, 16 Apr 2026 20:19:33 +0000
Message-ID: <510342.rc3096133872@nixpkgs.nixlore.dev>
In-Reply-To: <510342.patch.3d3e3dbfc497@nixpkgs.nixlore.dev>
References: <510342@nixpkgs.nixlore.dev> <510342.patch.3d3e3dbfc497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510342#discussion_r3096133872
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/userborn.nix b/nixos/modules/services/system/userborn.nix
> @@ -135,6 +144,35 @@ in
>              ) userCfg.users
>            );
>  
> +      # One-shot migration from update-users-groups.pl state. Runs strictly
> +      # before userborn so that stub entries for previously-removed users are
> +      # already in /etc/passwd when userborn allocates new ids.
> +      # Remove once the perl path has been dropped for two releases.
> +      services.userborn-import-legacy = lib.mkIf (!cfg.static) {

This needs to be disableable. Otherwise you cannot start new systems that never ran the perl script.
