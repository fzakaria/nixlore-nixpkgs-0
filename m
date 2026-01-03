From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/actual: Fix access denied errors by exposing user, group and dataDir options
Date: Sat, 03 Jan 2026 18:50:22 +0000
Message-ID: <470256.rc2659082433@nixpkgs.nixlore.dev>
In-Reply-To: <470256.rc2637113527@nixpkgs.nixlore.dev>
References: <470256@nixpkgs.nixlore.dev> <470256.rc2637113527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470256#discussion_r2659082433
X-GitHub-Login: oddlama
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

I've seen something about sqlite3 some days ago, but I guess this will be fixed soon.
