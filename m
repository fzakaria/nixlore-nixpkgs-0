From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: BentoML has an Arbitrary File Write via Symlink Path Traversal in Tar Extraction
Date: Wed, 04 Mar 2026 19:01:18 +0000
Message-ID: <496646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496646
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-27905](https://nvd.nist.gov/vuln/detail/CVE-2026-27905)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0509)
- affected package maintainers: cc @happysalada, @natsukium

## Description

BentoML is a Python library for building online serving systems optimized for AI apps and model inference. Prior to 1.4.36, the safe_extract_tarfile() function validates that each tar member's path is within the destination directory, but for symlink members it only validates the symlink's own path, not the symlink's target. An attacker can create a malicious bento/model tar file containing a symlink pointing outside the extraction directory, followed by a regular file that writes through the symlink, achieving arbitrary file write on the host filesystem. This vulnerability is fixed in 1.4.36.

Affected packages
- `python312Packages.bentoml` (1.4.29@nixos-25.11)
- `python313Packages.bentoml` (1.4.29@nixos-25.11, 1.4.33@nixos-unstable)

## Additional comment
```
https://github.com/bentoml/BentoML/commit/4e0eb007765ac04c7924220d643f264715cc9670
https://github.com/bentoml/BentoML/security/advisories/GHSA-m6w7-qv66-g3mf
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/496646
