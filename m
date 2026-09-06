From: "rudenkornk" <rudenkornk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libp11: 0.4.18 -> 0.4.20-unstable-2026-09-03
Date: Sun, 06 Sep 2026 15:52:53 +0000
Message-ID: <560585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560585
X-GitHub-Login: rudenkornk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Motivation

Update libp11 from 0.4.18 to the current upstream `master` snapshot, pinned to
[`fa48b0a9ee634b4c6721094840575c7f6d1f498e`](https://github.com/OpenSC/libp11/commit/fa48b0a9ee634b4c6721094840575c7f6d1f498e),
rather than a release tag.

The unreleased ENGINE fixes are needed for the TPM-backed EAP-TLS support in #550650.
Related upstream issue: https://github.com/OpenSC/libp11/issues/676

[Changelog](https://github.com/OpenSC/libp11/blob/fa48b0a9ee634b4c6721094840575c7f6d1f498e/NEWS)

The update also includes provider key-generation support and ENGINE lifetime fixes.
Upstream notes that registering `PKCS11_pkey_meths()` directly as an ENGINE callback now leaks methods;
the bundled engine caches methods per ENGINE and should be used instead.

## Things Done

- [x] Built `libp11` on `x86_64-linux`.
- [x] Ran `libp11.tests.default-pkcs11-module`.
- [x] Checked PKCS#11 engine and provider loading with the package's OpenSSL.
- [x] Built `pam_p11` and `rng-tools`; all three rng-tools tests passed.
- [x] Ran the package's treefmt checks and `git diff --check`.
- [x] Ran `nixpkgs-review` on this PR: all six selected derivations built successfully on `x86_64-linux`.

[Published nixpkgs-review report](https://github.com/NixOS/nixpkgs/pull/560585#issuecomment-5560448409)

Local validation did not include hardware-token tests.

## Automation

OpenCode (`openai/gpt-6-astra`) assisted with the package update, validation, and this PR description.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/560585
base-commit: ac129f010d59965b86aa50365ceb1aa218aa1fa7
