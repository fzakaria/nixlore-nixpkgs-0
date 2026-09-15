From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SpiceDBChecks involving relations with caveats can result in unconditional permission when conditional permission is expected
Date: Tue, 15 Sep 2026 07:07:45 +0000
Message-ID: <563480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563480
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org//issues/NIXPKGS-2026-2581)

## [CVE-2026-55866](https://nvd.nist.gov/vuln/detail/CVE-2026-55866)

**3.7 LOW** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:N/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**SpiceDBChecks involving relations with caveats can result in unconditional permission when conditional permission is expected**
SpiceDB is an open source database system for creating and managing security-critical application permissions. From 1.34.0 until 1.54.0, SpiceDB can return PERMISSIONSHIP_HAS_PERMISSION instead of PERMISSIONSHIP_CONDITIONAL_PERMISSION or PERMISSIONSHIP_NO_PERMISSION because checkRequestToKey() and checkRequestToKeyWithCanonical() in internal/dispatch/keys/computed.go omit CheckHints when constructing dispatch Check cache keys. The incorrect result requires a permission combining relations with intersection or exclusion, a subject reachable through caveated and non-caveated branches, LookupResources with a context parameter running concurrently with CheckPermission or CheckBulkPermissions for the same resource and subject, and an enabled dispatch result cache. Under these conditions, a result computed for one hint set can poison the cache entry used by a semantically different authorization check, allowing permission without satisfying the caveat. This issue is fixed in version 1.54.0.

### References

- [https://github.com/authzed/spicedb/security/advisories/GHSA-4vrg-r928-h5vv](https://github.com/authzed/spicedb/security/advisories/GHSA-4vrg-r928-h5vv) (`x_refsource_CONFIRM`)
- [https://github.com/authzed/spicedb/pull/3188](https://github.com/authzed/spicedb/pull/3188) (`x_refsource_MISC`)
- [https://github.com/authzed/spicedb/commit/44a1c9f266bd8a884bfebfc27181210302541b9b](https://github.com/authzed/spicedb/commit/44a1c9f266bd8a884bfebfc27181210302541b9b) (`x_refsource_MISC`)
- [https://github.com/authzed/spicedb/commit/ccde792fc48750740d025d4286d5c2c88614cd30](https://github.com/authzed/spicedb/commit/ccde792fc48750740d025d4286d5c2c88614cd30) (`x_refsource_MISC`)
- [https://github.com/authzed/spicedb/releases/tag/v1.54.0](https://github.com/authzed/spicedb/releases/tag/v1.54.0) (`x_refsource_MISC`)

### Affected packages

- `spicedb` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+spicedb+in%3Atitle+-%3E+in%3Atitle))
  - 1.52.0@nixos-26.05
  - 1.54.0@nixos-unstable
Affected package maintainers: cc @thoughtpolice, @squat

### Additional comment
```
Needs a backport
```
# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/563480
