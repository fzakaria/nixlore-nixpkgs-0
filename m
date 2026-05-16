From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.ntfs: init at 0-unstable-2026-05-20, nixos/ntfs: add option to use new NTFS(NTFSPLUS) module
Date: Sat, 16 May 2026 13:12:03 +0000
Message-ID: <519075.rc3252842849@nixpkgs.nixlore.dev>
In-Reply-To: <519075.patch.9579096e1871@nixpkgs.nixlore.dev>
References: <519075@nixpkgs.nixlore.dev> <519075.patch.9579096e1871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519075#discussion_r3252842849
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/ntfs.nix b/nixos/modules/tasks/filesystems/ntfs.nix
> @@ -4,15 +4,48 @@
> [...]
>  {
> -  config =
> -    mkIf (config.boot.supportedFilesystems.ntfs or config.boot.supportedFilesystems.ntfs-3g or false)
> +  config = lib.mkMerge [
> +    (lib.mkIf
> +      (
> +        (config.boot.supportedFilesystems.ntfs or false && config.boot.kernelPackages.kernelOlder "7.1")
> +        || config.boot.supportedFilesystems.ntfs-3g or false

what is the purpose of `or false` ?
