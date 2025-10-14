From: "pkpbynum" <pkpbynum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation/qemu: Respect virtualisation.diskSize with useBootLoader
Date: Tue, 14 Oct 2025 14:39:02 +0000
Message-ID: <449945.rc2429448658@nixpkgs.nixlore.dev>
In-Reply-To: <449945.rc2428139220@nixpkgs.nixlore.dev>
References: <449945@nixpkgs.nixlore.dev> <449945.rc2428139220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449945#discussion_r2429448658
X-GitHub-Login: pkpbynum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -136,14 +141,20 @@ let
> [...]
> -              # FIXME: raise this issue to upstream.
>                ${qemu}/bin/qemu-img create \
>                  -f qcow2 \
>                  -b ${systemImage}/nixos.qcow2 \
>                  -F qcow2 \
> -                "$NIX_DISK_IMAGE"
> +                "$NIX_DISK_IMAGE" \
> +                 $NEW_BYTESb

From testing, `qemu-img` uses the binary units (MiB). It looks like [diskSize](https://search.nixos.org/options?channel=25.05&show=virtualisation.diskSize&query=diskSize) specifies MB, but that seems incorrect/unintuitive in the qemu case, especially with the default value being 1024. Should I rename to MIB as a part of this PR, or should this inconsistency be addressed separately?

> $ qemu-img create -f qcow2 test.qcow2 1M
> Formatting 'test.qcow2', fmt=qcow2 cluster_size=65536 extended_l2=off compression_type=zlib size=1048576 lazy_refcounts=off refcount_bits=16
>  $ qemu-img info test.qcow2 
> image: test.qcow2
> file format: qcow2
> virtual size: 1 MiB (1048576 bytes)
> ...
