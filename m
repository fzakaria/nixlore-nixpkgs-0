From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Grav: Sensitive Information Disclosure via Accounts Service Bypass
Date: Tue, 12 May 2026 11:45:47 +0000
Message-ID: <519365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519365
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-42610](https://nvd.nist.gov/vuln/detail/CVE-2026-42610)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1506)
- affected package maintainers: cc @rycee

## Description

Grav is a file-based Web platform. Prior to 2.0.0-beta.2, a low-privileged user (EX: Content Editor with only pages.update permissions) can bypass the existing Twig sandbox restrictions by utilizing the grav['accounts'] service. Attacker can programmatically load administrative user objects and extract sensitive data, including Bcrypt password hashes and the security salt. This vulnerability is fixed in 2.0.0-beta.2.

## References

- [https://github.com/getgrav/grav/security/advisories/GHSA-3f29-pqwf-v4j4](https://github.com/getgrav/grav/security/advisories/GHSA-3f29-pqwf-v4j4) (`x_refsource_CONFIRM`, `exploit`)
- [https://github.com/getgrav/grav/commit/c66dfeb5ff679a1667678c6335eb9ff3255dfc47](https://github.com/getgrav/grav/commit/c66dfeb5ff679a1667678c6335eb9ff3255dfc47) (`x_refsource_MISC`)

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

Affected packages
- `grav` (1.7.50.3@nixos-25.11, 1.7.50.3@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/519365
