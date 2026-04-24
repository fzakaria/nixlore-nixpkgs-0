From: "josh" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: add systemd unit tests
Date: Fri, 24 Apr 2026 23:24:52 +0000
Message-ID: <512912.rc3140761620@nixpkgs.nixlore.dev>
In-Reply-To: <512912.rc3140295546@nixpkgs.nixlore.dev>
References: <512912@nixpkgs.nixlore.dev> <512912.rc3140295546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512912#discussion_r3140761620
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ceph-single-node-systemd.nix b/nixos/tests/ceph-single-node-systemd.nix
> @@ -0,0 +1,306 @@
> [...]
> +          volume-unit = id: "ceph-volume@lvm-${id}-${osd-fsid-map.${id}}";
> +          osd-volume = i: id: {
> +            name = volume-unit id;
> +            value = {
> +              overrideStrategy = "asDropin";
> +              serviceConfig.ExecStart = [
> +                "" # Override ExecStart to disable systemd generation over read only /etc
> +                "${pkgs.ceph.out}/bin/ceph-volume lvm activate --bluestore ${id} ${osd-fsid-map.${id}} --no-systemd"

Yep thats my understanding as well.

I do wish there was upstream ceph support for a `--systemd-runtime` like flag that worked like `systemctl enable --runtime` writing the activation stubs to `/run` instead of our read only `/etc`.
