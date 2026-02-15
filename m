From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libjxl: Out-of-bounds write in grayscale color transformation when using LCMS2
Date: Sun, 15 Feb 2026 14:04:10 +0000
Message-ID: <490674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490674
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-1837](https://nvd.nist.gov/vuln/detail/CVE-2026-1837)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0235)
- affected package maintainers: cc @nh2

## Description

A specially-crafted file can cause libjxl's decoder to write pixel data to uninitialized unallocated memory. Soon after that data from another uninitialized unallocated region is copied to pixel data.

This can be done by requesting color transformation of grayscale images to another grayscale color space. Buffers allocated for 1-float-per-pixel are used as if they are allocated for 3-float-per-pixel. That happens only if LCMS2 is used as CMS engine. There is another CMS engine available (selected by build flags).

Affected packages
- `libjxl` (0.11.1@nixos-25.11, 0.11.1@nixos-unstable)

## Additional comment
```
Upstream issue: https://github.com/libjxl/libjxl/issues/4549
Upstream patch: https://github.com/libjxl/libjxl/commit/aa66d5b12322f6c326aa7a826db9451170956fa0
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/490674
