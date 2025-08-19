From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/btrfs: use sha256 instead of sha256_generic
Date: Tue, 19 Aug 2025 04:20:53 +0000
Message-ID: <434430.rc2284020326@nixpkgs.nixlore.dev>
In-Reply-To: <434430.rc2283422047@nixpkgs.nixlore.dev>
References: <434430@nixpkgs.nixlore.dev> <434430.rc2283422047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434430#discussion_r2284020326
X-GitHub-Login: dramforever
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

Although I guess @Guanran928 maybe this explanation (or some shortened version) should go in the commit message, like just explicitly stating that `sha256` is always available, whereas `sha256_generic` is not available from 6.17 onwards
