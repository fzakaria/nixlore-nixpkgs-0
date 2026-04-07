From: "syntheit" <syntheit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] windscribe: init at 2.23.12
Date: Tue, 07 Apr 2026 04:33:36 +0000
Message-ID: <507477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507477
X-GitHub-Login: syntheit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package and NixOS module for the Windscribe VPN client. Upstream source: https://github.com/Windscribe/Desktop-App (GPL-2.0)

The helper binary validates sub-process paths via realpath() against /opt/windscribe, so a bind mount is used instead of a symlink (realpath resolves symlinks but not mount points). The GUI and CLI require cap_setgid for helper socket access, handled via security.wrappers.

Go binaries (wstunnel, amneziawg, ctrld) are restored to their original unpatched state after autoPatchelf, as the Go runtime segfaults when the dynamic linker is modified. These binaries use the standard /lib64/ld-linux-x86-64.so.2 interpreter via programs.nix-ld.

Closes #158368

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/507477
base-commit: 7267c55255cdc13cfda3174fc4cc3a84ec37b3f8
