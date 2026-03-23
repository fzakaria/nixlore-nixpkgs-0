From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pydicom: Path traversal in FileSet/DICOMDIR ReferencedFileID allows file access outside the File-set root
Date: Mon, 23 Mar 2026 12:54:21 +0000
Message-ID: <502600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502600
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-32711](https://nvd.nist.gov/vuln/detail/CVE-2026-32711)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0709)
- affected package maintainers: cc @bcdarwin

## Description

pydicom is a pure Python package for working with DICOM files. Versions 2.0.0-rc.1 through 3.0.1 are vulnerable to Path Traversal through a maliciously crafted DICOMDIR ReferencedFileID when it is set to a path outside the File-set root. pydicom resolves the path only to confirm that it exists, but does not verify that the resolved path remains under the File-set root. Subsequent public FileSet operations such as copy(), write(), and remove()+write(use_existing=True) use that unchecked path in file I/O operations. This allows arbitrary file read/copy and, in some flows, move/delete outside the File-set root. This issue has been fixed in version 3.0.2.

**7.8 HIGH** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:H/I:H/A:H
- CVSS version: 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)

Affected packages
- `python312Packages.pydicom` (3.0.1@nixos-25.11)
- `python313Packages.pydicom` (3.0.1@nixos-25.11, 3.0.1@nixos-unstable)
- `python314Packages.pydicom` (3.0.1@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/pydicom/pydicom/security/advisories/GHSA-v856-2rf8-9f28
Upstream patch: https://github.com/pydicom/pydicom/commit/6414f01a053dff925578799f5a7208d2ae585e82
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/502600
