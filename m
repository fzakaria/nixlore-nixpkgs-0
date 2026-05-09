From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Incus: Unbounded YAML Metadata Decode via Parsing
Date: Sat, 09 May 2026 10:10:34 +0000
Message-ID: <518342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518342
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-41648](https://nvd.nist.gov/vuln/detail/CVE-2026-41648)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1442)
- affected package maintainers: cc @adamcstephens, @aanderse, @herbetom, @megheaiulian

## Description

Incus is a system container and virtual machine manager. Prior to version 7.0.0, user provided image and backup tarballs would be unpacked and YAML files parsed without any size restrictions. This was making it easy for an authenticated user to provide a crafted image or backup tarball that when parsed by Incus would lead to a very large YAML document being loaded into memory, potentially causing the entire server to run out of memory. This issue has been patched in version 7.0.0.

## References

- [https://github.com/lxc/incus/security/advisories/GHSA-67wx-r9xr-x75x](https://github.com/lxc/incus/security/advisories/GHSA-67wx-r9xr-x75x) (`x_refsource_CONFIRM`, `exploit`)
- [https://github.com/lxc/incus/releases/tag/v7.0.0](https://github.com/lxc/incus/releases/tag/v7.0.0) (`x_refsource_MISC`)

Affected packages
- `incus` (6.23.0@nixos-25.11, 6.23.0@nixos-unstable)
- `incus-lts` (6.0.6-unstable-2026-03-27@nixos-25.11, 6.0.6-unstable-2026-03-27@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/518342
