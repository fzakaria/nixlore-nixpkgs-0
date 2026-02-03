From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] virtualisation/qemu-vm: add support for nix storePaths to virtualisation.diskImage
Date: Tue, 03 Feb 2026 13:37:09 +0000
Message-ID: <441851.rc2759132233@nixpkgs.nixlore.dev>
In-Reply-To: <441851.rc2337666428@nixpkgs.nixlore.dev>
References: <441851@nixpkgs.nixlore.dev> <441851.rc2337666428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441851#discussion_r2759132233
X-GitHub-Login: WilliButz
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

I'd be very much in favor of making this command line at least a bit more configurable. Specifically I'm thinking about use cases from the systemd-repart nixos tests which leave some room in the image to allow for partitions to be created on first boot by repart, rather than during the image build.
