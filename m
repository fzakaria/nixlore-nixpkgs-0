From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: add systemd unit tests
Date: Fri, 24 Apr 2026 21:31:12 +0000
Message-ID: <512912.rc3140396467@nixpkgs.nixlore.dev>
In-Reply-To: <512912.patch.1ada5dc3d7b6@nixpkgs.nixlore.dev>
References: <512912@nixpkgs.nixlore.dev> <512912.patch.1ada5dc3d7b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512912#discussion_r3140396467
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ceph-single-node-systemd.nix b/nixos/tests/ceph-single-node-systemd.nix
> @@ -0,0 +1,306 @@
> [...]
> +          user = "ceph";
> +          group = "ceph";
> +        };
> +        "/run/ceph".d = {
> +          user = "ceph";
> +          group = "ceph";
> +          mode = "0770";
> +        };

I can see [this configuration existing in upstream files](https://github.com/ceph/ceph/blob/bcb2045ed2640e6c750368792f11d63a0ddd6bdf/systemd/ceph.tmpfiles.d); is that upstream file not read/parsed by NixOS here?
I don't mind this explicit configuration here, just want to make sure it's not configured twice.
