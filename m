From: "merura" <merura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos/xray: pick settingsFile format by extension
Date: Sat, 31 Oct 2026 09:13:02 +0000
Message-ID: <581315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581315
X-GitHub-Login: merura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xray selects the config parser from the file extension, but the module always mounts the config as `config.json`. A YAML or TOML `settingsFile` is therefore parsed as JSON and fails, and the only workaround is overriding `LoadCredential` and `ExecStart` with `mkForce`.

The module now takes the extension from the `settingsFile` path (`.yaml`, `.yml`, `.toml`), and falls back to JSON otherwise, so existing setups keep working. No new options. `settings` is still serialised to JSON and validated with `xray -test`.

For secret managers the secret's path needs the extension, e.g. `age.secrets.xray.name = "xray.yaml";`.

Supersedes #449561, which added a `settingsExtension` option for all three formats; as pointed out there, the format of the generated file doesn't matter, only `settingsFile` needed fixing.

Also adds a NixOS test (`settings`, YAML and TOML `settingsFile`) and `passthru.tests`.

cc @iopq @SuperSandro2000 @HigherOrderLogic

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
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/581315
base-commit: 0dea955d867a80bdea211f4e5d8db5222d945613
