From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: psd-tools: Compression module has unguarded zlib decompression, missing dimension validation, and hardening gaps
Date: Fri, 27 Feb 2026 11:41:38 +0000
Message-ID: <494748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494748
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-27809](https://nvd.nist.gov/vuln/detail/CVE-2026-27809)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0406)
- affected package maintainers: cc @onny

## Description

psd-tools is a Python package for working with Adobe Photoshop PSD files. Prior to version 1.12.2, when a PSD file contains malformed RLE-compressed image data (e.g. a literal run that extends past the expected row size), decode_rle() raises ValueError which propagated all the way to the user, crashing psd.composite() and psd-tools export. decompress() already had a fallback that replaces failed channels with black pixels when result is None, but it never triggered because the ValueError from decode_rle() was not caught. The fix in version 1.12.2 wraps the decode_rle() call in a try/except so the existing fallback handles the error gracefully.

Affected packages
- `python312Packages.psd-tools` (1.10.13@nixos-25.11)
- `python313Packages.psd-tools` (1.10.13@nixos-25.11, 1.12.1@nixos-unstable)
- `python314Packages.psd-tools` (1.12.1@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/psd-tools/psd-tools/security/advisories/GHSA-24p2-j2jr-386w
Upstream patch: https://github.com/psd-tools/psd-tools/commit/6c0a78f195b5942757886a1863793fd5946c1fb1
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/494748
