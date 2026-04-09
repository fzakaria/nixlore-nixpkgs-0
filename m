From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Thu, 09 Apr 2026 12:48:28 +0000
Message-ID: <494583.rc3057905517@nixpkgs.nixlore.dev>
In-Reply-To: <494583.patch.36f54b568e33@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev> <494583.patch.36f54b568e33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#discussion_r3057905517
X-GitHub-Login: nh2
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

It seems that ZFS was a FileStore specific dependency and the ZFS specific code and CMake options were removed with Ceph 20:

https://github.com/ceph/ceph/commit/52be40e256b1f52e2b7a87f1196f0892c49d367d

But OK for me to do that removal in a separate PR to get Ceph 20 merged for NixOS 26.05.
