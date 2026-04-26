From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: add systemd unit tests
Date: Sun, 26 Apr 2026 16:42:23 +0000
Message-ID: <512912.rc3143802592@nixpkgs.nixlore.dev>
In-Reply-To: <512912.rc3140396467@nixpkgs.nixlore.dev>
References: <512912@nixpkgs.nixlore.dev> <512912.rc3140396467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512912#discussion_r3143802592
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

I looked into this.

So taking a semi-random other package *util-linux*; they actually have [*meson* configuration for the *tmpfiles.d* directory](https://github.com/util-linux/util-linux/blob/95ebfa2f1df9a289b47d6b9e763ffd805339aade/meson.build#L944-L946). The [*nixpkgs* side of things makes use of that configuration](https://github.com/NixOS/nixpkgs/blob/ec50fb47d2ce30c6caf8df75d4b39c0c2d0d66e9/pkgs/by-name/ut/util-linux/package.nix#L134) and other than [moving the result to a different output of the derivation](https://github.com/NixOS/nixpkgs/blob/ec50fb47d2ce30c6caf8df75d4b39c0c2d0d66e9/pkgs/by-name/ut/util-linux/package.nix#L206) it seems to Just Work™.

Ceph does not work like that off the bat largely since they [do preprocessing on the service files](https://github.com/ceph/ceph/blob/7cd1a9aabb8acff6adb1bf68b6c50d4a1dc73c40/systemd/CMakeLists.txt) before putting them in the output, and that bit does not process the *tmpfiles.d* config.
From looking at some other packages this does seem to be rather common though; the part where the *tmpfiles.d* data is installed seems to often be [relegated to the distro configuration (even in the case of Ceph)](https://github.com/ceph/ceph/blob/7cd1a9aabb8acff6adb1bf68b6c50d4a1dc73c40/debian/rules#L102), though I'm not sure how I feel about that.
So for the time being I won't create an upstream bug report, I will however open a PR on our end to put the files where they're supposed to be, which should allow us to shorten this test by 5 lines ^^
