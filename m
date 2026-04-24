From: "josh" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: add systemd unit tests
Date: Fri, 24 Apr 2026 23:34:27 +0000
Message-ID: <512912.rc3140787146@nixpkgs.nixlore.dev>
In-Reply-To: <512912.rc3140396467@nixpkgs.nixlore.dev>
References: <512912@nixpkgs.nixlore.dev> <512912.rc3140396467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512912#discussion_r3140787146
X-GitHub-Login: josh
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

It doesn't look like the tmpfiles config made it into the `ceph.out`. I think when I was originally writing that patch I wasn't sure if `systemd.packages` would actually link them into the correct place. It would be cool if it did. Then we could remove some of our custom tmpfile rules.
