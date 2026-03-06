From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/systemd: support soft-reboot
Date: Fri, 06 Mar 2026 04:30:53 +0000
Message-ID: <496888.rc2893758278@nixpkgs.nixlore.dev>
In-Reply-To: <496888.rc2893709786@nixpkgs.nixlore.dev>
References: <496888@nixpkgs.nixlore.dev> <496888.rc2893709786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496888#discussion_r2893758278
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

In 2016 pottering noted that overlayfs dependency resolution was not automatic though: https://github.com/systemd/systemd/issues/2814#issuecomment-210420766

I tried to declare `x-systemd.requires-mounts-for=` with no luck.
