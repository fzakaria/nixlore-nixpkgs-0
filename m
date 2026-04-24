From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: add systemd unit tests
Date: Fri, 24 Apr 2026 21:12:21 +0000
Message-ID: <512912.rc3140313438@nixpkgs.nixlore.dev>
In-Reply-To: <512912.patch.1ada5dc3d7b6@nixpkgs.nixlore.dev>
References: <512912@nixpkgs.nixlore.dev> <512912.patch.1ada5dc3d7b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512912#discussion_r3140313438
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ceph-single-node-systemd.nix b/nixos/tests/ceph-single-node-systemd.nix
> @@ -0,0 +1,306 @@
> [...]
> +    ceph.shutdown()
> +    ceph.start()
> +    ceph.wait_for_unit("default.target")
> +    ceph.wait_for_unit("ceph-mon@0")
> +    ceph.wait_for_unit("ceph-osd@0")
> +    ceph.wait_for_unit("ceph-osd@1")
> +    ceph.wait_for_unit("ceph-osd@2")
> +    ceph.wait_for_unit("ceph-mgr@ceph")

nit: adding `.service` for service units would be nicely explicit (that is if it doesn't break in this context of course)
