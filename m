From: "VykosMolt" <VykosMolt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/firefly-iii: serialize boolean settings for Laravel
Date: Sat, 05 Sep 2026 11:44:31 +0000
Message-ID: <560191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560191
X-GitHub-Login: VykosMolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`VERIFY_TLS_SECURITY = true;` otherwise reaches the Firefly III importer as the string `1`, which Guzzle treats as a certificate path. Both the importer and main Firefly III module now serialize native boolean settings as `true` and `false`, so Laravel preserves their boolean types. String values and file-backed settings retain their existing handling.

Fixes #559385.

Rebased and squashed into one commit on `d61ce5767d93d59aee27cb7dedada6a9cf6b2f8b`, as requested. The intended four-file change is preserved, including current upstream build-manifest and registration-before-cron coverage.

Validation on x86_64-linux with sandboxing, October 20:

- Both complete NixOS VM tests passed: `nixosTests.firefly-iii` (69.17s) and `nixosTests.firefly-iii-data-importer` (13.36s).
- Strict checks inspect the actual cached PHP configuration for both boolean values. The main test retains SQLite, PostgreSQL, MariaDB, registration, manifest and cron coverage.
- Additional parent/candidate probes preserve quoted strings, multiline values, shell metacharacters and file-secret precedence. Guzzle option construction reproduces the original certificate-path errors and accepts the corrected boolean values without a network request.
- Formatting, generated test-script type/lint checks, whitespace and single-commit ancestry checks passed.

Original issue investigation, implementation and tests assisted by GPT-6 Astra. Rebase, maintenance, adversarial verification and this description assisted by Codex (GPT-6).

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
GitHub: https://github.com/NixOS/nixpkgs/pull/560191
base-commit: 433e7ea2fa693cd620c574d23c1b59f8c8c7ce13
