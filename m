From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: WeasyPrint restrictive URL fetcher bypass allows local file read and SSRF
Date: Tue, 15 Sep 2026 07:07:53 +0000
Message-ID: <563482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563482
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org//issues/NIXPKGS-2026-2583)

## [CVE-2026-55073](https://nvd.nist.gov/vuln/detail/CVE-2026-55073)

**6.2 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:N/S:U/C:H/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**WeasyPrint restrictive URL fetcher bypass allows local file read and SSRF**
WeasyPrint helps web developers to create PDF documents. Prior to 70.0, server-side applications that configure a restrictive url_fetcher and pass attacker-influenced values to HTML.write_pdf() can have the restriction bypassed through the xmp_metadata or stylesheets options. In weasyprint/pdf/init.py, xmp_metadata calls select_source() without the document url_fetcher, allowing an accessible local file to be read and embedded verbatim in the output PDF. In weasyprint/document.py, stylesheets constructs CSS() without the document url_fetcher, allowing local or internal resource loading and propagating the permissive fetcher through nested CSS imports and url() references. The stylesheets channel applies fetched resources but does not by itself disclose stylesheet comments verbatim. This issue is fixed in version 70.0.

### References

- [https://github.com/Kozea/WeasyPrint/security/advisories/GHSA-jf6q-chmf-3h3v](https://github.com/Kozea/WeasyPrint/security/advisories/GHSA-jf6q-chmf-3h3v) (`x_refsource_CONFIRM`)
- [https://github.com/Kozea/WeasyPrint/commit/289e278439b017cd9263b4cd4727026987f86443](https://github.com/Kozea/WeasyPrint/commit/289e278439b017cd9263b4cd4727026987f86443) (`x_refsource_MISC`)
- [https://github.com/Kozea/WeasyPrint/releases/tag/v70.0](https://github.com/Kozea/WeasyPrint/releases/tag/v70.0) (`x_refsource_MISC`)

### Affected packages

- `python313Packages.weasyprint` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.weasyprint+in%3Atitle+-%3E+in%3Atitle))
  - 68.1-unstable-2026-05-18@nixos-26.05
  - 68.1-unstable-2026-05-18@nixos-unstable
- `python314Packages.weasyprint` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.weasyprint+in%3Atitle+-%3E+in%3Atitle))
  - 68.1-unstable-2026-05-18@nixos-26.05
  - 68.1-unstable-2026-05-18@nixos-unstable
Affected package maintainers: cc @friedow, @DutchGerman

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/563482
