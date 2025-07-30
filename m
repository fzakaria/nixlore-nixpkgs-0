From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Ceph 19.2.3
Date: Wed, 30 Jul 2025 00:58:06 +0000
Message-ID: <429445.rc2241311706@nixpkgs.nixlore.dev>
In-Reply-To: <429445.rc2241067293@nixpkgs.nixlore.dev>
References: <429445@nixpkgs.nixlore.dev> <429445.rc2241067293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429445#discussion_r2241311706
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
> @@ -372,14 +373,6 @@ rec {
> [...]
> -      (fetchpatch2 {
> -        name = "ceph-s3select-arrow-18-compat.patch";
> -        url = "https://github.com/ceph/s3select/commit/f333ec82e6e8a3f7eb9ba1041d1442b2c7cd0f05.patch";
> -        hash = "sha256-21fi5tMIs/JmuhwPYMWtampv/aqAe+EoPAXZLJlOvgo=";
> -        stripLen = 1;
> -        extraPrefix = "src/s3select/";
> -      })
> -

The build detected this patch as already applied and suggested to revert.

I now did the detailed check:

* Ceph 19.2.3 [contains](https://github.com/ceph/ceph/tree/v19.2.3/src) submodule [s3select @ 0a0f6d4](https://github.com/ceph/s3select/tree/0a0f6d439441f5b121ed1052dac54542e4f1d89b)
* The [removed patch's commit](https://github.com/ceph/s3select/commit/f333ec82e6e8a3f7eb9ba1041d1442b2c7cd0f05) is [a parent](https://github.com/ceph/s3select/compare/f333ec82e6e8a3f7eb9ba1041d1442b2c7cd0f05...0a0f6d439441f5b121ed1052dac54542e4f1d89b) of that.
