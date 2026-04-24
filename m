From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: add systemd unit tests
Date: Fri, 24 Apr 2026 21:33:24 +0000
Message-ID: <512912.rc3140406377@nixpkgs.nixlore.dev>
In-Reply-To: <512912.patch.1ada5dc3d7b6@nixpkgs.nixlore.dev>
References: <512912@nixpkgs.nixlore.dev> <512912.patch.1ada5dc3d7b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512912#discussion_r3140406377
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ceph-single-node-systemd.nix b/nixos/tests/ceph-single-node-systemd.nix
> @@ -0,0 +1,306 @@
> [...]
> +        };
> +        "/var/lib/ceph/osd".d = {
> +          user = "ceph";
> +          group = "ceph";
> +        };
> +      };
> +
> +      # Enable ceph untis on boot. systemd.packages can't handle this automatically

Upstream [has a file for the service presets](https://github.com/ceph/ceph/blob/bcb2045ed2640e6c750368792f11d63a0ddd6bdf/systemd/50-ceph.preset).

```suggestion
      # Enable ceph untis on boot. systemd.packages can't handle this automatically
      # for a full list see: `systemd/50-ceph.preset` in the Ceph sources
```

Or something along those lines might be useful.
