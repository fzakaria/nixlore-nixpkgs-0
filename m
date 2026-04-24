From: "josh" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: add systemd unit tests
Date: Fri, 24 Apr 2026 23:28:58 +0000
Message-ID: <512912.rc3140773397@nixpkgs.nixlore.dev>
In-Reply-To: <512912.rc3140388352@nixpkgs.nixlore.dev>
References: <512912@nixpkgs.nixlore.dev> <512912.rc3140388352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512912#discussion_r3140773397
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ceph-single-node-systemd.nix b/nixos/tests/ceph-single-node-systemd.nix
> @@ -0,0 +1,306 @@
> [...]
> +              ];
> +
> +              # Sequence osd activation to stay within test VM memory limits
> +              after = lib.optional (i > 0) "${volume-unit (builtins.elemAt osd-ids (i - 1))}.service";
> +              before = [ "ceph-osd@${id}.service" ];
> +              requiredBy = [ "ceph-osd@${id}.service" ];
> +
> +              unitConfig.ConditionPathExists = "/var/lib/ceph/bootstrap-osd/ceph.keyring";

Correct, comment added in efd21cc00a733ac0116ca82d8548d761b7ca03cc
