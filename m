From: "olive007" <olive007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] systemd-boot: add options for entry naming and date format
Date: Tue, 05 May 2026 17:56:27 +0000
Message-ID: <516959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516959
X-GitHub-Login: olive007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Add three new non-breaking configuration options to the systemd-boot module
to improve boot entry readability and customization:

- `entryNamePrefix`: allows customizing the prefix shown before the generation number (max 20 chars).
- `includeDistroName`: allows toggling inclusion of the distro name (e.g. `NixOS`) in the bootspec label.
- `ambiguousDateFormat`: switches to a date format using month abbreviations to avoid ambiguity in numeric dates.

These options provide more flexibility for users who want cleaner or more concise boot menu entries, especially in multi-boot or multi-generation setups.

## Motivation

The default systemd-boot entry naming can become verbose or ambiguous:
- Numeric dates may be unclear (e.g. `01-02`).
- Prefixes and distro names may be redundant depending on user setup.

This change allows users to tailor the output without altering existing defaults.

## Changes

- Introduced `entryNamePrefix` with validation (≤ 20 characters)
- Added `includeDistroName` boolean toggle
- Added `ambiguousDateFormat` boolean toggle
- Defaults preserve current behavior (no breaking changes)

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] NixOS tests
  - [x] Package tests
  - [x] lib/tests or pkgs/test
- [x] Ran `nixpkgs-review` on this PR
- [x] Tested basic functionality (boot entries generation)
- Nixpkgs Release Notes
  - [ ] Package update
- NixOS Release Notes
  - [ ] Module addition
  - [x] Module update (new options, non-breaking)
- [x] Fits CONTRIBUTING guidelines

---
GitHub: https://github.com/NixOS/nixpkgs/pull/516959
base-commit: 09ba23307e32427c4402a604f957655d7c26dbe0
