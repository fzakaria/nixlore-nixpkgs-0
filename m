From: "shgew" <shgew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] prometheus-alertmanager: redact bot token from failed Telegram sends
Date: Wed, 04 Nov 2026 12:54:23 +0000
Message-ID: <583180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583180
X-GitHub-Login: shgew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
```diff
 Telegram Send transport failure
- return error containing API URL (and bot token)
+ return notify.RedactURL(error)
```
Backport [prometheus/alertmanager#5254](https://github.com/prometheus/alertmanager/pull/5254) using a fetchpatch of [bccb5e5](https://github.com/prometheus/alertmanager/commit/bccb5e5e9b97f7170712305691d2b6d652c97f83). The current package is 0.33.1, and even 0.34.1 does not contain the fix. The fetched production hunk is adapted with `decode` because released source predates `wrapWithFailureReason`; the resulting change is only `err` → `notify.RedactURL(err)`. A separate regression patch uses the released configuration type and test layout. The notifier regression runs explicitly in `postCheck`, since the existing `subPackages` restrict normal checks to the command packages.

## Evidence

- **Before (source inspection):** failed Telegram `Send` returns the HTTP error unchanged; a transport `*url.Error` includes the token-bearing URL.
- **After (source):** the same error passes through the existing URL redactor. The regression asserts retry remains true, the token is absent, and `<redacted>` is present.

## Merge Danger

**Door:** two-way

The backport can be reverted or removed once a release incorporates it.

**Blast Radius:** Telegram

No notification retry-policy change; only error presentation changes.

Build evidence: `nix build --no-link --print-out-paths --impure --expr '(import ./. { system = "aarch64-darwin"; }).prometheus-alertmanager'` succeeded. Output: `/nix/store/4sfg34sk6a4nvyfsqbl1pwp4i91nj489-alertmanager-0.33.1`. Command-package checks, the explicit Telegram regression, and the version check passed. The build ran without sandboxing. NixOS VM tests, `passthru.tests`, and nixpkgs-review were not run.

Prepared with an AI coding assistant; I reviewed and tested the change.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/583180
base-commit: 13e53762c5afaf384d4614e94527a9ccfafe41d0
