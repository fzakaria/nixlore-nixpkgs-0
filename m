From: "oNaiPs" <oNaiPs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] dmenu-mac: init at 0.8.0
Date: Tue, 29 Sep 2026 13:56:25 +0000
Message-ID: <568272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568272
X-GitHub-Login: oNaiPs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [dmenu-mac](https://github.com/oNaiPs/dmenu-mac), a keyboard-only application launcher for macOS, and adds me as its maintainer. I'm the upstream author.

It fills the role dmenu/rofi have on Linux: a hotkey-driven launcher for apps and shell commands, and a `dmenu`-style picker for scripts (reads items on stdin, prints the choice on stdout). The project has been around since 2016 and is currently shipped as a Homebrew cask; this makes it available to nix-darwin and home-manager users.

**Why a prebuilt binary:** the app is built with Xcode, and upstream publishes a Developer ID signed and notarized universal build with each release. The package installs that zip unchanged (`dontFixup`, so the signature and notarization ticket stay valid), sets `sourceProvenance = binaryNativeCode`, and follows the same approach as `maccy`, `aerospace` and `hidden-bar`. The bundled CLI wrapper is linked to `bin/dmenu-mac`.

**Smoke test:**

```sh
nix-build -A dmenu-mac
./result/bin/dmenu-mac --help                     # prints usage
printf 'one\ntwo\n' | ./result/bin/dmenu-mac      # pick an item, it is printed on stdout
spctl --assess --type execute -vv result/Applications/dmenu-mac.app   # source=Notarized Developer ID
```

This PR was prepared with the help of Claude Code (Claude Opus 5.5); I reviewed the changes and tested them myself.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/568272
base-commit: 8b817ba37b24088adaf73fda8b759aeda72d6652
