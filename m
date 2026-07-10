From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cross-Build failure: systemd
Date: Fri, 10 Jul 2026 14:44:28 +0000
Message-ID: <540381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540381
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

I have attempted to build systemd cross compiled from x86_64 to riscv and aarch64 and failed with the same error:

- `nix build github:NixOS/nixpkgs#pkgsCross.riscv64.systemd`
- `nix build github:NixOS/nixpkgs#pkgsCross.aarch64-multiplatform.systemd`

Same thing also happens with a `<nixpkgs>{crossSystem.system = "riscv64-linux";}` import

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
Found ninja-1.13.2 at /nix/store/5czbkipghl1phpvn5fc2f22vk7qgp467-ninja-1.13.2/bin/ninja
Running postconf script '/nix/store/q1073i5aa4bxsw28w5z67hss3m1grkxv-python3-3.14.6-env/bin/python3 /build/source/src/bpf/merge-bpf-compdb.py /build/source/src/bpf/bind-iface.bpf.c /build/source/src/bpf/restrict-fs.bpf.c /build/source/src/bpf/restrict-ifaces.bpf.c /build/source/src/bpf/socket-bind.bpf.c -- /nix/store/kfhjmd11ml2i4kpn57577k89ag4makaw-clang-21.1.8/bin/clang -std=gnu17 -Wno-compare-distinct-pointer-types -Wno-microsoft-anon-tag -fms-extensions -fno-stack-protector -O2 -target bpf -g -c -D__riscv -D__riscv_xlen=64 -D__TARGET_ARCH_riscv -I. -include config.h -idirafter /nix/store/gqilx9zxwkwvnyhghs43j8ax9zcrbrcx-libbpf-riscv64-unknown-linux-gnu-1.7.0/include @INPUT@ -o @OUTPUT@'
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
build flags: -j16
[1/2311] Generating src/bpf/socket-bind.bpf.unstripped.o with a custom command
FAILED: [code=1] src/bpf/socket-bind.bpf.unstripped.o 
/nix/store/kfhjmd11ml2i4kpn57577k89ag4makaw-clang-21.1.8/bin/clang -std=gnu17 -Wno-compare-distinct-pointer-types -Wno-microsoft-anon-tag -fms-extensions -fno-stack-protector -O2 -target bpf -g -c -D__riscv -D__riscv_xlen=64 -D__TARGET_ARCH_riscv -I. -include config.h -idirafter /nix/store/gqilx9zxwkwvnyhghs43j8ax9zcrbrcx-libbpf-riscv64-unknown-linux-gnu-1.7.0/include ../src/bpf/socket-bind.bpf.c -o src/bpf/socket-bind.bpf.unstripped.o
In file included from ../src/bpf/socket-bind.bpf.c:9:
../src/bpf/socket-bind-api.bpf.h:10:10: fatal error: 'linux/types.h' file not found
   10 | #include <linux/types.h>
      |          ^~~~~~~~~~~~~~~
1 error generated.
[2/2311] Generating src/bpf/restrict-fs.bpf.unstripped.o with a custom command
FAILED: [code=1] src/bpf/restrict-fs.bpf.unstripped.o 
/nix/store/kfhjmd11ml2i4kpn57577k89ag4makaw-clang-21.1.8/bin/clang -std=gnu17 -Wno-compare-distinct-pointer-types -Wno-microsoft-anon-tag -fms-extensions -fno-stack-protector -O2 -target bpf -g -c -D__riscv -D__riscv_xlen=64 -D__TARGET_ARCH_riscv -I. -include config.h -idirafter /nix/store/gqilx9zxwkwvnyhghs43j8ax9zcrbrcx-libbpf-riscv64-unknown-linux-gnu-1.7.0/include ../src/bpf/restrict-fs.bpf.c -o src/bpf/restrict-fs.bpf.unstripped.o
../src/bpf/restrict-fs.bpf.c:9:10: fatal error: 'errno.h' file not found
    9 | #include <errno.h>
      |          ^~~~~~~~~
