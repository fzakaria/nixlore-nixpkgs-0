From: "josh" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: add systemd unit tests
Date: Fri, 24 Apr 2026 23:28:31 +0000
Message-ID: <512912.rc3140772530@nixpkgs.nixlore.dev>
In-Reply-To: <512912.rc3140369435@nixpkgs.nixlore.dev>
References: <512912@nixpkgs.nixlore.dev> <512912.rc3140369435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512912#discussion_r3140772530
X-GitHub-Login: josh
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

Yeah I _think_ you can do that via dropin. The `ConditionPathExists` was mostly to work around these starting on the test vm initial boot.
