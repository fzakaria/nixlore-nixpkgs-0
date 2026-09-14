From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/btrfs: add autoBalance option
Date: Mon, 14 Sep 2026 04:18:32 +0000
Message-ID: <540675.rc4002177402@nixpkgs.nixlore.dev>
In-Reply-To: <540675.patch.f7a0dd40cb56@nixpkgs.nixlore.dev>
References: <540675@nixpkgs.nixlore.dev> <540675.patch.f7a0dd40cb56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540675#discussion_r4002177402
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/btrfs.nix b/nixos/modules/tasks/filesystems/btrfs.nix
> @@ -113,6 +162,102 @@ in
> [...]
> +          '';
> +        }
> +      ];
> +
> +      # This will remove duplicated units from either having a filesystem mounted multiple
> +      # time, or additionally mounted subvolumes, as well as having a filesystem span
> +      # multiple devices (provided the same device is used to mount said filesystem).
> +      services.btrfs.autoBalance.fileSystems =

It seems that this is the same logic as used by `services.btrfs.autoScrub.fileSystems`, in which case moving it to the let expression and reusing it would make sense.
