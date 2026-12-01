From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GeoServer: Service security rules bypassed with a prefixed service name such as x/WFS
Date: Tue, 01 Dec 2026 20:56:00 +0000
Message-ID: <596277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596277
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3758)

## [CVE-2026-129243](https://tracker.security.nixos.org/suggestions/by-id/82150) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-129243))

**8.8 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:L/VI:H/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
- Modified Vulnerable System Impact Availability (MVA): Low (L)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): Negligible (N)
- Modified Subsequent System Impact Availability (MSA): Negligible (N)
- Safety (S): Not Defined (X)
- Automatable (AU): Not Defined (X)
- Recovery (R): Not Defined (X)
- Value Density (V): Not Defined (X)
- Vulnerability Response Effort (RE): Not Defined (X)
- Provider Urgency (U): Not Defined (X)
- Confidentiality Req. (CR): Not Defined (X)
- Integrity Req. (IR): Not Defined (X)
- Availability Req. (AR): Not Defined (X)
- Exploit Maturity (E): Not Defined (X)

**GeoServer: Service security rules bypassed with a prefixed service name such as x/WFS**
GeoServer is an open source server that allows users to share and edit geospatial data. Prior to "org.geoserver:gs-ows" versions 2.27.7, 2.28.6, and 3.0.2, a service parameter with a prefix, such as service=x/WFS, was resolved to the WFS service by the dispatcher, but service security checked the unresolved name x/WFS. No rule matched, so operations restricted in service security ran without a role check. The default configuration restricts CreateStoredQuery and DropStoredQuery to administrators, so anonymous users could create and delete WFS stored queries. This issue has been patched in versions 2.27.7, 2.28.6, and 3.0.2.

### References

- [https://osgeo-org.atlassian.net/jira/browse/GEOS-12195](https://osgeo-org.atlassian.net/jira/browse/GEOS-12195) (`x_refsource_MISC`)
- [https://github.com/geoserver/geoserver/releases/tag/3.0.2](https://github.com/geoserver/geoserver/releases/tag/3.0.2) (`x_refsource_MISC`)
- [https://github.com/geoserver/geoserver/releases/tag/2.27.7](https://github.com/geoserver/geoserver/releases/tag/2.27.7) (`x_refsource_MISC`)
- [https://github.com/geoserver/geoserver/releases/tag/2.28.6](https://github.com/geoserver/geoserver/releases/tag/2.28.6) (`x_refsource_MISC`)
- [https://github.com/geoserver/geoserver/security/advisories/GHSA-rv5g-g2r9-58rj](https://github.com/geoserver/geoserver/security/advisories/GHSA-rv5g-g2r9-58rj) (`x_refsource_CONFIRM`)
- https://www.cisa.gov/known-exploited-vulnerabilities-catalog?field_cve=CVE-2026-129243 (`government-resource`)

### Additional comment
```
Needs something for 26.05
```
## Affected packages

- `geoserver` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+geoserver+in%3Atitle))
  - 3.0.2@master
  - 2.28.4@release-26.05
  - 3.0.2@release-26.11

## Affected package maintainers

@nialov, @l0b0, @imincik, @autra, @nh2, @sikmir, @willcohen

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/596277
