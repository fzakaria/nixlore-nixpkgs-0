From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ceph: Build with Python 3.12
Date: Mon, 27 Oct 2025 19:59:31 +0000
Message-ID: <455889.rc2466917700@nixpkgs.nixlore.dev>
In-Reply-To: <455889.rc2465484458@nixpkgs.nixlore.dev>
References: <455889@nixpkgs.nixlore.dev> <455889.rc2465484458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455889#discussion_r2466917700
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

> Could we put the `src` of the C++ package into the `passthru` and get it that way for the Python?

Most ways I can think of will just run into infinite recursion.
Is it possible to just add ceph-common and ceph-python-env as attrs of the derivation and change all their references to `finalAttrs.{ceph-common,ceph-python-env}`?
That would also allow overriding either of them using something like this:

```nix
ceph.overrideAttrs ({ ceph-python-env, ... }:
{
  ceph-python-env = ceph-python-env.overrideAttrs
  {
    # I dunno, add some Python packages or something
  };
})
```
