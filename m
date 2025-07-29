From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Detect ELF ABI version for bpf build on powerpc64
Date: Tue, 29 Jul 2025 12:36:09 +0000
Message-ID: <426919.c3132314656@nixpkgs.nixlore.dev>
In-Reply-To: <426919@nixpkgs.nixlore.dev>
References: <426919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426919#issuecomment-3132314656
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With da9a49a77ba4365da7cd77749175b66c25de715e, then https://github.com/NixOS/nixpkgs/pull/427495 and https://github.com/NixOS/nixpkgs/pull/422007, and this one cherry-picked on top, I was able to successfully compile all the way up to `nix-build -A pkgsCross.ppc64-elfv{1,2}.systemd` (from aarch64-linux), but building `pkgsCross.ppc64-elfv{1,2}.systemd` itself still fails:

 - /nix/store/ydlsm7hkpy09xz36npqkw1np8cjz4a2x-systemd-powerpc64-unknown-linux-gnuabielfv1-257.6.drv: https://dpaste.com/CZF48RW5G
 - /nix/store/a1s1c433ly3zbbwv3cbr2w6jgw1afkwa-systemd-powerpc64-unknown-linux-gnuabielfv2-257.6.drv: https://dpaste.com/FWB6BX3D4

```
       > meson.build:1114:28: ERROR: Command `/nix/store/2z38g8x06c0sliq48ajpq7z1d9pa6q97-powerpc64-unknown-linux-gnuabielfv2-clang-wrapper-19.1.7/bin/powerpc64-unknown-linux-gnuabielfv2-clang --version` failed with status 1.
```
