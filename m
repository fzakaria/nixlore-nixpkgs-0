From: "sergioia-dev" <sergioia-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] penguin-mail: init at 1.0.12
Date: Tue, 01 Dec 2026 21:09:51 +0000
Message-ID: <596282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596282
X-GitHub-Login: sergioia-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Adds [penguin-mail](https://github.com/c9dev/penguin-mail), a mail and calendar client written in Rust with GTK4, libadwaita and WebKitGTK. It is not currently in nixpkgs.

`doCheck = false` because the test suite starts a WebKit webview, which needs a display server.

The derivation uses the system `aws-lc`, because `aws-lc-sys` 0.45.0 no longer falls back to a vendored build.

Adds a `sergioia-dev` maintainer entry (separate commit).

Smoke test: `./result/bin/penguin-mail --version` reports `penguin-mail 1.0.12`; the GUI itself was not launched (no display in the build sandbox).

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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

---
Assisted-by: pi (deepseek-flash) — derivation, maintainer entry and this description were drafted with an LLM and reviewed by me; the build and the `--version` smoke test above were run locally.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/596282
base-commit: bcc3e1e96ee8a21e311158ca93f5ed904bb8e096
