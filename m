From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nbconvert has an Arbitrary File Read via Path Traversal in HTMLExporter Image Embedding
Date: Wed, 22 Apr 2026 14:51:29 +0000
Message-ID: <512414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512414
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-39378](https://nvd.nist.gov/vuln/detail/CVE-2026-39378)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1211)
- affected package maintainers: cc @natsukium, @thomasjm, @GaetanLepage

## Description

The nbconvert tool, jupyter nbconvert, converts Jupyter notebooks to various other formats via Jinja templates. In versions 6.5 through 7.17.0, when `HTMLExporter.embed_images=True`, nbconvert's markdown renderer allows arbitrary file read via path traversal in image references. A malicious notebook can exfiltrate sensitive files from the conversion host by embedding them as base64 data URIs in the output HTML. nbconvert 7.17.1 contains a fix. As a workaround, do not enable `HTMLExporter.embed_images`; it is not enabled by default.

## References

- [https://github.com/jupyter/nbconvert/security/advisories/GHSA-7jqv-fw35-gmx9](https://github.com/jupyter/nbconvert/security/advisories/GHSA-7jqv-fw35-gmx9) (`x_refsource_CONFIRM`)

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:U/C:H/I:N/A:N
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)

Affected packages
- `python312Packages.nbconvert` (7.16.6@nixos-25.11)
- `python313Packages.nbconvert` (7.16.6@nixos-25.11, 7.16.6@nixos-unstable)
- `python314Packages.nbconvert` (7.16.6@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/512414
