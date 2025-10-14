From: "pkpbynum" <pkpbynum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation/qemu: Respect virtualisation.diskSize with useBootLoader
Date: Tue, 14 Oct 2025 14:04:58 +0000
Message-ID: <449945.rc2429332882@nixpkgs.nixlore.dev>
In-Reply-To: <449945.rc2428139220@nixpkgs.nixlore.dev>
References: <449945@nixpkgs.nixlore.dev> <449945.rc2428139220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449945#discussion_r2429332882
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

Thanks! Updated to use MB and also moved `jq` to be inline to only rebuild tests that set `useBootLoader` && `useDefaultFilesystems`.
