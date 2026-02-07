From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/taskchampion-sync-server: create user, group, dataDir only when users use default value
Date: Sat, 07 Feb 2026 20:33:27 +0000
Message-ID: <486488.rc2778039496@nixpkgs.nixlore.dev>
In-Reply-To: <486488.patch.908ceb2faa49@nixpkgs.nixlore.dev>
References: <486488@nixpkgs.nixlore.dev> <486488.patch.908ceb2faa49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486488#discussion_r2778039496
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/taskchampion-sync-server.nix b/nixos/modules/services/misc/taskchampion-sync-server.nix
> @@ -59,30 +62,22 @@ in
> [...]
>  
>      systemd.services.taskchampion-sync-server = {
>        wantedBy = [ "multi-user.target" ];
>        after = [ "network.target" ];
>        serviceConfig = {
>          User = cfg.user;
>          Group = cfg.group;
> +        # If we enable DynamicUser, users need to move /var/lib/taskchampion-sync-server to /var/lib/private/taskchampion-sync-server manually, which is a breakage. So we keep the old behavior and we'll do the migration in another PR.

Nit:


```suggestion
        # If we enable DynamicUser, users need to move
        # /var/lib/taskchampion-sync-server to
        # /var/lib/private/taskchampion-sync-server manually, which is a
        # breakage. So we keep the old behavior and we'll do the migration in
        # another PR.
```
