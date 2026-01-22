From: "eskytthe" <eskytthe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Containerd: fix go124 symlink resolution
Date: Thu, 22 Jan 2026 16:56:27 +0000
Message-ID: <482748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482748
X-GitHub-Login: eskytthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1) Containerd: Patch for fix(oci): handle absolute symlinks in rootfs user lookup     https://github.com/containerd/containerd/pull/12732 - containerd issue: https://github.com/containerd/containerd/issues/12683. Discovered during upgrade test of k8s and containerd to NixOS 25.11.

Note: This patch do only handle the /etc/passwd problem. There is ongoing work on the similar /etc/group problem - https://github.com/containerd/containerd/issues/12683#issuecomment-3773307996

2) Added nix pkgs test for basis containerd  and the patch. Without patch test break:
```
machine # ctr: mount callback failed on /tmp/containerd-mount213994424: openat etc/passwd: path escapes from parent
machine: output:
!!! Traceback (most recent call last):
!!!   File "<string>", line 17, in <module>
!!!     out = machine.succeed("/nix/store/pifs5r3phrnf0yr7mav6h20cqwka1n1n-containerd-2.2.1/bin/ctr run --rm --net-host --snapshotter native " + ref + " container1")
!!!
!!! RequestedAssertionFailed: command `/nix/store/pifs5r3phrnf0yr7mav6h20cqwka1n1n-containerd-2.2.1/bin/ctr run --rm --net-host --snapshotter native docker.io/library/nixos-symlink-passwd-test:latest container1` failed (exit code 1)
An exception has occurred, use %tb to see the full traceback.

SystemExit: 1
```Note 1: Test do only handle the /etc/passwd problem. I can extend the test for /etc/group later if wanted.

Note2: I have added myself as maintainer of the test. Feel free to add others or/and remove me.

## Things done

- Built on platform:
  - [ X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [X ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [X ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

- nix fmt on files

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/482748
base-commit: 13ed95251e90b3a50ee15db7a6d7d1cb5409f35d
