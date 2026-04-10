From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kestra: Remote Code Execution via SQL Injection
Date: Fri, 10 Apr 2026 15:44:20 +0000
Message-ID: <508655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508655
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-34612](https://nvd.nist.gov/vuln/detail/CVE-2026-34612)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1037)
- affected package maintainers: cc @DataHearth

## Description

Kestra is an open-source, event-driven orchestration platform. Prior to version 1.3.7, Kestra (default docker-compose deployment) contains a SQL Injection vulnerability that leads to Remote Code Execution (RCE) in the following endpoint "GET /api/v1/main/flows/search". Once a user is authenticated, simply visiting a crafted link is enough to trigger the vulnerability. The injected payload is executed by PostgreSQL using COPY ... TO PROGRAM ..., which in turn runs arbitrary OS commands on the host. This issue has been patched in version 1.3.7.

## References

- [https://github.com/kestra-io/kestra/security/advisories/GHSA-365w-2m69-mp9x](https://github.com/kestra-io/kestra/security/advisories/GHSA-365w-2m69-mp9x) (`x_refsource_CONFIRM`)
- [https://github.com/kestra-io/kestra/commit/3926762795df8ad3e03924b370c51832ed3a21d3](https://github.com/kestra-io/kestra/commit/3926762795df8ad3e03924b370c51832ed3a21d3) (`x_refsource_MISC`)
- [https://github.com/kestra-io/kestra/releases/tag/v1.3.7](https://github.com/kestra-io/kestra/releases/tag/v1.3.7) (`x_refsource_MISC`)

**10.0 CRITICAL** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:C/C:H/I:H/A:H
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)

Affected packages
- `python312Packages.kestra` (1.1.0@nixos-25.11)
- `python313Packages.kestra` (1.1.0@nixos-25.11, 1.2.0@nixos-unstable)
- `python314Packages.kestra` (1.2.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/508655
