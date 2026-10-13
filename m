From: "ooonea" <ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/plymouth: hand off to the shutdown ramfs
Date: Tue, 13 Oct 2026 03:11:08 +0000
Message-ID: <573463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573463
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Plymouth's framebuffer holder survives the final kill pass while mapping files from the old store. The root handoff is currently wired into the initrd service set, and the shutdown ramfs does not contain the holder, so `/oldroot/nix/store` remains busy.

Run the existing handoff in stage 2 after ramfs generation and before the final shutdown action, and include `plymouthd-fd-escrow` in the ramfs. Enable the handoff only when the shutdown ramfs is enabled; remove the initrd wiring and self-dependency.

Revisits #395008; related to #191620.

Validation: private x86_64 NixOS VM fixtures reproduce the busy-store failure with the original holder and cleanly unmount all filesystems with the holder executing from the ramfs. The candidate module passes the shutdown VM test and evaluation with systemd/legacy initrd, shutdown ramfs disabled, and Plymouth disabled. Physical NVIDIA reboot verification is pending.

Prepared with OpenAI Codex (GPT-6), including the private verification scripts.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/573463
base-commit: 14d9cf4ddb2f6be278348451456139da2a5193ca
