From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ntfs: install userspace utils for the new NTFS(NTFSPLUS) driver
Date: Mon, 18 May 2026 15:52:38 +0000
Message-ID: <521502.rc3260257700@nixpkgs.nixlore.dev>
In-Reply-To: <521502.rc3257850883@nixpkgs.nixlore.dev>
References: <521502@nixpkgs.nixlore.dev> <521502.rc3257850883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521502#discussion_r3260257700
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

Right, but that's no reason we need to have multiple names for the same thing in Nixpkgs — that'll just make people confused about the difference.
