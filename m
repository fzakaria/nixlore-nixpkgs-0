From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unstructured: Stored XSS via unescaped HTML generation
Date: Thu, 15 Oct 2026 07:00:53 +0000
Message-ID: <574291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574291
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3022)

## [CVE-2026-104250](https://tracker.security.nixos.org/suggestions/by-id/52329) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-104250))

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

**unstructured: Stored XSS via unescaped HTML generation**
The unstructured library provides open-source components for ingesting and pre-processing images and text documents, such as PDFs, HTML, Word docs, and many more. Prior to 0.24.1, partition_html(html_parser_version="v2") and the VLM partitioner can preserve untrusted document tags, attributes, text, and link targets in metadata.text_as_html, while elements_to_html() emits the result as an HTML document. The to_html() path in unstructured/documents/ontology.py does not escape output or reject unsafe URL schemes, allowing event-handler attributes, attribute breakout markup, and javascript: links to survive parsing. When the generated HTML or text_as_html is rendered in a browser, attacker-controlled script can execute in the viewer's origin, including in document-ingestion workflows where a privileged reviewer opens submitted content. This issue is fixed in version 0.24.1.

### References

- [https://github.com/Unstructured-IO/unstructured/security/advisories/GHSA-v5mq-3xhg-98m9](https://github.com/Unstructured-IO/unstructured/security/advisories/GHSA-v5mq-3xhg-98m9) (`x_refsource_CONFIRM`)
- [https://github.com/Unstructured-IO/unstructured/pull/4394](https://github.com/Unstructured-IO/unstructured/pull/4394) (`x_refsource_MISC`)
- [https://github.com/Unstructured-IO/unstructured/commit/cda16b3f2170019be9c6ea5635946fb3eaa2d66f](https://github.com/Unstructured-IO/unstructured/commit/cda16b3f2170019be9c6ea5635946fb3eaa2d66f) (`x_refsource_MISC`)
- [https://github.com/Unstructured-IO/unstructured/releases/tag/0.24.1](https://github.com/Unstructured-IO/unstructured/releases/tag/0.24.1) (`x_refsource_MISC`)

## Affected packages

- `python313Packages.unstructured` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.unstructured+in%3Atitle+-%3E+in%3Atitle))
  - 0.18.31@master
  - 0.17.2@release-25.05
  - 0.18.20@release-25.11
  - 0.18.28@release-26.05
- `python314Packages.unstructured` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.unstructured+in%3Atitle+-%3E+in%3Atitle))
  - 0.18.31@master
  - 0.18.28@release-26.05

## Affected package maintainers

@happysalada

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/574291
