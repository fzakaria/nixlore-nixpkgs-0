From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.fpdf2: security issues < 2.8.8 (backport needed)
Date: Fri, 23 Oct 2026 11:29:50 +0000
Message-ID: <577781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577781
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3148)

## [CVE-2026-114610](https://tracker.security.nixos.org/suggestions/by-id/59994) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-114610))

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**fpdf2: Exponential SVG '<use>' expansion causes CPU and memory exhaustion in 'FPDF.image()'**
fpdf2 is a PDF creation library for Python. From 2.5.0 until 2.8.8, fpdf2's SVGObject.build_xref() passes nested SVG <use> references to GraphicsContext.add_item(), whose default clone=True deep-copy behavior copies the complete referenced graphics tree during FPDF.image() processing. Repeating references at each nesting level makes the in-memory object count and processing work grow exponentially, allowing a small user-controlled SVG to consume excessive CPU and memory, raise MemoryError, fail PDF generation jobs, and reduce or exhaust worker capacity. ResourceAccessPolicy does not prevent the issue because the references are inline and require no external resource, XML entity, local file, or permissive network setting. This issue is fixed in version 2.8.8.

### References

- [https://github.com/py-pdf/fpdf2/security/advisories/GHSA-wqw6-wpr3-45rh](https://github.com/py-pdf/fpdf2/security/advisories/GHSA-wqw6-wpr3-45rh) (`x_refsource_CONFIRM`)
- [https://github.com/py-pdf/fpdf2/pull/1889](https://github.com/py-pdf/fpdf2/pull/1889) (`x_refsource_MISC`)
- [https://github.com/py-pdf/fpdf2/commit/d7bd1061205d50da6a541dadfdb9d66beb763f2f](https://github.com/py-pdf/fpdf2/commit/d7bd1061205d50da6a541dadfdb9d66beb763f2f) (`x_refsource_MISC`)
- [https://github.com/py-pdf/fpdf2/releases/tag/2.8.8](https://github.com/py-pdf/fpdf2/releases/tag/2.8.8) (`x_refsource_MISC`)

### Additional comment
```
Needs a backport
```
## [CVE-2026-114609](https://tracker.security.nixos.org/suggestions/by-id/60075) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-114609))

**5.8 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:C/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**fpdf2 implicitly loads external URLs and local image paths when rendering attacker-controlled content**
fpdf2 is a PDF creation library for Python. Prior to 2.8.8, fpdf2's shared image loader automatically dereferences attacker-controlled HTTP(S) URLs and raw local paths supplied through FPDF.image(), FPDF.write_html() HTML <img src> values, SVG <image href> or xlink:href values, and template image fields. This can cause outbound requests to attacker-selected internal or external services and local file open attempts, although local content is exposed only when it is a valid supported image or SVG resource. file:// URLs are not specially handled, so the local-path case requires a raw filesystem path. This issue is fixed in version 2.8.8.

### References

- [https://github.com/py-pdf/fpdf2/security/advisories/GHSA-rw7v-4hrq-x6r9](https://github.com/py-pdf/fpdf2/security/advisories/GHSA-rw7v-4hrq-x6r9) (`x_refsource_CONFIRM`)
- [https://github.com/py-pdf/fpdf2/pull/1824](https://github.com/py-pdf/fpdf2/pull/1824) (`x_refsource_MISC`)
- [https://github.com/py-pdf/fpdf2/pull/1857](https://github.com/py-pdf/fpdf2/pull/1857) (`x_refsource_MISC`)
- [https://github.com/py-pdf/fpdf2/commit/0d27190a8c907e02ebe9cd881471a14d0622b432](https://github.com/py-pdf/fpdf2/commit/0d27190a8c907e02ebe9cd881471a14d0622b432) (`x_refsource_MISC`)
- [https://github.com/py-pdf/fpdf2/commit/6e23f610b7946e96e9a5dd0535dcbfbe7ac1397d](https://github.com/py-pdf/fpdf2/commit/6e23f610b7946e96e9a5dd0535dcbfbe7ac1397d) (`x_refsource_MISC`)
- [https://github.com/py-pdf/fpdf2/releases/tag/2.8.8](https://github.com/py-pdf/fpdf2/releases/tag/2.8.8) (`x_refsource_MISC`)

### Additional comment
```
Needs a backport
```
## Affected packages

- `python313Packages.fpdf2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.fpdf2+in%3Atitle+-%3E+in%3Atitle))
  - 2.8.9@master
  - 2.8.5@release-26.05
- `python314Packages.fpdf2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.fpdf2+in%3Atitle+-%3E+in%3Atitle))
  - 2.8.9@master
  - 2.8.5@release-26.05

## Affected package maintainers

@jfvillablanca

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/577781
