From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] [26.05] python3Packages.datamodel-code-generator: 0.55.0 -> 0.71.0
Date: Sun, 02 Aug 2026 08:52:24 +0000
Message-ID: <548361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548361
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backports #546325 to `staging-26.05`.

The release branch still packaged datamodel-code-generator 0.55.0, so the security update could not be cherry-picked directly. This backport first applies the already-merged test dependency updates for `inline-snapshot` and `hypothesis-jsonschema` and the intervening datamodel-code-generator 0.68.1 update, then applies the 0.71.0 security update unchanged.

Version 0.71.0 rejects unsafe schema-controlled `customBasePath` values before generating Python imports, fixing CVE-2026-63720.

Changelog: https://github.com/koxudaxi/datamodel-code-generator/blob/0.71.0/CHANGELOG.md

Addresses #546268

Verification:

- The complete four-patch form built on release-26.05 commit `878b6bec4c350230083f54fbc6e4d9f89a60b02d`: `inline-snapshot` reported 1300 passed / 112 skipped and datamodel-code-generator reported 5951 passed / 25 skipped.
- Malicious scalar and nested-list `customBasePath` fixtures were rejected without creating output; a valid dotted base path generated the expected import.
- The final branch is a signed, patch-equivalent replay of the four upstream commits onto the current `staging-26.05` head; `nixfmt --check` and `git diff --check` pass.
- Official `ci.eval` reports 1767 Linux and 1544 Darwin rebuilds, confirming `staging-26.05` as the required route.

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)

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
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/548361
base-commit: 6c9e167faa53a09769013922b0c1fc8087f4b7b2
