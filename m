From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gotenberg: SSRF via LibreOffice document processing
Date: Wed, 15 Jul 2026 07:08:41 +0000
Message-ID: <542122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542122
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2159)

## [CVE-2026-55229](https://nvd.nist.gov/vuln/detail/CVE-2026-55229)

**7.5 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Gotenberg: SSRF via LibreOffice document processing**
Gotenberg is a Docker-powered stateless API for PDF files. Prior to 8.34.0, Gotenberg's /forms/libreoffice/convert endpoint allows a specially crafted document to cause LibreOffice to automatically retrieve external HTTP(S) resources and local file resources during document conversion, enabling blind SSRF and limited local file disclosure via linked image resource loading. This issue is fixed in version 8.34.0.

### References

- [https://github.com/gotenberg/gotenberg/security/advisories/GHSA-2mrg-35hw-x3x9](https://github.com/gotenberg/gotenberg/security/advisories/GHSA-2mrg-35hw-x3x9) (`x_refsource_CONFIRM`)
- [https://github.com/gotenberg/gotenberg/commit/98fc40347885ad510a311b990a73397c6d4143db](https://github.com/gotenberg/gotenberg/commit/98fc40347885ad510a311b990a73397c6d4143db) (`x_refsource_MISC`)
- [https://github.com/gotenberg/gotenberg/releases/tag/v8.34.0](https://github.com/gotenberg/gotenberg/releases/tag/v8.34.0) (`x_refsource_MISC`)

### Affected packages

- `gotenberg` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gotenberg+in%3Atitle+-%3E+in%3Atitle))
  - 8.32.0@nixos-26.05
  - 8.33.0@nixos-unstable
Affected package maintainers: cc @MiniHarinn

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/542122
