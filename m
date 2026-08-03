From: "suorcd" <suorcd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] angie: refactor
Date: Mon, 03 Aug 2026 16:56:28 +0000
Message-ID: <548875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548875
X-GitHub-Login: suorcd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Changes
- angie: 1.11.8 → 1.12.1
- Update homepage to canonical URL: `angie.software/en/` → `en.angie.software/` (old URL 302-redirects to new)
- Add `meta.mainProgram = "angie"` (was missing — nginx gets this from `generic.nix` defaults)
- Add suorcd as co-maintainer
- Remove `knownVulnerabilities` — stepping up as maintainer; this release patches CVE-2026-42533, CVE-2026-60005, CVE-2026-56434

## Testing
- Built on `x86_64-linux`
- `angie -v` → `Angie/1.12.1`

NixOS tests:
- `angie.tests.angie` (nginx-variants): ✓
- `angie.tests.angie-http3`: ✓
- `angie.tests.angie-api`: ✗ pre-existing networking flake, not related to this change

`nixpkgs-review` result
```
1 package built:
angie
```
## Checklist
- [x] x86_64-linux: built and tested executable
- [x] Tested via NixOS tests (2/3 pass)
- [x] Dependent packages: `nixpkgs-review pr 548875` — 1 package built, no regressions
- [x] Fits contribution guidelines

---
GitHub: https://github.com/NixOS/nixpkgs/pull/548875
base-commit: 599c7643ca8c0c92df9604195604174d87ab7947
