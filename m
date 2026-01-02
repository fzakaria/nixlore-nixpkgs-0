From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/actual: Fix access denied errors by exposing user, group and dataDir options
Date: Fri, 02 Jan 2026 16:26:53 +0000
Message-ID: <470256.rc2658015324@nixpkgs.nixlore.dev>
In-Reply-To: <470256.rc2637113527@nixpkgs.nixlore.dev>
References: <470256@nixpkgs.nixlore.dev> <470256.rc2637113527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470256#discussion_r2658015324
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

Huh, nvm. The update to latest unstable seems to be what broke this? Hmmmm, it's broken even with my original PR commits if I cherry-pick them into latest unstable...
