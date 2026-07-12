From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] at-spi2-core: Find `dbus-daemon` and `dbus-broker-launch` on `PATH`
Date: Sun, 12 Jul 2026 19:27:46 +0000
Message-ID: <541158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541158
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed to allow using `at-spi-bus-launcher` in Nix build sandbox where the `/run/current-system` does not exist (e.g. for testing Orca). As a side benefit, we will be able to run `at-spi-bus-launcher` on non-NixOS systems.

Also, the comment introduced in f6260a3fe5b2844671eb5dc3ff9f010009c116d1 is slightly misleading. There is no fallback – `at-spi-bus-launcher` will always launch a new `dbus-daemon` instance (accessibility bus) to avoid clobbering the session bus. So I adjusted the text.

Since `at-spi-dbus-bus.service` is a systemd user service, it will use `PATH` from user profile, which might prioritize e.g. `~/.local/bin`. This could, in theory, allow an injection of a malicious D-Bus daemon wrapper that would exfiltrate the accessibility bus traffic. But attacker could just as well override `at-spi-dbus-bus.service` so this should not affect security properties. But just to reduce the chance of user profile interference, I am prepending system directories to PATH in the launcher wrapper.

While at it, I am updating the package: https://gitlab.gnome.org/GNOME/at-spi2-core/-/compare/2.60.4...2.60.5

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
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [x] Checked that this fixes orca test suite.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/541158
base-commit: ce689d6a4da315e2bc1221e5aa49d62445822552
