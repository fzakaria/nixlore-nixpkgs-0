From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pyLoad has Improper Neutralization of Special Elements used in an OS Command
Date: Wed, 08 Apr 2026 12:22:52 +0000
Message-ID: <507934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507934
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-35463](https://nvd.nist.gov/vuln/detail/CVE-2026-35463)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1013)
- affected package maintainers: cc @ruby0b

## Description

pyLoad is a free and open-source download manager written in Python. In 0.5.0b3.dev96 and earlier, the ADMIN_ONLY_OPTIONS protection mechanism restricts security-critical configuration values (reconnect scripts, SSL certs, proxy credentials) to admin-only access. However, this protection is only applied to core config options, not to plugin config options. The AntiVirus plugin stores an executable path (avfile) in its config, which is passed directly to subprocess.Popen(). A non-admin user with SETTINGS permission can change this path to achieve remote code execution.

## References

- [https://github.com/pyload/pyload/security/advisories/GHSA-w48f-wwwf-f5fr](https://github.com/pyload/pyload/security/advisories/GHSA-w48f-wwwf-f5fr) (`x_refsource_CONFIRM`)
- [https://github.com/pyload/pyload/commit/c4cf995a2803bdbe388addfc2b0f323277efc0e1](https://github.com/pyload/pyload/commit/c4cf995a2803bdbe388addfc2b0f323277efc0e1) (`x_refsource_MISC`)

**8.8 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:H/A:H
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)

Affected packages
- `pyload-ng` (0.5.0b3.dev88@nixos-25.11, 0.5.0b3.dev88@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/507934
