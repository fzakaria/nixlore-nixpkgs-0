From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: FreeRDP has heap-use-after-free in xf_AppUpdateWindowFromSurface (stale XImage)
Date: Fri, 27 Feb 2026 11:33:53 +0000
Message-ID: <494705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494705
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-25955](https://nvd.nist.gov/vuln/detail/CVE-2026-25955)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0367)
- affected package maintainers: cc @peterhoeg

## Description

FreeRDP is a free implementation of the Remote Desktop Protocol. Prior to version 3.23.0, `xf_AppUpdateWindowFromSurface` reuses a cached `XImage` whose `data` pointer references a freed RDPGFX surface buffer, because `gdi_DeleteSurface` frees `surface->data` without invalidating the `appWindow->image` that aliases it. Version 3.23.0 fixes the issue.

Affected packages
- `freerdp` (3.22.0@nixos-25.11, 3.22.0@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/FreeRDP/FreeRDP/security/advisories/GHSA-4g54-x8v7-559x
Upstream patch: https://github.com/FreeRDP/FreeRDP/commit/169d358734509e82663a0d6a0085ae726d439d8e
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/494705
