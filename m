From: "josh" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ceph: dashboard integration tests
Date: Wed, 18 Mar 2026 23:55:45 +0000
Message-ID: <500909.rc2956923692@nixpkgs.nixlore.dev>
In-Reply-To: <500909.rc2956695912@nixpkgs.nixlore.dev>
References: <500909@nixpkgs.nixlore.dev> <500909.rc2956695912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500909#discussion_r2956923692
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ceph.nix b/nixos/modules/services/network-filesystems/ceph.nix
> @@ -61,6 +61,7 @@ let
>            5;
>        startLimitIntervalSec = 60 * 30; # 30 mins
>  
> +      path = [ ceph.out ];

Yeah, I agree, I do *think* the wrapper pattern for just `ceph-mgr` bin is probably a better solution. It seems like we may need a wrapper for python3 discovery as you mentioned. Another option is direct source patching in the absolute path. I was hoping these might be resolved in #494583 and only the test changes from this PR would be needed.
