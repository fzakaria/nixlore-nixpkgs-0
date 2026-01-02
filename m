From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/actual: Fix access denied errors by exposing user, group and dataDir options
Date: Fri, 02 Jan 2026 20:25:23 +0000
Message-ID: <470256.rc2658354270@nixpkgs.nixlore.dev>
In-Reply-To: <470256.rc2637113527@nixpkgs.nixlore.dev>
References: <470256@nixpkgs.nixlore.dev> <470256.rc2637113527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470256#discussion_r2658354270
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

Yep, just tested and the problem also happens on a clean machine with unpatched latest unstable. Unrelated to this PR. Seems related to sqlite, maybe an update or something.

Since it’s unrelated I’ll add the StateDir fix back.
