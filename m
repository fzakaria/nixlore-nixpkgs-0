From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ntfs: install userspace utils for the new NTFS(NTFSPLUS) driver
Date: Sat, 23 May 2026 12:50:51 +0000
Message-ID: <521502.rc3292793054@nixpkgs.nixlore.dev>
In-Reply-To: <521502.rc3257850883@nixpkgs.nixlore.dev>
References: <521502@nixpkgs.nixlore.dev> <521502.rc3257850883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521502#discussion_r3292793054
X-GitHub-Login: alyssais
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

Right, but as of this PR, the new driver is not available for versions prior to 7.1.  It would make sense to introduce a specific way to refer to the new driver for kernel versions where it wouldn't be default _if_ that functionality was available.
