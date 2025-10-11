From: "usovalx" <usovalx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Add /run/wrappers/bin to the script PATH. Some commands (e.g. smart) rely on being able to run sudo
Date: Sat, 11 Oct 2025 22:42:45 +0000
Message-ID: <450151.rc2423194813@nixpkgs.nixlore.dev>
In-Reply-To: <450151.patch.5dc0eaf3a14f@nixpkgs.nixlore.dev>
References: <450151@nixpkgs.nixlore.dev> <450151.patch.5dc0eaf3a14f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450151#discussion_r2423194813
X-GitHub-Login: usovalx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix
> @@ -152,6 +152,11 @@ let
>                 ]
>               }"
>  
> +          # substitute path that ZFS will pass on when calling external helper scripts (/etc/zfs/zpool.d/*, zfs_prepare_disk)
> +          substituteInPlace ./lib/libzfs/libzfs_util.c \
> +            --replace-fail \"PATH=/bin:/sbin:/usr/bin:/usr/sbin\" \

Extra quoting `\"` around replace PATH is intentional - making sure  it matches whole PATH string in C.
