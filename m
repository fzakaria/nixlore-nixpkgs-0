From: "eldios" <eldios@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ratspeak: init at 1.0.25
Date: Thu, 30 Jul 2026 19:06:09 +0000
Message-ID: <547494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547494
X-GitHub-Login: eldios
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [Ratspeak](https://github.com/ratspeak/Ratspeak), a Tauri-based desktop client for E2EE messaging over [Reticulum](https://github.com/ratspeak/rsReticulum): messaging, file sharing, experimental voice calls, LoRa/RNode support.

The app resolves its protocol crates by relative path from sibling checkouts (`rsReticulum`, `rsLXMF`, `rsLXST`, `lrgp-rs`), and upstream does not tag the siblings on every app release. The derivation therefore pins the app to the `v1.0.25` release tag and each sibling to the revision current at the tag's date; the bundled `update.sh` bumps all five pins together.

Related packages already in nixpkgs from the same upstream org: `rs-reticulum` and `rs-lxmf`. cc @drupol in case you want to take a look, since you maintain those.

Notes for review:

- `versionCheckHook` is not applicable: the binary initializes GTK before argument parsing, so `--version` aborts headless.
- The check phase runs but the Tauri crate ships no tests; the real test suites live in the sibling workspaces.
- Disclosure per the automation/AI policy: the packaging was developed with LLM assistance (Claude Code, Claude Fable 5). I reviewed, built and tested everything, and I run the packaged app daily on NixOS.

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
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/547494
base-commit: 5f750eeb19a57ca2807079518af29be6d0ab514f
