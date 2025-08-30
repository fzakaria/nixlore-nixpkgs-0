From: "dsg22" <dsg22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: Use full path to mount(8) when remounting FUSE fs
Date: Sat, 30 Aug 2025 20:39:14 +0000
Message-ID: <438670.rc2312099534@nixpkgs.nixlore.dev>
In-Reply-To: <438670.rc2312084357@nixpkgs.nixlore.dev>
References: <438670@nixpkgs.nixlore.dev> <438670.rc2312084357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438670#discussion_r2312099534
X-GitHub-Login: dsg22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
> @@ -498,6 +498,11 @@ rec {
>          --replace "/sbin/modprobe" "${kmod}/bin/modprobe" \
>          --replace "/bin/grep" "${gnugrep}/bin/grep"
>  
> +      # Patch remount to use full path to mount(8), otherwise ceph-fuse fails when run
> +      # from a systemd unit for example.
> +      substituteInPlace src/client/fuse_ll.cc \
> +        --replace "mount -i -o remount" "${util-linux}/bin/mount -i -o remount"

Fixed in my tree, I'll force-push an updated PR once I've built and tested it (Ceph build takes ages...).
