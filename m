From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ntfs: install userspace utils for the new NTFS (NTFSPLUS) driver
Date: Fri, 03 Jul 2026 07:25:45 +0000
Message-ID: <538047.rc3518174744@nixpkgs.nixlore.dev>
In-Reply-To: <538047.patch.a1161a601c5e@nixpkgs.nixlore.dev>
References: <538047@nixpkgs.nixlore.dev> <538047.patch.a1161a601c5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538047#discussion_r3518174744
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/ntfs.nix b/nixos/modules/tasks/filesystems/ntfs.nix
> @@ -4,15 +4,26 @@
> [...]
> -      {
> +  config = lib.mkMerge [
> +    lib.mkIf
> +    (ntfsEnabled && ntfsPlusSupported && !ntfs3gEnabled)
> +    {
> +      system.fsPackages = [ pkgs.ntfsprogs-plus ];
> +
> +      boot.initrd.availableKernelModules = lib.optionals initrdSupport [ "ntfs" ];

For initrd support, filesystem modules are typically added via `boot.initrd.kernelModules` (loaded in stage-1) rather than `boot.initrd.availableKernelModules` (only makes them available for autoload). This matches patterns in modules like `tasks/filesystems/vfat.nix` and `jfs.nix`.