1 error generated.
[3/2311] Generating src/bpf/bind-iface.bpf.unstripped.o with a custom command
FAILED: [code=1] src/bpf/bind-iface.bpf.unstripped.o 
/nix/store/kfhjmd11ml2i4kpn57577k89ag4makaw-clang-21.1.8/bin/clang -std=gnu17 -Wno-compare-distinct-pointer-types -Wno-microsoft-anon-tag -fms-extensions -fno-stack-protector -O2 -target bpf -g -c -D__riscv -D__riscv_xlen=64 -D__TARGET_ARCH_riscv -I. -include config.h -idirafter /nix/store/gqilx9zxwkwvnyhghs43j8ax9zcrbrcx-libbpf-riscv64-unknown-linux-gnu-1.7.0/include ../src/bpf/bind-iface.bpf.c -o src/bpf/bind-iface.bpf.unstripped.o
In file included from ../src/bpf/bind-iface.bpf.c:6:
/nix/store/gqilx9zxwkwvnyhghs43j8ax9zcrbrcx-libbpf-riscv64-unknown-linux-gnu-1.7.0/include/linux/bpf.h:11:10: fatal error: 'linux/types.h' file not found
   11 | #include <linux/types.h>
      |          ^~~~~~~~~~~~~~~
1 error generated.
[4/2311] Generating src/bpf/restrict-ifaces.bpf.unstripped.o with a custom command
FAILED: [code=1] src/bpf/restrict-ifaces.bpf.unstripped.o 
/nix/store/kfhjmd11ml2i4kpn57577k89ag4makaw-clang-21.1.8/bin/clang -std=gnu17 -Wno-compare-distinct-pointer-types -Wno-microsoft-anon-tag -fms-extensions -fno-stack-protector -O2 -target bpf -g -c -D__riscv -D__riscv_xlen=64 -D__TARGET_ARCH_riscv -I. -include config.h -idirafter /nix/store/gqilx9zxwkwvnyhghs43j8ax9zcrbrcx-libbpf-riscv64-unknown-linux-gnu-1.7.0/include ../src/bpf/restrict-ifaces.bpf.c -o src/bpf/restrict-ifaces.bpf.unstripped.o
In file included from ../src/bpf/restrict-ifaces.bpf.c:6:
/nix/store/gqilx9zxwkwvnyhghs43j8ax9zcrbrcx-libbpf-riscv64-unknown-linux-gnu-1.7.0/include/linux/bpf.h:11:10: fatal error: 'linux/types.h' file not found
   11 | #include <linux/types.h>
      |          ^~~~~~~~~~~~~~~
1 error generated.
```
### Additional context

Full build log: https://hydra.chir.rs/build/120988/nixlog/1

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.3, NixOS, 26.11 (Zokor), 26.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.96.0-dev
System type: x86_64-linux
Additional system types: aarch64-linux, armv7l-linux, i686-linux, powerpc-linux, powerpc64-linux, powerpc64le-linux, riscv32-linux, riscv64-linux, wasm32-wasi
Features: signed-caches, gc
System configuration file: /etc/nix/nix.conf
User configuration files: /home/darkkirb/.config/nix/nix.conf:/nix/store/s2w5s3i0qg8f85g6c8rh69c0pl77b7pm-plasma-workspace-6.7.2/etc/xdg/nix/nix.conf:/nix/store/6cb3zjnwz0v3dz0cxralv4ym8y9al7hd-kglobalacceld-6.7.2/etc/xdg/nix/nix.conf:/nix/store/vah0fry2dsj8n2ai17ig7lb90xkw4sk5-baloo-6.27.0/etc/xdg/nix/nix.conf:/home/darkkirb/.config/kdedefaults/nix/nix.conf:/nix/store/qga6hspjh9ng4r97qlrj062wkd7ms1ss-stylix-kde-config/nix/nix.conf:/home/darkkirb/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/darkkirb/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/darkkirb/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/darkkirb/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/darkkirb/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/g5zd9qz4yi3s6nc4srirl9sggir4a8wy-lix-2.96.0-dev/share`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`

### Notify maintainers

@NixOS/risc-v @flokli @nikstur @ElvishJerricco @LordGrimmauld @aanderse @arianvp @balsoft @andir @leona-ya @pyrox0

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/540381
