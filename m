From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ntfs: install userspace utils for the new NTFS(NTFSPLUS) driver
Date: Tue, 19 May 2026 03:47:25 +0000
Message-ID: <521502.rc3263521689@nixpkgs.nixlore.dev>
In-Reply-To: <521502.rc3257850883@nixpkgs.nixlore.dev>
References: <521502@nixpkgs.nixlore.dev> <521502.rc3257850883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521502#discussion_r3263521689
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/ntfs.nix b/nixos/modules/tasks/filesystems/ntfs.nix
> @@ -4,15 +4,37 @@
> [...]
> +    )
> +    (lib.mkIf
> +      (
> +        (
> +          config.boot.initrd.supportFilesystems.ntfs or false
> +          && config.boot.kernelPackages.kernelAtLeast "7.1"
> +        )
> +        || config.boot.initrd.supportedFilesystems.ntfsplus or false

"NTFS" is too broad a term. I think it's necessary to use a specific term to refer to this new driver. If this driver is to be used in versions prior to 7.1, this specific name is essential.
