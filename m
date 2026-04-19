From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dolibarr: OS Command Injection (RCE) via MAIN_ODT_AS_PDF configuration
Date: Sun, 19 Apr 2026 15:20:41 +0000
Message-ID: <511423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511423
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-23500](https://nvd.nist.gov/vuln/detail/CVE-2026-23500)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1156)
- affected package maintainers: cc @GaetanLepage

## Description

Dolibarr is an enterprise resource planning (ERP) and customer relationship management (CRM) software package. In versions prior to 23.0.0 , the ODT to PDF conversion process in odf.php concatenates the MAIN_ODT_AS_PDF configuration constant directly into a shell command passed to exec() without sanitization. An authenticated administrator can inject arbitrary OS commands via this constant using command separators, achieving remote code execution as the web server user when any ODT template is generated. This issue has been fixed in version 23.0.0.

## References

- [https://github.com/Dolibarr/dolibarr/security/advisories/GHSA-w5j3-8fcr-h87w](https://github.com/Dolibarr/dolibarr/security/advisories/GHSA-w5j3-8fcr-h87w) (`x_refsource_CONFIRM`)

Affected packages
- `dolibarr` (22.0.4@nixos-25.11, 23.0.2@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/511423
