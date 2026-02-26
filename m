From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/taskchampion-sync-server: use DynamicUser after 26.05
Date: Thu, 26 Feb 2026 16:33:30 +0000
Message-ID: <494338.rc2860050134@nixpkgs.nixlore.dev>
In-Reply-To: <494338.patch.95fc26d18a19@nixpkgs.nixlore.dev>
References: <494338@nixpkgs.nixlore.dev> <494338.patch.95fc26d18a19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494338#discussion_r2860050134
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/taskchampion-sync-server.nix b/nixos/modules/services/misc/taskchampion-sync-server.nix
> @@ -59,28 +59,28 @@ in
> [...]
> -        # If we enable DynamicUser, users need to move
> -        # /var/lib/taskchampion-sync-server to
> -        # /var/lib/private/taskchampion-sync-server manually, which is a
> -        # breakage. So we keep the old behavior and we'll do the migration in
> -        # another PR.
> -        DynamicUser = false;
> +        DynamicUser = cfg.dynamicUser;
>          StateDirectory = lib.mkIf (cfg.dataDir == defaultDir) "taskchampion-sync-server";

This shouldn't change?
