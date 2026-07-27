From: "autopeasant" <autopeasant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] asterisk: update supported releases
Date: Mon, 27 Jul 2026 19:01:24 +0000
Message-ID: <546388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546388
X-GitHub-Login: autopeasant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates the currently supported Asterisk release lines:

- 20.18.2 → 20.20.1
- 21.12.1 → 21.12.3
- 22.8.2 → 22.10.1
- 23.2.2 → 23.4.1
- removes the EOL 18 release metadata

These releases incorporate the June 2026 security fixes. The [20.20.1 changelog] lists 19 security advisories; the [21.12.3 changelog], [22.10.1 changelog], and [23.4.1 changelog] list 20, including the unauthenticated PJSIP stack overflow tracked as CVE-2026-57191.

The bundled pjproject version now lives in each release entry because upstream uses pjproject 2.15.1 for Asterisk 21.12.3 and 2.17 for Asterisk 20.20.1, 22.10.1, and 23.4.1. The updater discovers and hashes that metadata from each upstream tag.

Closes #544954.

Automation disclosure: this change and PR description were prepared with OpenAI Codex (GPT-5.6). The diff was inspected against upstream release metadata and tested as listed below. The PR remains a draft pending contributor review.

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
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

Additional validation:

- all four release attributes built on x86_64-linux
- each installed `asterisk -V` reports its exact packaged version
- updater output is idempotent
- `nixfmt --check pkgs/servers/asterisk/default.nix`
- `ruff check` and `ruff format --check` for `update.py`
- Python bytecode compilation
- JSON parsing and Nix evaluation of all four release attributes

[20.20.1 changelog]: https://downloads.asterisk.org/pub/telephony/asterisk/releases/ChangeLog-20.20.1
[21.12.3 changelog]: https://downloads.asterisk.org/pub/telephony/asterisk/releases/ChangeLog-21.12.3
[22.10.1 changelog]: https://downloads.asterisk.org/pub/telephony/asterisk/releases/ChangeLog-22.10.1
[23.4.1 changelog]: https://downloads.asterisk.org/pub/telephony/asterisk/releases/ChangeLog-23.4.1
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
GitHub: https://github.com/NixOS/nixpkgs/pull/546388
base-commit: 33b9069d16f6f02f2b1ac717e2f4dd6aeeb56a13
