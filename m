From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add integration test for verifying that cryptsetup luksSuspend correctly wipes the volume key from memory
Date: Tue, 16 Jun 2026 23:29:53 +0000
Message-ID: <532499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532499
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A couple days ago I made the scary observation that, starting with Linux kernel 6.9, more specifically commit [a28d893eb3270cf62c10dd8777af0d8452cdc072](https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=a28d893eb3270cf62c10dd8777af0d8452cdc072), `cryptsetup luksSuspend` silently fails in wiping the volume key from memory.

This command (or its library version in libcryptsetup) is for instance used by systemd-homed and [cryptsetup-suspend](https://manpages.debian.org/unstable/cryptsetup-suspend/cryptsetup-suspend.7.en.html) to safely lock an encrypted volume on laptop suspend.

(NB: cryptsetup-suspend is a Debian package, but I guess that several NixOS folks privately have a version of it, as it scratches a common itch. I intend to offer my own clone as a separate pull request soon.)

This pull request adds a test verifying whether `cryptsetup luksSuspend` succeeds. On current kernels, it fails. If you want to experience the test passing, add `boot.kernelPackages = pkgs.linuxKernel.packages.linux_6_6`. I'm [working with upstream](https://gitlab.com/cryptsetup/cryptsetup/-/work_items/993) to get this resolved.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/532499
base-commit: 0f33d9ca964c56b5f759b9e956ec84839ff03560
