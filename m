From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] virtualisation/qemu-vm: add support for nix storePaths to virtualisation.diskImage
Date: Mon, 22 Sep 2025 11:02:12 +0000
Message-ID: <441851.rc2367694117@nixpkgs.nixlore.dev>
In-Reply-To: <441851.patch.d9e41ba7494e@nixpkgs.nixlore.dev>
References: <441851@nixpkgs.nixlore.dev> <441851.patch.d9e41ba7494e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441851#discussion_r2367694117
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -136,6 +136,18 @@ let
>  
>      NIX_DISK_IMAGE=$(readlink -f "''${NIX_DISK_IMAGE:-${toString config.virtualisation.diskImage}}") || test -z "$NIX_DISK_IMAGE"
>  
> +    # If the disk image is in the Nix store (read-only), create a writable qcow2 copy in $TMPDIR
> +    if [[ "$NIX_DISK_IMAGE" == ${builtins.storeDir}/* ]]; then

I think we should make `systemImage` an option instead? There is some code duplication now with how `systemImage` is handled below
