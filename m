From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ceph: Build with Python 3.12
Date: Mon, 27 Oct 2025 23:27:37 +0000
Message-ID: <455889.rc2467430523@nixpkgs.nixlore.dev>
In-Reply-To: <455889.rc2465484458@nixpkgs.nixlore.dev>
References: <455889@nixpkgs.nixlore.dev> <455889.rc2465484458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455889#discussion_r2467430523
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/ceph/package.nix b/pkgs/by-name/ce/ceph/package.nix
> @@ -205,12 +195,33 @@ let
> [...]
> +  # * The pinned RocksDB version commit, see comment on `rocksdb` in this file.
> +  version = "19.2.3";
> +
> +  src = fetchurl {
> +    url = "https://download.ceph.com/tarballs/ceph-${version}.tar.gz";
> +    hash = "sha256-zlgp28C81SZbaFJ4yvQk4ZgYz4K/aZqtcISTO8LscSU=";
> +  };
> +

Completely forgot, of course *patches* should be inherited too in exactly the same way, otherwise we won't be able to apply patches to the Python parts via *overrideAttrs* for testing either.
