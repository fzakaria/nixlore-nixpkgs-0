From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/userborn: import legacy /var/lib/nixos state on first run
Date: Sat, 18 Jul 2026 11:21:47 +0000
Message-ID: <510342.rc3608247116@nixpkgs.nixlore.dev>
In-Reply-To: <510342.rc3096133872@nixpkgs.nixlore.dev>
References: <510342@nixpkgs.nixlore.dev> <510342.rc3096133872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510342#discussion_r3608247116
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

Even if this is conditional and doesn't always run I don't want to have to include this in my closure. It can be enabled by default if you enable Userborn but it should be disableable. This is key for the appliance use case.
