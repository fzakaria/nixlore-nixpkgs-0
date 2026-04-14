From: "m1-s" <m1-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: add option to force kvm use
Date: Tue, 14 Apr 2026 13:55:49 +0000
Message-ID: <509553.rc3079972885@nixpkgs.nixlore.dev>
In-Reply-To: <509553.rc3074708203@nixpkgs.nixlore.dev>
References: <509553@nixpkgs.nixlore.dev> <509553.rc3074708203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509553#discussion_r3079972885
X-GitHub-Login: m1-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -306,8 +306,42 @@ let
> [...]
> +          # Check for hardware-accelerated virtualisation support (KVM)
> +          if [ ! -e /dev/kvm ]; then
> +            echo "forceAccel is enabled but /dev/kvm does not exist." >&2
> +            echo "Hardware-accelerated virtualisation (KVM) is not available on this system." >&2
> +            exit 1
> +          elif [ ! -r /dev/kvm ] || [ ! -w /dev/kvm ]; then
> +            echo "forceAccel is enabled but /dev/kvm is not accessible (permission denied)." >&2
> +            echo "Check that your user is in the 'kvm' group or that /dev/kvm has the correct permissions." >&2

Changed to "nix build user"
