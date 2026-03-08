From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: melange: unbounded HTTP download in `melange update-cache` can exhaust disk in CI
Date: Sun, 08 Mar 2026 03:55:04 +0000
Message-ID: <497791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497791
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-29049](https://nvd.nist.gov/vuln/detail/CVE-2026-29049)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0565)
- affected package maintainers: cc @developer-guy

## Description

melange allows users to build apk packages using declarative pipelines. In version 0.40.5 and prior, melange update-cache downloads URIs from build configs via io.Copy without any size limit or HTTP client timeout (pkg/renovate/cache/cache.go). An attacker-controlled URI in a melange config can cause unbounded disk writes, exhausting disk on the build runne. There is no known patch publicly available.

CVSS CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:L
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)

Affected packages
- `melange` (0.40.5@nixos-25.11, 0.41.1@nixos-unstable)

## Additional comment
```
NixOS Unstable: https://github.com/NixOS/nixpkgs/commit/fc16741b0fa908e009f5ca0c3b8437a9095628ab
NixOS 25.11: requires patch or backport
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/497791
