From: "howtonotwin" <howtonotwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntfs3g: use external FUSE, set meta.mainProgram
Date: Thu, 14 Aug 2025 11:13:25 +0000
Message-ID: <433527.rc2276326532@nixpkgs.nixlore.dev>
In-Reply-To: <433527.rc2275655289@nixpkgs.nixlore.dev>
References: <433527@nixpkgs.nixlore.dev> <433527.rc2275655289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433527#discussion_r2276326532
X-GitHub-Login: howtonotwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nt/ntfs3g/package.nix b/pkgs/by-name/nt/ntfs3g/package.nix
> @@ -68,6 +72,7 @@ stdenv.mkDerivation rec {
>      "--enable-extras"
>      "--with-mount-helper=${mount}/bin/mount"
>      "--with-umount-helper=${mount}/bin/umount"
> +    "--with-fuse=external"

`--with-fuse` only accepts the values `internal` and `external`. `external` is the default on all platforms except Linux (and Solaris) already.

When `--with-fuse=external`, ntfs-3g uses pkg-config to look for libfuse. That should find the one in the store as long as `fuse` is in `buildInputs`, right?
