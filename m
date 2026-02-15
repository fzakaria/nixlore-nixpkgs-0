From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libjxl: Uninitialized memory read in decoder due to incorrect optimization in patch handling
Date: Sun, 15 Feb 2026 14:04:12 +0000
Message-ID: <490675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490675
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2025-12474](https://nvd.nist.gov/vuln/detail/CVE-2025-12474)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0236)
- affected package maintainers: cc @nh2

## Description

A specially-crafted file can cause libjxl's decoder to read pixel data from uninitialized (but allocated) memory.

This can be done by causing the decoder to reference an outside-image-bound area in a subsequent patches. An incorrect optimization causes the decoder to omit populating those areas.

Affected packages
- `libjxl` (0.11.1@nixos-25.11, 0.11.1@nixos-unstable)

## Additional comment
```
Upstream issue: https://github.com/libjxl/libjxl/pull/4495
Upstream patch: https://github.com/libjxl/libjxl/commit/4523cf652f568f1fbb57bf9a10ae3caae785cd9f
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/490675
