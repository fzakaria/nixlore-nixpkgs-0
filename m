From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/btrfs: use sha256 instead of sha256_generic
Date: Mon, 18 Aug 2025 20:42:55 +0000
Message-ID: <434430.rc2283422047@nixpkgs.nixlore.dev>
In-Reply-To: <434430.patch.c663afdc2cfe@nixpkgs.nixlore.dev>
References: <434430@nixpkgs.nixlore.dev> <434430.patch.c663afdc2cfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434430#discussion_r2283422047
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/btrfs.nix b/nixos/modules/tasks/filesystems/btrfs.nix
> @@ -82,7 +82,7 @@ in
>          # Needed for mounting filesystems with new checksums
>          "xxhash_generic"
>          "blake2b_generic"
> -        "sha256_generic" # Should be baked into our kernel, just to be sure
> +        "sha256" # Should be baked into our kernel, just to be sure

Perhaps we want to guard this change with a kernel version check.

if 6.17 or newer, it should apply this else should use "sha256_generic".
