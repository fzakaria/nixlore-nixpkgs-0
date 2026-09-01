From: "IanHollow" <IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/systemd-boot: retain the current counted entry
Date: Tue, 01 Sep 2026 16:49:22 +0000
Message-ID: <558850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558850
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`systemd-boot` records the decremented boot-counted entry in the volatile
`LoaderBootCountPath` EFI variable. That variable remains authoritative for the
current firmware boot even after `systemd-bless-boot` renames the entry to its
counterless, successful form.

The NixOS systemd-boot builder previously garbage-collected entries solely from
the retained NixOS generations. An online bootloader update could therefore
delete the current boot's entry and kernel/initrd after that generation left the
profile. A delayed or manually restarted `systemd-bless-boot` then failed because
none of the entry names it recognizes remained.

This change retains the current entry's counted, successful, and failed filename
forms, together with the boot files referenced by the entry, while
`LoaderBootCountPath` identifies it. The EFI path must match the exact
content-addressed NixOS entry format, the entry's content hash is verified, and
referenced files are restricted to the configured NixOS boot directory. A real
firmware boot replaces the volatile pointer, allowing the previous entry to be
collected normally.

The regression test delays automatic blessing and runs garbage collection while
the booted entry is still counted. It verifies that the current counted, failed,
and later successful forms retain generation-specific boot files; stale counted
and hash-mismatched forms are removed; blessing still succeeds; and the old entry
and payload become collectible after the next firmware boot changes the EFI
pointer.

This is related to the stale `LoaderBootCountPath` failure discussed in
systemd/systemd#40386 and the soft-reboot fix in systemd/systemd#40399, but fixes
the NixOS-specific online garbage-collection path.

Tested with:
```console
nix build .#nixosTests.systemd-boot.garbageCollectEntryWithBootCounting --no-link -L
nix build .#nixosTests.systemd-boot.garbage-collect-entry --no-link -L
mypy --no-implicit-optional --disallow-untyped-calls --disallow-untyped-defs nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
nixfmt --check nixos/tests/systemd-boot.nix
```
AI disclosure: I used OpenAI Codex (GPT-5) for upstream research,
implementation, tests, and review. I manually reviewed the final diff and test
coverage and take responsibility for this contribution.

cc @julienmalka @edolstra

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/558850
base-commit: 9a8c273afb3b8f2dc2fb81943a221a4e27e9a708
