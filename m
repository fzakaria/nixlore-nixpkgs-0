From: "turian" <turian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dolt: 1.59.10 -> 1.81.2
Date: Wed, 11 Feb 2026 10:28:03 +0000
Message-ID: <489380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489380
X-GitHub-Login: turian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Add `icu` to `buildInputs` for the dolt package. Since [v1.59.13](https://github.com/dolthub/dolt/releases/tag/v1.59.13), dolt depends on [`dolthub/go-icu-regex`](https://github.com/dolthub/go-icu-regex) which requires ICU C headers (`unicode/uregex.h`) at build time via CGO.

## Motivation

The [nixpkgs-update bot logs](https://nixpkgs-update-logs.nix-community.org/dolt/) show **~21 consecutive weekly update failures** since September 2025, all failing with:

```
unicode/uregex.h: No such file or directory
```

The dolt package has been stuck at v1.59.10 since 2025-09-16, while upstream is now at v1.81.7. This one-line fix unblocks the automated update pipeline.

The ICU dependency was introduced upstream in [dolthub/dolt#8681](https://github.com/dolthub/dolt/pull/8681) (December 2024). Dolt's own CI and Docker builds also require ICU — see their [serverDockerfile](https://github.com/dolthub/dolt/blob/main/docker/serverDockerfile) which installs `libicu-dev`.

## Changes

- Added `icu` to function inputs
- Added `buildInputs = [ icu ];`

No version bump in this PR — the current v1.59.10 builds fine with the extra input (it's a no-op for this version). Once this lands, the nixpkgs-update bot should be able to bump to the latest version in its next cycle.

## Testing

- [ ] Built on x86_64-linux

cc @danbst (listed maintainer)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/489380
base-commit: c41b02578316fac7dadfa99740c465a13214c02b
