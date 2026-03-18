From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ceph: dashboard integration tests
Date: Wed, 18 Mar 2026 22:57:49 +0000
Message-ID: <500909.rc2956695912@nixpkgs.nixlore.dev>
In-Reply-To: <500909.patch.5d2db0b956d3@nixpkgs.nixlore.dev>
References: <500909@nixpkgs.nixlore.dev> <500909.patch.5d2db0b956d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500909#discussion_r2956695912
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ceph.nix b/nixos/modules/services/network-filesystems/ceph.nix
> @@ -61,6 +61,7 @@ let
>            5;
>        startLimitIntervalSec = 60 * 30; # 30 mins
>  
> +      path = [ ceph.out ];

Wouldn't it be more correct to wrap the radosgw binary to append the ceph bin path to the PATH variable when running it?
