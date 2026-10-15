From: "svenjacobs" <svenjacobs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] espanso: use makeBinaryWrapper
Date: Thu, 15 Oct 2026 17:14:27 +0000
Message-ID: <574531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574531
X-GitHub-Login: svenjacobs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since #570085 re-added the `ensure-wrapper-integrity` check, every `security.wrappers.<name>.source` must be an ELF executable. With `services.espanso.package = pkgs.espanso-wayland`, the module points its `cap_dac_override` wrapper at `bin/espanso`, which is a `wrapProgram` bash script, so the system no longer builds:
```
> The target executable /nix/store/…-espanso-2.4.1/bin/espanso is not an ELF! This is a security risk.
```
This switches the package to `makeBinaryWrapper`, the same fix as for hyprland in #573247. The `PATH` additions (`wl-clipboard`, `kdotool`, `libnotify`, …) stay, and the capabilities still reach `.espanso-wrapped` because the security wrapper raises them into the ambient set. Pointing the module at `.espanso-wrapped` instead would drop the `PATH` additions.

Tested on x86_64-linux:

- `nixosTests.espanso.wayland` and `nixosTests.espanso.x11` pass. The Wayland test goes through the capability wrapper.
- `bin/espanso` is an ELF in `espanso` and `espanso-wayland`, runs, and the wrapper still carries the `PATH` additions.
- `passthru.tests.version` fails, but not because of this change: the `v2.4.1` tag still has `version = "2.4.0"` in `espanso/Cargo.toml`, so the binary reports 2.4.0.

The change is only on `master`. 26.05 doesn't have the check, so no backport is needed.

This PR was prepared with Claude Code (Claude Opus 5.5): it found the cause, made the change, ran the tests below and drafted this text. I reviewed the change and the test results before submitting.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/574531
base-commit: 9e247246f5cae5ea21e1b27075751092f5ff16f5
