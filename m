From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vitess vttablet /twopcz reflected XSS
Date: Thu, 15 Oct 2026 07:01:25 +0000
Message-ID: <574297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574297
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3028)

## [CVE-2026-104252](https://tracker.security.nixos.org/suggestions/by-id/53398) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-104252))

**9.8 CRITICAL** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Vitess vttablet /twopcz reflected XSS**
Vitess is a database clustering system for horizontal scaling of MySQL. Prior to 23.0.5 and 24.0.2, twopczHandler in go/vt/vttablet/tabletserver/twopcz.go writes the Action and dtid form values from the vttablet and vtcombo /twopcz HTTP debug endpoint into a text/html response without HTML escaping. Under the default allow-all ACL policy, a remote unauthenticated attacker can send an operator a crafted request that executes script in the operator's browser after the request is opened. The script runs with the vttablet debug origin and can read same-origin diagnostic endpoints that expose query, transaction, environment, variable, or profiling data available in that deployment. This issue is fixed in versions 23.0.5 and 24.0.2.

### References

- [https://github.com/vitessio/vitess/security/advisories/GHSA-v75v-6fpf-gvw8](https://github.com/vitessio/vitess/security/advisories/GHSA-v75v-6fpf-gvw8) (`x_refsource_CONFIRM`)
- [https://github.com/vitessio/vitess/pull/20255](https://github.com/vitessio/vitess/pull/20255) (`x_refsource_MISC`)
- [https://github.com/vitessio/vitess/pull/20273](https://github.com/vitessio/vitess/pull/20273) (`x_refsource_MISC`)
- [https://github.com/vitessio/vitess/pull/20274](https://github.com/vitessio/vitess/pull/20274) (`x_refsource_MISC`)
- [https://github.com/vitessio/vitess/commit/3140c1846cd120db34f33b2083139b4ab638aed2](https://github.com/vitessio/vitess/commit/3140c1846cd120db34f33b2083139b4ab638aed2) (`x_refsource_MISC`)
- [https://github.com/vitessio/vitess/commit/976e1e0d78f9d29d02e5e31b4aa7e180648f08af](https://github.com/vitessio/vitess/commit/976e1e0d78f9d29d02e5e31b4aa7e180648f08af) (`x_refsource_MISC`)
- [https://github.com/vitessio/vitess/commit/c1ed96302e658190168c971afdac730cf70e43f7](https://github.com/vitessio/vitess/commit/c1ed96302e658190168c971afdac730cf70e43f7) (`x_refsource_MISC`)
- [https://github.com/vitessio/vitess/releases/tag/v23.0.5](https://github.com/vitessio/vitess/releases/tag/v23.0.5) (`x_refsource_MISC`)
- [https://github.com/vitessio/vitess/releases/tag/v24.0.2](https://github.com/vitessio/vitess/releases/tag/v24.0.2) (`x_refsource_MISC`)

### Additional comment
```
Needs something for stable
```
## Affected packages

- `vitess` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+vitess+in%3Atitle+-%3E+in%3Atitle))
  - 24.0.3@master
  - 22.0.0@release-25.05
  - 22.0.1@release-25.11
  - 23.0.3@release-26.05

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/574297
