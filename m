From: "cheerfulScumbag" <cheerfulScumbag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linux_lqx: reintroduce at 7.1.4
Date: Thu, 23 Jul 2026 20:14:50 +0000
Message-ID: <545006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545006
X-GitHub-Login: cheerfulScumbag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Motivation

`linux_lqx` was removed because it did not have an active maintainer. This
reintroduces it with me (`@cheerfulScumbag`) as the maintainer and limits the
supported platform to `x86_64-linux`.

Liquorix remains useful for desktop, multimedia, audio, and gaming workloads
that benefit from its low-latency policy and Project C/PDS scheduler.

## What this adds

- `linux_lqx` and `linuxPackages_lqx`, currently at `7.1.4-lqx1`
- a focused structured configuration based on Liquorix policy rather than a
  copied hardware configuration
- a Nixpkgs update script that selects stable `vX.Y.Z-lqxN` releases and
  refreshes the unpacked source hash
- a configuration-drift report for the Liquorix policy options that require
  human review
- maintainer metadata for `@cheerfulScumbag`

## Ongoing maintenance

I will maintain this package and respond to release updates, hash changes,
kernel configuration drift, point-release build failures, and Nixpkgs review
feedback.

The companion automation is public at
https://github.com/cheerfulScumbag/liquorix-nixpkgs-maintainer. It checks for
releases daily, batches routine updates weekly, runs tiered validation, and
only opens draft PRs after successful checks. Optional AI triage is advisory:
logs are sanitized, suggested patches are not applied automatically, and all
changes still require human review and approval.

## Validation

- full `linux_lqx` build
- generated kernel configuration
- Nixpkgs maintainer-list test
- built-in NixOS kernel VM boot and external-module smoke test
- `versionDoesNotDependOnPatchesEtc`
- live release check and Liquorix configuration-drift check
- external modules:
  - `v4l2loopback`
  - VirtualBox host modules
  - `acpi_call`
  - `evdi`
  - `r8125`
  - `xpadneo`
- updater unit tests, Ruff, nixfmt, and strict evaluation

An unbounded `nixpkgs-review` exposes every external module as a newly added
attribute. Several already lag the Linux 7.1 API; those failures are not
specific to the Liquorix kernel. The automated new-line gate therefore uses a
documented, bounded compatibility matrix. ZFS is also not claimed as supported
while its current Nixpkgs module is marked broken for this kernel line.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/545006
base-commit: 5fbcdcb67bbbe433578a76e8eac4d53d8747907b
