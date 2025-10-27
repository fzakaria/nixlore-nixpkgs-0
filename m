From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ceph: Build with Python 3.12
Date: Mon, 27 Oct 2025 12:33:35 +0000
Message-ID: <455889.rc2465484458@nixpkgs.nixlore.dev>
In-Reply-To: <455889.patch.e73414dce1b4@nixpkgs.nixlore.dev>
References: <455889@nixpkgs.nixlore.dev> <455889.patch.e73414dce1b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455889#discussion_r2465484458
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

I've run into issues with that pattern before (e.g. the *authentik* package); since *src* is used not just in *ceph* but also *ceph-common* below, overriding *src* using *overrideAttrs* will cause issues since *ceph* will be built with the new *src*, but *ceph-common* won't.
Is there anything we can do to improve this, like making *ceph-common* somehow reference the *finalAttrs.src* of *ceph* (like by making this a function taking a *src* and *version* argument and calling the function using the *finalAttr* values from within *ceph*)?

I realize this isn't being introduced by this PR (the code just moves up a few lines), so this is kind of out-of-scope for this PR, but I'd like to throw it in here so it's at least *somewhere*.
