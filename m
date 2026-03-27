From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gimp: gimp: application crash (dos) via crafted psd file due to heap-buffer-overflow
Date: Fri, 27 Mar 2026 11:34:09 +0000
Message-ID: <504028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504028
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-2239](https://nvd.nist.gov/vuln/detail/CVE-2026-2239)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0777)
- affected package maintainers: cc @jtojnar

## Description

A flaw was found in GIMP. Heap-buffer-overflow vulnerability exists in the fread_pascal_string function when processing a specially crafted PSD (Photoshop Document) file. This occurs because the buffer allocated for a Pascal string is not properly null-terminated, leading to an out-of-bounds read when strlen() is subsequently called. Successfully exploiting this vulnerability can cause the application to crash, resulting in an application level Denial of Service.

**2.8 LOW** | CVSS:3.1/AV:L/AC:L/PR:L/UI:R/S:U/C:N/I:N/A:L
- CVSS version: 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)

Affected packages
- `gimp` (3.0.4@nixos-25.11, 3.0.8@nixos-unstable)
- `gimp2` (2.10.38@nixos-25.11, 2.10.38@nixos-unstable)
- `gimp3` (3.0.4@nixos-25.11, 3.0.8@nixos-unstable)

## Additional comment
```
Upstream issue: https://gitlab.gnome.org/GNOME/gimp/-/issues/15812
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/504028
