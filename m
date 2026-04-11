From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rembg has a Path Traversal via Custom Model Loading
Date: Sat, 11 Apr 2026 08:50:58 +0000
Message-ID: <508881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508881
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-40086](https://nvd.nist.gov/vuln/detail/CVE-2026-40086)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1051)
- affected package maintainers: cc @Defelo

## Description

Rembg is a tool to remove images background. Prior to 2.0.75, a path traversal vulnerability in the rembg HTTP server allows unauthenticated remote attackers to read arbitrary files from the server's filesystem. By sending a crafted request with a malicious model_path parameter, an attacker can force the server to attempt loading any file as an ONNX model, revealing file existence, permissions, and potentially file contents through error messages. This vulnerability is fixed in 2.0.75.

## References

- [https://github.com/danielgatis/rembg/security/advisories/GHSA-3wqj-33cg-xc48](https://github.com/danielgatis/rembg/security/advisories/GHSA-3wqj-33cg-xc48) (`x_refsource_CONFIRM`)
- [https://github.com/danielgatis/rembg/commit/7c76d3cdc5757ffbda6a76664b24cfbecdb80273](https://github.com/danielgatis/rembg/commit/7c76d3cdc5757ffbda6a76664b24cfbecdb80273) (`x_refsource_MISC`)
- [https://github.com/danielgatis/rembg/releases/tag/v2.0.75](https://github.com/danielgatis/rembg/releases/tag/v2.0.75) (`x_refsource_MISC`)

**5.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:L/I:N/A:N
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)

Affected packages
- `rembg` (2.0.67@nixos-25.11, 2.0.74@nixos-unstable)
- `pkgsRocm.rembg` (2.0.67@nixos-25.11, 2.0.74@nixos-unstable)
- `python312Packages.rembg` (2.0.67@nixos-25.11)
- `python313Packages.rembg` (2.0.67@nixos-25.11, 2.0.74@nixos-unstable)
- `python314Packages.rembg` (2.0.74@nixos-unstable)
- `pkgsRocm.python3Packages.rembg` (2.0.67@nixos-25.11, 2.0.74@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/508881
