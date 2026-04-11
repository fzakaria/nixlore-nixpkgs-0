From: "karimKandil0" <karimKandil0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] coreutils: skip flaky du tests
Date: Sat, 11 Apr 2026 15:33:27 +0000
Message-ID: <509005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509005
X-GitHub-Login: karimKandil0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #508849

## Summary
Skip flaky du tests in coreutils.

## Problem
tests/du/deref.sh and tests/du/inacc-dir.sh can fail depending on
filesystem behavior due to non-deterministic disk usage.

Other du tests are already skipped in nixpkgs for similar reasons.

## Solution
Skip these tests, extending the existing skip list in postPatch.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] NixOS tests
  - [ ] Package tests at `passthru.tests`
  - [ ] Tests in lib/tests or pkgs/test
- [ ] Ran `nixpkgs-review` on this PR
- [ ] Tested basic functionality of all binary files
- Nixpkgs Release Notes
  - [ ] Package update
- NixOS Release Notes
  - [ ] Module addition
  - [ ] Module update
- [ ] Fits contributing guidelines

---
GitHub: https://github.com/NixOS/nixpkgs/pull/509005
base-commit: 6dc2168306c78f85c551f619b0b511ee20065c34
