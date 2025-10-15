From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcachefs: Disable in-tree module.
Date: Wed, 15 Oct 2025 16:54:50 +0000
Message-ID: <451474.rc2433336725@nixpkgs.nixlore.dev>
In-Reply-To: <451474.patch.79b9c416a612@nixpkgs.nixlore.dev>
References: <451474@nixpkgs.nixlore.dev> <451474.patch.79b9c416a612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451474#discussion_r2433336725
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -709,8 +709,8 @@ let
>  
>        BTRFS_FS_POSIX_ACL = yes;
>  
> -      BCACHEFS_QUOTA = whenBetween "6.7" "6.18" (option yes);
> -      BCACHEFS_POSIX_ACL = whenBetween "6.7" "6.18" (option yes);
> +      # Provided by external module
> +      BCACHEFS_FS = whenBetween "6.7" "6.18" no;

After a discussion on Matrix, this change is decided to not recommended to be backported as it could break configurations where kernels like current LTS (6.12) are unsupported by the OOT kernel module.
