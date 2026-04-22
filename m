From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nbconvert has an Arbitrary File Write via Path Traversal in Cell Attachment Filenames
Date: Wed, 22 Apr 2026 14:51:53 +0000
Message-ID: <512421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512421
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-39377](https://nvd.nist.gov/vuln/detail/CVE-2026-39377)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1218)
- affected package maintainers: cc @natsukium, @thomasjm, @GaetanLepage

## Description

The nbconvert tool, jupyter nbconvert, converts Jupyter notebooks to various other formats via Jinja templates. Versions 6.5 through 7.17.0 allow arbitrary file writes to locations outside the intended output directory when processing notebooks containing crafted cell attachment filenames. The `ExtractAttachmentsPreprocessor` passes attachment filenames directly to the filesystem without sanitization, enabling path traversal attacks. This vulnerability provides complete control over both the destination path and file extension. Version 7.17.1 contains a patch.

## References

- [https://github.com/jupyter/nbconvert/security/advisories/GHSA-4c99-qj7h-p3vg](https://github.com/jupyter/nbconvert/security/advisories/GHSA-4c99-qj7h-p3vg) (`x_refsource_CONFIRM`)

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:U/C:N/I:H/A:N
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): None (N)

Affected packages
- `python312Packages.nbconvert` (7.16.6@nixos-25.11)
- `python313Packages.nbconvert` (7.16.6@nixos-25.11, 7.16.6@nixos-unstable)
- `python314Packages.nbconvert` (7.16.6@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/512421
