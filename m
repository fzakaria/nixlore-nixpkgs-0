From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: freebsd: bootstrap files built with patchelf 0.19.2 hold a find, sed, tar, and xargs that FreeBSD cannot execute
Date: Sun, 08 Nov 2026 07:02:44 +0000
Message-ID: <584846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584846
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11), at d357a2b54f0b6dc4aeb4e993190a52cf151b6f24

### Describe the bug

The bootstrap files for x86_64-unknown-freebsd, built at 24bede38e8a9ced32c9bd52de1bcb214113c6b3d on 2026-10-20 while patchelf was 0.19.2, hold a `find`, `xargs`, `sed`, and `tar` that FreeBSD cannot execute, so a native stdenv for x86_64-freebsd cannot build: every build that reaches `configurePhase` aborts in its libtool fixup, `find . -iname "ltmain.sh" -print0`, with exit code 134.

The four abort on `--version` as well, with an empty environment, before `truss` can attach, while `grep` and `bash` from the same archive run, and run through `libexec/ld-elf.so.1` directly, the same `find` works.  Their program headers show why: the first `LOAD`, which holds the headers that patchelf grew when it set the interpreter, reaches into the page of the next `LOAD`, which FreeBSD's ELF loader rejects, killing the process with SIGABRT once the old image is gone.  In `find`:
```
  Type           Offset   VirtAddr           PhysAddr           FileSiz  MemSiz   Flg Align
  PHDR           0x000040 0x00000000001ff040 0x00000000001ff040 0x0002a0 0x0002a0 R   0x8
  LOAD           0x000000 0x00000000001ff000 0x00000000001ff000 0x001f38 0x001f38 RW  0x1000
  INTERP         0x0002e0 0x00000000001ff2e0 0x00000000001ff2e0 0x000052 0x000052 R   0x1
  LOAD           0x0012f4 0x00000000002002f4 0x00000000002002f4 0x013b48 0x013b48 R   0x1000
```
In `grep`, the same first `LOAD` is 0x338 bytes and ends in its own page.  This matches what NixOS/patchelf#672 fixed for 0.19.3, among the failures of 0.19.2 that #577387 tracks.  patchelf has since been reverted to 0.15.2 (61a15beb37), so refreshing the FreeBSD bootstrap files should be all that it takes.

### Steps to reproduce

On FreeBSD 15.1-RELEASE (here a `vmactions/freebsd-vm` machine) with Nix 2.32.4 from FreeBSD's packages, and `build-users-group =` and `sandbox = false`:

1. `nix build nixpkgs#stdenv` fails, its first builds with a `configurePhase` aborting with exit code 134.
2. In the store path of `bootstrap-archive`, `bin/find --version` prints `Abort trap`.
3. `<bootstrap-archive>/libexec/ld-elf.so.1 <bootstrap-archive>/bin/find --version` prints `find (GNU findutils) 4.11.0`.
4. `readelf -lW <bootstrap-archive>/bin/find` shows the overlap above.

### Expected behaviour

The bootstrap tools run, and the native stdenv builds.

### Relevant log output
```
add-flags.sh> structuredAttrs is enabled
add-flags.sh> Running phase: patchPhase
add-flags.sh> Running phase: configurePhase
add-flags.sh> /nix/store/rldibsgshpn8776dkv4q8w6ik8wyxpwk-stdenv-freebsd-boot-0-no-cc/setup: line 1438:  7698 Abort trap                 find . -iname "ltmain.sh" -print0
error: Cannot build '/nix/store/6551xlv6mnm1w1zbmc6w7hmgd5fachwd-add-flags.sh.drv'.
       Reason: builder failed with exit code 134.
```
### Additional context

The runs are public: https://github.com/yzhou216/runner-sandbox/actions/runs/42439851240 (a structured-attributes derivation built by FreeBSD's own bash works, so Nix is not at fault), 42440261391 (the four tools abort, grep runs), 42440426066 (clean environments), and 42440632319 (the loader and the program headers).

Per the automation/AI policy: I used an LLM to find and narrow this, and to draft this report, which I reviewed.

### System metadata

FreeBSD 15.1-RELEASE-p3 on x86_64, in `vmactions/freebsd-vm` on GitHub Actions' `ubuntu-latest`, with Nix 2.32.4 from FreeBSD's packages.

### Notify maintainers

FreeBSD in Nixpkgs: @rhelmot @artemist

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/584846
