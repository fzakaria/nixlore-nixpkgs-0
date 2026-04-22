From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Glances Vulnerable to Cross-Origin Information Disclosure via Unauthenticated REST API (/api/4) due to Permissive CORS
Date: Wed, 22 Apr 2026 14:52:03 +0000
Message-ID: <512426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512426
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-34839](https://nvd.nist.gov/vuln/detail/CVE-2026-34839)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1222)
- affected package maintainers: cc @k0ral, @MiniHarinn

## Description

Glances is an open-source system cross-platform monitoring tool. Prior to version 4.5.4, the Glances web server exposes a REST API (`/api/4/*`) that is accessible without authentication and allows cross-origin requests from any origin due to a permissive CORS policy (`Access-Control-Allow-Origin: *`). This allows a malicious website to read sensitive system information from a running Glances instance in the victim’s browser, leading to cross-origin data exfiltration. While a previous advisory exists for XML-RPC CORS issues, this report demonstrates that the REST API (`/api/4/*`) is also affected and exposes significantly more sensitive data. Version 4.5.4 patches the issue.

## References

- [https://github.com/nicolargo/glances/security/advisories/GHSA-gfc2-9qmw-w7vh](https://github.com/nicolargo/glances/security/advisories/GHSA-gfc2-9qmw-w7vh) (`x_refsource_CONFIRM`)
- [https://github.com/nicolargo/glances/commit/fdfb977b1d91b5e410bc06c4e19f8bedb0005ce9](https://github.com/nicolargo/glances/commit/fdfb977b1d91b5e410bc06c4e19f8bedb0005ce9) (`x_refsource_MISC`)

Affected packages
- `glances` (4.3.3@nixos-25.11, 4.5.3.2@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/512426
