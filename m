From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: QGIS: Stored XSS in WFS3 getFeatures HTML page via unescaped feature attribute values
Date: Tue, 13 Oct 2026 16:56:59 +0000
Message-ID: <573677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/573677
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3006)

## [CVE-2026-104140](https://tracker.security.nixos.org/suggestions/by-id/51850) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-104140))

**6.1 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:C/C:L/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**QGIS: Stored XSS in WFS3 getFeatures HTML page via unescaped feature attribute values**
QGIS is a free, open source, cross-platform geographic information system. Prior to 3.44.12 and 4.0.0 through 4.2.3, QGIS Server renders feature data in WFS3 (OGC API Features) HTML responses without HTML escaping. Attacker-controlled feature.properties values from a published writable vector layer reach resources/server/api/ogc/templates/wfs3/getFeatures.html through QgsServerOgcApiHandler::htmlDump and the if_nullptr_null_str callback. A user who opens an items HTML page can execute stored markup or script in the QGIS Server origin, which can expose the viewer's session data or issue authenticated requests with the viewer's privileges. This issue is fixed in version 3.44.12.

### References

- [https://github.com/qgis/QGIS/security/advisories/GHSA-cr49-pm9v-m788](https://github.com/qgis/QGIS/security/advisories/GHSA-cr49-pm9v-m788) (`x_refsource_CONFIRM`)
- [https://github.com/qgis/QGIS/pull/66616](https://github.com/qgis/QGIS/pull/66616) (`x_refsource_MISC`)
- [https://github.com/qgis/QGIS/pull/67044](https://github.com/qgis/QGIS/pull/67044) (`x_refsource_MISC`)
- [https://github.com/qgis/QGIS/commit/1930e81c918818a4f5412219f8f7e470d2709f91](https://github.com/qgis/QGIS/commit/1930e81c918818a4f5412219f8f7e470d2709f91) (`x_refsource_MISC`)
- [https://github.com/qgis/QGIS/commit/ca76fcac616dbf1c0446514fd6517296eb7c6904](https://github.com/qgis/QGIS/commit/ca76fcac616dbf1c0446514fd6517296eb7c6904) (`x_refsource_MISC`)
- [https://github.com/qgis/QGIS/releases/tag/final-3_44_12](https://github.com/qgis/QGIS/releases/tag/final-3_44_12) (`x_refsource_MISC`)

## Affected packages

- `qgis` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+qgis+in%3Atitle+-%3E+in%3Atitle))
  - 4.2.2@master
  - 3.44.4@release-25.11
  - 4.0.3@release-26.05
- `qgis-ltr` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+qgis-ltr+in%3Atitle+-%3E+in%3Atitle))
  - 3.44.14@master
  - 3.40.12@release-25.11
  - 3.44.12@release-26.05

## Affected package maintainers

@nialov, @willcohen, @imincik, @l0b0, @autra, @nh2, @sikmir

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/573677
