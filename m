From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/btrfs: add autoBalance option
Date: Mon, 14 Sep 2026 04:25:57 +0000
Message-ID: <540675.rc4002202766@nixpkgs.nixlore.dev>
In-Reply-To: <540675.patch.f7a0dd40cb56@nixpkgs.nixlore.dev>
References: <540675@nixpkgs.nixlore.dev> <540675.patch.f7a0dd40cb56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540675#discussion_r4002202766
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/btrfs.nix b/nixos/modules/tasks/filesystems/btrfs.nix
> @@ -113,6 +162,102 @@ in
> [...]
> +                mountPoint = fs.mountPoint;
> +                device = fs.device;
> +              }) (filterAttrs (name: fs: fs.fsType == "btrfs") config.fileSystems)
> +            )
> +          )
> +        );
> +
> +      # TODO: Did not manage to do it via the usual btrfs-balance@.timer/.service

This problem (although I never managed to reproduce it in the first place?) was solved on [master](https://github.com/NixOS/nixpkgs/blob/f9df55dbbacef10363b731663f2061df5c01a969/nixos/modules/tasks/filesystems/btrfs.nix#L153), using templates would be preferable.

As part of this change `unitConfig.RequiresMountsFor = "%f";` was added to automatically mount the file system, which would also make sense here.
