From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Fri, 10 Apr 2026 17:58:32 +0000
Message-ID: <494583.rc3065936147@nixpkgs.nixlore.dev>
In-Reply-To: <494583.rc3057905517@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev> <494583.rc3057905517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#discussion_r3065936147
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/ceph/ceph.nix b/pkgs/by-name/ce/ceph/ceph.nix
> @@ -0,0 +1,406 @@
> [...]
> +  udev,
> +  keyutils,
> +  rdma-core,
> +  rabbitmq-c,
> +  libaio,
> +  libxfs,
> +  liburing,
> +  zfs,

I double checked this, and the only cases where ZFS is used are in the *ceph-volume* code which is independent from all of this and would most likely fall back to *PATH*, so even for existing setups removing this shouldn't break anything.
Note that `HAVE_LIBZFS` exists but is unused even on Ceph *main*.
