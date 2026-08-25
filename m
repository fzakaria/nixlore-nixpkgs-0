From: "fabiancholewinski1234" <fabiancholewinski1234@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/{label,bootspec,/systemd-boot}: Allow setting the boot label
Date: Tue, 25 Aug 2026 02:26:44 +0000
Message-ID: <556290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556290
X-GitHub-Login: fabiancholewinski1234
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The option `system.nixos.label` only allowed to configure the "version part" of the boot entry label.

Add a new option `system.nixos.bootEntryLabel` which allows to configure the boot entry label.  Thus, boot labels like
```
Gen 1234 (2016-03-14): NixOS Emu 16.03.1160.f2d4ee1
```
are now possible.

The new option allows arbitrary strings (the [UAPI] spec defines it as UTF-8 string).  The name of the option `bootEntryLabel`, the environment variable name (`NIXOS_BOOT_ENTRY_LABEL`)  and its location (is `boot.something.` better?) is up to debate.

The boot label contains to bits of information, the generation number and the build date, which cannot be interpolated by the nix expression as their values are impure.  Provide placeholders `{generation}` and `{build_date}`, which get replace by their values when the boot entry is generated. The exact names of the replacements can also be bikeshedded. I adopted the names of `systemd-boot-builder.py`

The current implementation uses the "label" entry of the bootspec RFC [RFC 0125] to store the `bootEntryLabel` value.  Thus, only systemd-boot is supported as other boot loaders have not yet implemented the bootspec RFC.

I've chosen to add a new option `system.nixos.bootEntryLabel` over altering the behaviour of `system.nixos.label` as this is a backwards compatible change.
If we replace the effect of `system.nixos.label` so that it behaves like the `system.nixos.bootEntryLabel`, then this would require an intervention for people who have set `system.nixos.label`, i.e. a breaking change. If you find that a breaking change is acceptable to avoid the introduction of a new option, let me now and I'll update the implementation.

Closes: https://github.com/NixOS/nixpkgs/issues/555461
and partially https://github.com/NixOS/nixpkgs/issues/402584
The latter asks to change the beginning of the menu, which the "title" for systemd-boot.  This pull request changes the "version" entry (which NixOS (ab)uses as label).

[RFC 0125]: https://github.com/NixOS/rfcs/blob/master/rfcs/0125-bootspec.md
[UAPI] https://uapi-group.org/specifications/specs/boot_loader_specification/#type-1-boot-loader-specification-entries

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
  - [x] Booted machine with changed label
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/556290
base-commit: b9838e0e606778b8c688becc72738db3dc531103
