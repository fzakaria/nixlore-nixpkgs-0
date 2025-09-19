From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskell.*: Bootstrap & fix on powerpc64
Date: Fri, 19 Sep 2025 19:57:18 +0000
Message-ID: <439258.c3313638584@nixpkgs.nixlore.dev>
In-Reply-To: <439258@nixpkgs.nixlore.dev>
References: <439258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439258#issuecomment-3313638584
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm concerned about specifically ppc bitrotting, so that doesn't really help.

I sadly don't have the income to afford buying / donating any fancy high-core POWER builder to the NixOS foundation myself ^^*"*. Any modern system that could be used for powerpc64le should also be bootable in powerpc64 mode, but we don't have any of those either - and the little-endian mode would prolly get prioritised when such resources become available, just because that's slightly more relevant.

If you want to put up with emulation, you could use `boot.binfmt.emulatedSystems = [ "powerpc64-linux" ]`. You'll need to disable some test suits in `stdenv` stuff that qemu userspace emulation doesn't handle, and maybe set `localSystem` to the `ppc64-elfv1` example until I get around to fixing our ABI defaults.

System emulation is possible too: `qemu-system-ppc64 -machine pseries,x-vof=off` is a bi-endian 64-bit POWER setup that works well enough to boot & install big-endian Debian. Cross-compiling a NixOS installer ISO is prolly not possible yet, but I'm working on adding the necessary bits (should mostly be IEEE-1275 partitioning & boot loader stuff).

I'm ofc also pingable (here or on Matrix) for testing stuff on my own hardware, building on it will just take awhile. My long-term plan is to run NixOS on my machine, and any usage of `writeShellApplication` pulls in the whole GHC bootstrapping chain to build & run `shellcheck` on the passed script, so I'll *hopefully* be testing this stuff every once in awhile.
