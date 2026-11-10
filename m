From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_linux:_non=E2=80=90trivial_builder_clean?= =?utf-8?q?=E2=80=90ups?=
Date: Tue, 10 Nov 2026 16:12:14 +0000
Message-ID: <571142.c6772530951@nixpkgs.nixlore.dev>
In-Reply-To: <571142@nixpkgs.nixlore.dev>
References: <571142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571142#issuecomment-6772530951
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisecting FTBFS of `pkgsCross.ppc64-elfv1.linux` (and `linux` on powerpc64-linux natively) brought me here. That platform uses `vmlinux` as its kernel target.

42f4cc3a70dfee64ba246bcb2be5764414432201 fails on:

```sh
cp -rL ../scripts/gdb/ $dev/lib/modules/${modDirVersion}/build/scripts
```

…, ignoring that one because the next commit dropped that line.

Since 739a9b2ec00abde3d3aca56288329c12e5da8c27 (b47137a0622978d0e301cbf2d7d37897a323dbd0 does not fix this):

```
error: cycle detected in build of '/nix/store/ga0j9kg7dvi28kfj52zmrxd2wnnvyz3n-linux-powerpc64-unknown-linux-gnuabielfv1-6.18.55.drv' in the references of output 'dev' from output 'out'.

       Shown below are the files inside the outputs leading to the cycle:
       /nix/store/mmahy9czaj2rpcbbrqbsw4746r61f34c-linux-powerpc64-unknown-linux-gnuabielfv1-6.18.55-dev
       └───lib/modules/6.18.55/build/vmlinux: …32.so.1.LINUX_2.6.15./nix/store/7l8ir6f5l5gpsm6mw6l22xpkqx8k6w9w-linux-powerpc64-unknown-linux-g…
           → /nix/store/7l8ir6f5l5gpsm6mw6l22xpkqx8k6w9w-linux-powerpc64-unknown-linux-gnuabielfv1-6.18.55
           └───vmlinux: …#!#$""""!!"!#"!"...../nix/store/mmahy9czaj2rpcbbrqbsw4746r61f34c-linux-powerpc64-unknown-linux-g…
               → /nix/store/mmahy9czaj2rpcbbrqbsw4746r61f34c-linux-powerpc64-unknown-linux-gnuabielfv1-6.18.55-dev
```

And then at some later point, specifically `pkgsCross.ppc64-elfv1.linux` regressed further - some `BTFIDS` step errors out due to an endian mismatch between buildPlatform & hostPlatform. Bisecting that one next…
