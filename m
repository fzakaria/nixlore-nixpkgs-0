From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: geopy: Regular Expression Denial of Service (ReDoS) in geopy.Point
Date: Fri, 02 Oct 2026 08:36:17 +0000
Message-ID: <569362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569362
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2877)

## [CVE-2026-77387](https://tracker.security.nixos.org/suggestions/by-id/47336) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-77387))

**4.0 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**geopy: Regular Expression Denial of Service (ReDoS) in geopy.Point**
geopy is a geocoding library for Python. Prior to 2.5.0, geopy.Point and Point.from_string() can spend excessive CPU time due to inefficient regular-expression behavior when an application passes a long malformed coordinate string without the 256-character input limit used by the fix. Geocoder reverse methods also reach the vulnerable parsing path when called with string inputs. Repeated attacker-controlled requests can cause a denial of service, while the numeric Point constructor is unaffected. This issue is fixed in version 2.5.0.

### References

- [https://github.com/geopy/geopy/security/advisories/GHSA-mhvh-fq92-pfmr](https://github.com/geopy/geopy/security/advisories/GHSA-mhvh-fq92-pfmr) (`x_refsource_CONFIRM`)
- [https://github.com/geopy/geopy/issues/608](https://github.com/geopy/geopy/issues/608) (`x_refsource_MISC`, `exploit`)
- [https://github.com/geopy/geopy/pull/610](https://github.com/geopy/geopy/pull/610) (`x_refsource_MISC`)
- [https://github.com/geopy/geopy/commit/5d09fa843f90ec80788b61552539c9fd3ae6c528](https://github.com/geopy/geopy/commit/5d09fa843f90ec80788b61552539c9fd3ae6c528) (`x_refsource_MISC`)
- [https://github.com/geopy/geopy/releases/tag/2.5.0](https://github.com/geopy/geopy/releases/tag/2.5.0) (`x_refsource_MISC`)

### Additional comment
```
Needs a backport
```
## Affected packages

- `python313Packages.geopy` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.geopy+in%3Atitle+-%3E+in%3Atitle))
- `python314Packages.geopy` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.geopy+in%3Atitle+-%3E+in%3Atitle))

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/569362
