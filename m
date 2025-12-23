From: "digitalrane" <digitalrane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/xen: work around ExecStart issue on dom0 disk backend
Date: Tue, 23 Dec 2025 05:57:13 +0000
Message-ID: <473502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473502
X-GitHub-Login: digitalrane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, when enabling Xen dom0 operation via the `virtualisation.xen.enable = true` NixOS configuration option, the `xen-qemu-dom0-disk-backend` systemd unit fails to start, as the resulting overridden unit does not properly clean the existing `ExecStart` entry on the systemd unit which is shipped in the Xen derivation included in nixpkgs. This leads to duplicate `ExecStart` entries, which in turn causes systemd to ignore the unit file.

This PR changes the behavior to explicitly override `ExecStart` by setting the `overrideStrategy` and using the list type input to `ExecStart` to set `ExecStart` to an empty string, followed by the actual overridden `ExecStart` entry.

I've been able to reproduce this issue on both 25.11 and unstable, so this fix will require a backport to 25.11 also.

With the changes in this PR, the service starts correctly with the override present, and I was able to confirm the started command includes the full path to the `qemu-system-i386` binary, which is the intent of the override, to ensure the QEMU disk device model is able to be started correctly without relying on `qemu-system-i386` being in the path.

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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/473502
base-commit: a6df9d2538e704e1ae8e35c70a81f8f7788dcea3
