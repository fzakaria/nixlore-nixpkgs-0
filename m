From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] virtualisation/qemu-vm: add support for nix storePaths to virtualisation.diskImage
Date: Wed, 10 Sep 2025 19:08:42 +0000
Message-ID: <441851.rc2337666428@nixpkgs.nixlore.dev>
In-Reply-To: <441851.patch.d9e41ba7494e@nixpkgs.nixlore.dev>
References: <441851@nixpkgs.nixlore.dev> <441851.patch.d9e41ba7494e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441851#discussion_r2337666428
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -136,6 +136,18 @@ let
> [...]
> +    if [[ "$NIX_DISK_IMAGE" == ${builtins.storeDir}/* ]]; then
> +        # Create a directory for storing temporary data of the running VM if not already created
> +        if [ -z "$TMPDIR" ] || [ -z "$USE_TMPDIR" ]; then
> +            TMPDIR=$(mktemp -d nix-vm.XXXXXXXXXX --tmpdir)
> +        fi
> +        TMP_DISK_IMAGE="$TMPDIR/root-disk.qcow2"
> +        echo "Detected Nix store disk image, creating writable qcow2 copy at $TMP_DISK_IMAGE"
> +        ${qemu}/bin/qemu-img create -f qcow2 -b "$NIX_DISK_IMAGE" -F raw "$TMP_DISK_IMAGE"

```suggestion
        ${qemu}/bin/qemu-img create -f qcow2 -b "$NIX_DISK_IMAGE" -F qcow2 "$TMP_DISK_IMAGE"
```
