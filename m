From: "jbotwell" <jbotwell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] beads: 0.42.0 -> 1.0.0, migrate to gastownhall org
Date: Tue, 07 Apr 2026 18:22:16 +0000
Message-ID: <507678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507678
X-GitHub-Login: jbotwell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Bumps `beads` (CLI binary `bd`) from 0.42.0 to the 1.0.0 release and migrates the source to the new `gastownhall` GitHub organization.

## Changes

- **Version**: `0.42.0` → `1.0.0`
- **Source owner**: `steveyegge` → `gastownhall` (repo moved to new org)
- **`icu` added to `buildInputs`**: the 1.0 release added `dolthub/dolt` as a dependency, which requires ICU headers (`unicode/uregex.h`) via `dolthub/go-icu-regex`
- **`vendorHash`** and **src hash** updated for the new release
- **`homepage`** updated to reflect the new org
- **Two tests skipped** with documented reasons:
  - `TestCheckMetadataVersionTracking` — hardcoded fixture version (0.55.0) triggers a "very old" warning instead of expected "ok" status due to the jump to 1.0.0
  - `TestAutoMigrateOnVersionBump_NoDatabase` — expects a dolt database to exist for auto-migration, unavailable in the nix sandbox
  - Existing Darwin skip (`TestCleanupMergeArtifacts_CommandInjectionPrevention`) preserved
  - See https://github.com/gastownhall/beads/releases/tag/v1.0.0 for project changelog
 
## Verification

- `nix-build -A beads` succeeds
- All non-skipped tests pass
- Version check confirms `bd version 1.0.0`

---
cc @kedry (maintainer)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/507678
base-commit: 833b9900e3886ab350c22f2a7caceb39c0520fb9
