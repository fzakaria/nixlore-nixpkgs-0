From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: add systemd unit tests
Date: Fri, 24 Apr 2026 21:25:14 +0000
Message-ID: <512912.rc3140369435@nixpkgs.nixlore.dev>
In-Reply-To: <512912.patch.1ada5dc3d7b6@nixpkgs.nixlore.dev>
References: <512912@nixpkgs.nixlore.dev> <512912.patch.1ada5dc3d7b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512912#discussion_r3140369435
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ceph-single-node-systemd.nix b/nixos/tests/ceph-single-node-systemd.nix
> @@ -0,0 +1,306 @@
> [...]
> +            };
> +          };
> +          osd-instance = id: {
> +            name = "ceph-osd@${id}";
> +            value = {
> +              overrideStrategy = "asDropin";
> +              wantedBy = [ "ceph-osd.target" ];
> +              unitConfig.ConditionPathExists = "/var/lib/ceph/bootstrap-osd/ceph.keyring";

Just an idea I'd like to bounce off someone: is it possible to add that Condition to the template unit in some way (potentially also via a dropin, whatever works)?
If so then we could, in theory, move that to the NixOS Ceph module in the future, and instead of adding several dropins for each service to start, have the dependencies inverted by having the *ceph-osd.target* have a *wants* for all the OSDs (and do similar things for all the other services).
This would transition from declaring each individual service to a high-level declaration of what services we want (in one place, meaning it's basically just one single `builtin.map` to get that single list), which is more compact and mimicks `services.ceph.osd.daemons`.

Just an idea, please raise your concerns if you have any.
