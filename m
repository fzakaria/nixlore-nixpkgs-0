From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GeoServer: Unauthenticated WFS GetFeatureById XML injection
Date: Tue, 01 Dec 2026 20:55:46 +0000
Message-ID: <596276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596276
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3757)

## [CVE-2026-120705](https://tracker.security.nixos.org/suggestions/by-id/81710) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-120705))

**8.6 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:C/C:H/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**GeoServer: Unauthenticated WFS GetFeatureById XML injection**
GeoServer is an open source server that allows users to share and edit geospatial data. Prior to "org.geoserver:gs-wfs-core" versions 2.27.7, 2.28.6, and 3.0.2 and prior to "org.geotools:gt-metadata" versions 33.7, 34.6, and 35.2, GeoServer exposes the built-in WFS 2.0 stored query urn:ogc:def:query:OGC-WFS::GetFeatureById through the public GetFeature operation. The stored query substituted the caller's ID parameter into an XML template without escaping, then parsed the result without GeoServer's entity resolver. An unauthenticated caller could inject XML, including an xi:include, into the query. This issue has been patched in "org.geoserver:gs-wfs-core" versions 2.27.7, 2.28.6, and 3.0.2 and "org.geotools:gt-metadata" versions 33.7, 34.6, and 35.2.

### References

- [https://github.com/geoserver/geoserver/pull/9928](https://github.com/geoserver/geoserver/pull/9928) (`x_refsource_MISC`)
- [https://osgeo-org.atlassian.net/jira/browse/GEOT-7938](https://osgeo-org.atlassian.net/jira/browse/GEOT-7938) (`x_refsource_MISC`)
- [https://osgeo-org.atlassian.net/jira/browse/GEOS-12199](https://osgeo-org.atlassian.net/jira/browse/GEOS-12199) (`x_refsource_MISC`)
- [https://github.com/geoserver/geoserver/releases/tag/3.0.2](https://github.com/geoserver/geoserver/releases/tag/3.0.2) (`x_refsource_MISC`)
- [https://github.com/geoserver/geoserver/releases/tag/2.27.7](https://github.com/geoserver/geoserver/releases/tag/2.27.7) (`x_refsource_MISC`)
- [https://github.com/geoserver/geoserver/releases/tag/2.28.6](https://github.com/geoserver/geoserver/releases/tag/2.28.6) (`x_refsource_MISC`)
- [https://github.com/geoserver/geoserver/security/advisories/GHSA-39mw-5chv-jh47](https://github.com/geoserver/geoserver/security/advisories/GHSA-39mw-5chv-jh47) (`x_refsource_CONFIRM`)
- https://www.cisa.gov/known-exploited-vulnerabilities-catalog?field_cve=CVE-2026-120705 (`government-resource`)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/596276
