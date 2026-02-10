From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: FreeRDP has a heap-use-after-free in ainput_send_input_event
Date: Tue, 10 Feb 2026 07:48:21 +0000
Message-ID: <488983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488983
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-24683](https://nvd.nist.gov/vuln/detail/CVE-2026-24683)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0200)
- affected package maintainers: cc @peterhoeg

## Description

FreeRDP is a free implementation of the Remote Desktop Protocol. ainput_send_input_event caches channel_callback in a local variable and later uses it without synchronization; a concurrent channel close can free or reinitialize the callback, leading to a use after free. Prior to 3.22.0, This vulnerability is fixed in 3.22.0.

Affected packages
- `freerdp` (3.21.0@nixos-25.11, 3.21.0@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/FreeRDP/FreeRDP/security/advisories/GHSA-45pf-68pj-fg8q
Release notes: https://www.freerdp.com/2026/01/28/3_22_0-release
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/488983
