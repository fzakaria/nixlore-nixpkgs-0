From: "andsens" <andsens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation/qemu: Respect virtualisation.diskSize with useBootLoader
Date: Tue, 14 Oct 2025 08:19:04 +0000
Message-ID: <449945.rc2428316149@nixpkgs.nixlore.dev>
In-Reply-To: <449945.rc2428139220@nixpkgs.nixlore.dev>
References: <449945@nixpkgs.nixlore.dev> <449945.rc2428139220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449945#discussion_r2428316149
X-GitHub-Login: andsens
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

> qemu-img: Invalid image size specified. You may use k, M, G, T, P or E suffixes for kilobytes, megabytes, gigabytes, terabytes, petabytes and exabytes.

I suggest doing it all in megabytes instead.
```
BACKING_SIZE_BYTES=$(($(${qemu}/bin/qemu-img info...) / 1024 / 1024))
DISK_SIZE_BYTES=${toString cfg.diskSize}
...
${qemu}/bin/qemu-img create \
...
"$NIX_DISK_IMAGE" \
''${NEW_BYTES}M
```
