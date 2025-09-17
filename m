From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-init: init at 0.1.0
Date: Wed, 17 Sep 2025 20:27:56 +0000
Message-ID: <433154.rc2356695367@nixpkgs.nixlore.dev>
In-Reply-To: <433154.patch.3c24952c6dba@nixpkgs.nixlore.dev>
References: <433154@nixpkgs.nixlore.dev> <433154.patch.3c24952c6dba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433154#discussion_r2356695367
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -562,7 +562,12 @@ in
>          "${pkgs.glibc}/lib/libnss_files.so.2"
>  
>          # Resolving sysroot symlinks without code exec
> -        "${pkgs.chroot-realpath}/bin/chroot-realpath"
> +        "${config.system.nixos-init.package}/bin/chroot-realpath"

you know i hate string expansion and would prefer `getExe` / `getExe'` for all of these... But oh well, i won't block on those nits.
