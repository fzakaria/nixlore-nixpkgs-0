From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zfs: less footguns
Date: Sun, 01 Mar 2026 19:06:38 +0000
Message-ID: <495581.rc2869675453@nixpkgs.nixlore.dev>
In-Reply-To: <495581.patch.17fd12ce9c20@nixpkgs.nixlore.dev>
References: <495581@nixpkgs.nixlore.dev> <495581.patch.17fd12ce9c20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495581#discussion_r2869675453
X-GitHub-Login: adamcstephens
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

I'm not comfortable changing this on existing users. You will need to gate this behind a system.stateVersion check and make it only change for 26.11+
