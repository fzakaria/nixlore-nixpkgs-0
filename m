From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tmp: allow customizing tmpfs options
Date: Thu, 21 May 2026 20:36:54 +0000
Message-ID: <495404.rc3284180463@nixpkgs.nixlore.dev>
In-Reply-To: <495404.rc3282676936@nixpkgs.nixlore.dev>
References: <495404@nixpkgs.nixlore.dev> <495404.rc3282676936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495404#discussion_r3284180463
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -1432,14 +1432,8 @@ in
> [...]
> -              "mode=1777"
> -              "strictatime"
> -              "nosuid"
> -              "nodev"
> -              "size=${toString config.boot.tmp.tmpfsSize}"
> -            ];
> +            # Sync with systemd's tmp.mount
> +            options = config.boot.tmp.tmpfsFinalOptions;

Yes, this makes the behavior identical both in the VM and outside. Since it's built from the same configuration it's probably also a bug fix too, since you would expect the huge memory pages option to take effect there as well.
