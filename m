From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/actual: Fix access denied errors by exposing user, group and dataDir options
Date: Fri, 02 Jan 2026 15:28:35 +0000
Message-ID: <470256.rc2657907991@nixpkgs.nixlore.dev>
In-Reply-To: <470256.rc2637113527@nixpkgs.nixlore.dev>
References: <470256@nixpkgs.nixlore.dev> <470256.rc2637113527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470256#discussion_r2657907991
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/actual.nix b/nixos/modules/services/web-apps/actual.nix
> @@ -80,12 +121,9 @@ in
>  
>        serviceConfig = {
>          ExecStart = getExe cfg.package;
> -        DynamicUser = true;
> -        User = "actual";
> -        Group = "actual";
> -        StateDirectory = "actual";
> +        StateDirectory = cfg.settings.dataDir;

Hmm, changing this from cfg.settings.dataDir  to "actual" seems to break my actual even tho I don't think it should change anything actual is actually using? Ugh I hate these systemd exec stuff sometimes. 

Entirely removing this also makes it work, tho that's not an option since the default is /var/lib/actual which does need StateDirectory to be created...
