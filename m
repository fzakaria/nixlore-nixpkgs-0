From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/systemd: support soft-reboot
Date: Fri, 06 Mar 2026 04:10:26 +0000
Message-ID: <496888.rc2893709786@nixpkgs.nixlore.dev>
In-Reply-To: <496888.patch.384d4e051dba@nixpkgs.nixlore.dev>
References: <496888@nixpkgs.nixlore.dev> <496888.patch.384d4e051dba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496888#discussion_r2893709786
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -1408,6 +1408,8 @@ in
>              "version=9p2000.L"
>              "msize=${toString cfg.msize}"
>              "x-systemd.requires=modprobe@9pnet_virtio.service"
> +            # TODO: REMOVE THIS BEFORE MERGING
> +            "nofail"

This is the blocker at present. Systemd unmounts `/nix/.ro-store` and `/nix/.rw-store` during soft-reboot (like shutdown), while `/nix/store` is  not unmounted and still uses underlying "representation" of `/nix/.ro-store`, so kernel considers `/nix/.ro-store` to be busy. After reboot, it tries to mount `/nix/.ro-store` but fails, and systemd enters emergency shell.

Adding `"nofail"` here skips the failure and allows us to continue testing. However, it is unwanted, because after soft-reboot the file-system tree is no longer the structure we declare. Overlayfs needs some workaround, but this can also be systemd's bug.
