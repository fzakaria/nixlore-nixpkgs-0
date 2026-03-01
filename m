From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zfs: less footguns
Date: Sun, 01 Mar 2026 23:59:46 +0000
Message-ID: <495581.rc2870023832@nixpkgs.nixlore.dev>
In-Reply-To: <495581.rc2869675453@nixpkgs.nixlore.dev>
References: <495581@nixpkgs.nixlore.dev> <495581.rc2869675453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495581#discussion_r2870023832
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -358,19 +369,17 @@ in
>  
>        forceImportRoot = lib.mkOption {
>          type = lib.types.bool;
> -        default = true;
> +        default = false;

I changed it and added a warning for users relying on the default being `true`. That should basically accomplish the same goal of getting users off of this bad default, albeit with more manual work for users.

Edit: tweaked the warning and removed the 26.05 release note.
