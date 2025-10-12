From: "Daviey" <Daviey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] opencode: 0.14.7 -> 0.15.0
Date: Sun, 12 Oct 2025 22:00:40 +0000
Message-ID: <451477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451477
X-GitHub-Login: Daviey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description
Fixes non-deterministic node_modules build failure reported in #451228.

## Problem
Version 0.14.7 produces different hashes on each build attempt, causing build failures in nixpkgs. This was confirmed through multiple nix-build tests showing different outputHash values:
- Build 1: `sha256-5EZ6ZnBk0xxH8+xVTU6Fc8EutG8gHmorsU3g3HpzeL4=`
- Build 2: `sha256-WjcTMwCyF7oOESjQ36OPlUUgjd1Cr8cno4NiGd2N5as=`
- Build 3: `sha256-BmlZ8e9XTz21ECZn3RIOxhFOblHCu5CrLgpo+MgfUqU=`

## Solution
Version 0.15.0 builds deterministically. Multiple test builds all produce the same hash: `/nix/store/9kkqsrsd9plcnfcizvi0s50bcg80r40r-opencode-node_modules-0.15.0`

The fix appears to be related to the regenerated lockfile in 0.15.0, likely due to improvements in bun's package resolution between the versions used to generate each lockfile.

## Testing
- [x] Built opencode 0.15.0 multiple times - all builds produce identical hashes
- [x] Verified version 0.14.7 produces non-deterministic hashes
- [x] Package builds successfully with the new version

Fixes #451228

---
GitHub: https://github.com/NixOS/nixpkgs/pull/451477
base-commit: a132f0878179d5c133cd248b35543af15ba4ea13
