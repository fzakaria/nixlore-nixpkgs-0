From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: add systemd unit tests
Date: Fri, 24 Apr 2026 21:07:23 +0000
Message-ID: <512912.rc3140295546@nixpkgs.nixlore.dev>
In-Reply-To: <512912.patch.1ada5dc3d7b6@nixpkgs.nixlore.dev>
References: <512912@nixpkgs.nixlore.dev> <512912.patch.1ada5dc3d7b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512912#discussion_r3140295546
X-GitHub-Login: benaryorg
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

Just for my own understanding I chased this down.
So the default unit will call *ceph-volume-systemd* which will call *ceph-volume lvm trigger* which will call *ceph-volume lvm activate*.
The `--no-systemd` parameter is the one we'd like to have here because [it disables what amounts to `systemctl enable`](https://github.com/ceph/ceph/blob/bcb2045ed2640e6c750368792f11d63a0ddd6bdf/src/ceph-volume/ceph_volume/objectstore/lvm.py#L438-L446) which on NixOS fails due to the read-only paths (in particular that for `ceph-volume@…`).

Important for us here is that while [*ceph-volume* does require the *fsid* for *activate*](https://github.com/ceph/ceph/blob/bcb2045ed2640e6c750368792f11d63a0ddd6bdf/src/ceph-volume/ceph_volume/objectstore/lvm.py#L493-L499), but we can pull that one directly from the `%i` template info (using a bit of scripting regrettably).

That would allow us, theoretically, to replicate what [*ceph-volume-systemd* does](https://github.com/ceph/ceph/blob/bcb2045ed2640e6c750368792f11d63a0ddd6bdf/src/ceph-volume/ceph_volume/systemd/main.py) but with the `--no-systemd` flag added; this would move all of the templated variables out of the unit configuration, allowing us to ship a single dropin for this change, and then use the units by merely taking care of the systemd unit dependencies, instead of changing the content for each OSD.
See [my other comment on moving complexity out of the dropins](https://github.com/NixOS/nixpkgs/pull/512912/changes#r3140369435) for a rationale on why this is something interesting.

(feel free to resolve this comment, it's more for documentation purposes than a change request)
