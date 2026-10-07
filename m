From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] vmTools: refresh distribution images
Date: Wed, 07 Oct 2026 23:44:02 +0000
Message-ID: <571542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571542
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bring the `vmTools` disk images up to date: add Fedora 44 and Oracle Linux 10, move the others to current releases or snapshots, and drop the two that are end of life.

| Image | Before | After |
|---|---|---|
| Fedora | 42, 43 | 43, **44** (42 is EOL) |
| Rocky Linux | 9.6, 10.0 | 9.7, 10.1 |
| AlmaLinux | 9.6, 10.0 | 9.7, 10.1 |
| Oracle Linux | 9 (stale package list hashes) | 9 (refreshed, now 9.8), **10** (10.2) |
| Amazon Linux 2023 | old repository GUID | current GUID (2023.12.20260930) |
| Ubuntu 22.04, 24.04, 26.04 | snapshots from 2026-01-01 / 2026-05-15 | snapshot 2026-10-06 |
| Debian | 11.11, 12.12, 13.2 | 12.15, 13.7 (11 is past LTS) |

Notes:

- **Rocky and Alma are pinned to their vaults**, as before. The vaults only carry x86_64 binaries for a minor release once its successor is out, so these images stay one minor release behind the current one: 9.7 and 10.1, while 9.8 and 10.2 are current.

- **Oracle Linux's repositories are rolling**, with no versioned URLs for appstream. The OL9 hashes had gone stale and failed to fetch; they are refreshed here and will need refreshing again. I'm very open to dropping this one.

- **Fedora 44 lists `rpm-plugin-selinux` explicitly.** `rpm-closure.pl` skips rich dependencies, and `selinux-policy` requires `(rpm-plugin-selinux if rpm-libs)`. Without it, `rpm` refuses to install the closure. I considered a major rework of `rpm-closure.pl` but didn't want to block this PR on it.

- **`nixos/tests/os-prober` moves from `debian11i386` to `debian12i386`.** Debian 13 no longer ships i386 kernels.

- **The removals** of `fedora42x86_64`, `debian11i386` and `debian11x86_64` are in the 26.11 release notes, and `tests.vmTools.buildHelloInFedora` moves to Fedora 44.

- **Small extras:** the vmTools docs now list `ubuntu2604x86_64`, and a code comment is corrected. It claimed Ubuntu's snapshot service returns the same 22.04 data for every timestamp; that only holds for the frozen release pockets, not `-updates` and `-security`.

## How to test

This needs KVM, and builds every image, so it takes a while.

The `tests.vmTools.test*Image` attributes only build each image and write a launcher script; they never boot the image. To check that every image boots and is the release it claims to be, save the following as `test-distros.nix` at the root of a nixpkgs checkout of this branch:
```nix
# Boot every vmTools disk image and record its /etc/os-release.
# Build with: nix-build test-distros.nix && cat result/*
{
  pkgs ? import ./. { },
}:
let
  inherit (pkgs) lib vmTools;
  osRelease =
    name: image:
    vmTools.runInLinuxImage (
      pkgs.runCommand "os-release-${name}"
        {
          diskImage = image;
          diskImageFormat = "qcow2";
        }
        ''
          . /etc/os-release
          echo "${name}: $PRETTY_NAME ($(uname -m) kernel, $(getconf LONG_BIT)-bit userland)" | tee $out
        ''
    );
in
pkgs.linkFarm "vmtools-os-releases" (lib.mapAttrs osRelease vmTools.diskImages)
```
Then:
```console
$ nix-build --keep-going test-distros.nix && cat result/*
alma10x86_64: AlmaLinux 10.1 (Heliotrope Lion) (x86_64 kernel, 64-bit userland)
alma9x86_64: AlmaLinux 9.7 (Moss Jungle Cat) (x86_64 kernel, 64-bit userland)
amazon2023x86_64: Amazon Linux 2023.12.20260930 (x86_64 kernel, 64-bit userland)
debian12i386: Debian GNU/Linux 12 (bookworm) (x86_64 kernel, 32-bit userland)
debian12x86_64: Debian GNU/Linux 12 (bookworm) (x86_64 kernel, 64-bit userland)
debian13i386: Debian GNU/Linux 13 (trixie) (x86_64 kernel, 32-bit userland)
debian13x86_64: Debian GNU/Linux 13 (trixie) (x86_64 kernel, 64-bit userland)
fedora43x86_64: Fedora Linux 43 (Xfce) (x86_64 kernel, 64-bit userland)
fedora44x86_64: Fedora Linux 44 (Xfce) (x86_64 kernel, 64-bit userland)
oracle10x86_64: Oracle Linux Server 10.2 (x86_64 kernel, 64-bit userland)
oracle9x86_64: Oracle Linux Server 9.8 (x86_64 kernel, 64-bit userland)
rocky10x86_64: Rocky Linux 10.1 (Red Quartz) (x86_64 kernel, 64-bit userland)
rocky9x86_64: Rocky Linux 9.7 (Blue Onyx) (x86_64 kernel, 64-bit userland)
ubuntu2204i386: Ubuntu 22.04.5 LTS (x86_64 kernel, 32-bit userland)
ubuntu2204x86_64: Ubuntu 22.04.5 LTS (x86_64 kernel, 64-bit userland)
ubuntu2404x86_64: Ubuntu 24.04.5 LTS (x86_64 kernel, 64-bit userland)
ubuntu2604x86_64: Ubuntu 26.04.1 LTS (x86_64 kernel, 64-bit userland)
```
The existing tests (image builds, building patchelf and hello inside Debian and Fedora 44, and so on) and the `os-prober` NixOS test:
```console
$ nix-build --keep-going -A tests.vmTools -A nixosTests.os-prober
```
To check that the removed images are gone and nothing else in the tree uses them:
```console
$ nix-instantiate --eval -E 'with import ./. { }; builtins.attrNames vmTools.diskImages'
$ git grep -nE 'fedora42x86_64|debian11(i386|x86_64)'   # only the release note
```
Related, but independent of this PR: #571513 fixes Debian/Ubuntu images that lose `/bin` or leave service packages half-configured. Package lists that trigger those bugs build just as badly with or without this refresh.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/571542
base-commit: cf9005753f893ec27a5835373c4f0ed14299b263
