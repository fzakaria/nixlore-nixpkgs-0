From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation/qemu: Respect virtualisation.diskSize with useBootLoader
Date: Tue, 14 Oct 2025 14:28:46 +0000
Message-ID: <449945.rc2429414216@nixpkgs.nixlore.dev>
In-Reply-To: <449945.rc2428139220@nixpkgs.nixlore.dev>
References: <449945@nixpkgs.nixlore.dev> <449945.rc2428139220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449945#discussion_r2429414216
X-GitHub-Login: bjornfor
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

Is MB a factor of 1000 or 1024? If the latter, I vote for MIB. See https://en.wikipedia.org/wiki/Byte#Multiple-byte_units.
