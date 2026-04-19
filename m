From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zrok allows unauthenticated DoS via unbounded memory allocation in striped session cookie parsing
Date: Sun, 19 Apr 2026 15:14:51 +0000
Message-ID: <511420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511420
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-40303](https://nvd.nist.gov/vuln/detail/CVE-2026-40303)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1155)

## Description

zrok is software for sharing web services, files, and network resources. Prior to version 2.0.1, endpoints.GetSessionCookie parses an attacker-supplied cookie chunk count and calls make([]string, count) with no upper bound before any token validation occurs. The function is reached on every request to an OAuth-protected proxy share, allowing an unauthenticated remote attacker to trigger gigabyte-scale heap allocations per request, leading to process-level OOM termination or repeated goroutine panics. Both publicProxy and dynamicProxy are affected. Version 2.0.1 patches the issue.

## References

- [https://github.com/openziti/zrok/security/advisories/GHSA-cpf9-ph2j-ccr9](https://github.com/openziti/zrok/security/advisories/GHSA-cpf9-ph2j-ccr9) (`x_refsource_CONFIRM`)

**7.5 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)

Affected packages
- `zrok` (1.0.4@nixos-25.11, 2.0.1@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/511420
