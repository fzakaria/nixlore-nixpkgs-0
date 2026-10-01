From: "cRolandoJr" <cRolandoJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] yq-go: 4.53.3 -> 4.54.1
Date: Thu, 01 Oct 2026 16:53:00 +0000
Message-ID: <569091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569091
X-GitHub-Login: cRolandoJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/mikefarah/yq/releases/tag/v4.54.1

nixpkgs was still on 4.53.3; this also picks up 4.53.4–4.53.6 (bug fixes, dependency bumps). 4.54.1 adds a jq-style `if-then-elif-else-end` operator and `@base64url`/`@base64urld`, and now errors on int64 overflow in `+`, `-`, `*` instead of silently wrapping.

The package test is updated from `yq eval -j` to `yq eval -o=json`: 4.54.1 prints "Flag --tojson has been deprecated, please use -o=json instead". The test still passed with `-j` (the warning goes to stderr), but it should not rely on a deprecated flag.

### AI disclosure

Per the [automation/AI policy], the commit carries an `Assisted-by:` trailer. Claude Code (model `claude-opus-5-5`) helped me find this outdated package, cross-checked the source and vendor hashes with an independent build, and spotted the deprecated flag. I made the edit, obtained both hashes myself, ran the builds and tests listed below, and reviewed the diff before opening this PR.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/569091
base-commit: 455914b214fdc017823aca9640786571b3ea58ec
