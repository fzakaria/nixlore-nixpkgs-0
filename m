From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/stage-1: failed to boot system with zfs root
Date: Thu, 27 Nov 2025 23:52:16 +0000
Message-ID: <457782.c3587522196@nixpkgs.nixlore.dev>
In-Reply-To: <457782@nixpkgs.nixlore.dev>
References: <457782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457782#issuecomment-3587522196
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the issue is caused by https://github.com/NixOS/nixpkgs/pull/414391, cc @chetgurevitch

EDIT: I think this is indeed caused by that PR. Previously, when `mount.zfs` is not present, mounting just goes through the kernel (so it works fine). Now it goes through `mount.zfs` which does some check and will complain that you're mounting something that is not a legacy mount.

`-o zfsutil` is a ZFS-private flag that tells `mount.zfs` the invocation is done by `zfs` command itself, so it shouldn't do these sanity checks, so it revert back to the previous direct-kernel-mounting behaviour.

I think it's an accident that previously non-legacy mountpoints can be mounted directly without `options = ["zfsutil"]`, however as this is a major behaviour change that can lead people to not be able to boot their systems, I think this should at least be mentioned in the release notes, so cc release editors @getchoo and @pyrox0.
