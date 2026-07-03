From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ntfs: install userspace utils for the new NTFS (NTFSPLUS) driver
Date: Fri, 03 Jul 2026 07:25:44 +0000
Message-ID: <538047.rc3518174711@nixpkgs.nixlore.dev>
In-Reply-To: <538047.patch.a1161a601c5e@nixpkgs.nixlore.dev>
References: <538047@nixpkgs.nixlore.dev> <538047.patch.a1161a601c5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538047#discussion_r3518174711
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/ntfs.nix b/nixos/modules/tasks/filesystems/ntfs.nix
> @@ -4,15 +4,26 @@
> [...]
> -
> -with lib;
> -
> +let
> +  ntfsEnabled = config.boot.supportedFilesystems.ntfs or false;
> +  ntfs3gEnabled = config.boot.supportedFilesystems.ntfs-3g or false;
> +  ntfsPlusSupported = config.boot.kernelPackages.kernelAtLeast "7.1";
> +  initrdSupport = config.boot.initrd.supportFilesystems.ntfs or false;

Typo in option path: `boot.initrd.supportFilesystems` does not exist (other filesystem modules use `boot.initrd.supportedFilesystems`). As written, `initrdSupport` will always evaluate to false, so the initrd module additions below will never activate.
