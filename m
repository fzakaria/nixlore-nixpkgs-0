From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zfs: less footguns
Date: Sun, 03 May 2026 20:26:32 +0000
Message-ID: <495581.rc3178715236@nixpkgs.nixlore.dev>
In-Reply-To: <495581.patch.17fd12ce9c20@nixpkgs.nixlore.dev>
References: <495581@nixpkgs.nixlore.dev> <495581.patch.17fd12ce9c20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495581#discussion_r3178715236
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -313,12 +317,12 @@ in
> [...]
>          default = false;
>          description = ''
> -          Allow hibernation support, this may be a unsafe option depending on your
> -          setup. Make sure to NOT use Swap on ZFS.
> +          Allow hibernation (suspend to disk) support. This is generally considered **UNSAFE**,
> +          is not well supported by openzfs, and could lead to corruption and data loss.
>          '';
>        };

Well, unfortunately that is quite unsafe. Would like to see support for this upstream though.
