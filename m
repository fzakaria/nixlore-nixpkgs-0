From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Archive::Tar versions before 3.08 for Perl extract symlinks with attacker controlled targets outside the extraction directory
Date: Wed, 27 May 2026 10:05:23 +0000
Message-ID: <524782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524782
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-42496](https://nvd.nist.gov/vuln/detail/CVE-2026-42496)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1729)

## Description

Archive::Tar versions before 3.08 for Perl extract symlinks with attacker controlled targets outside the extraction directory.

_make_special_file() passes the tar header's linkname to symlink() without validating it against absolute paths or .. segments. The secure-extract mode check that guards regular file extraction does not cover the symlink target.

A subsequent open through the extracted name reads or writes the attacker chosen path.

## References

- https://github.com/jib/archive-tar-new/commit/17c873492a05eddc0de18c1485e0b2cccd5a9158.patch (`patch`)
- https://metacpan.org/release/BINGOS/Archive-Tar-3.08/changes (`release-notes`)
- https://www.cve.org/CVERecord?id=CVE-2026-42497 (`related`)

Affected packages
- `perlPackages.ArchiveTar` (3.02@nixos-25.11, 3.02@nixos-unstable)
- `perl5Packages.ArchiveTar` (3.02@nixos-unstable)
- `perl538Packages.ArchiveTar` (3.02@nixos-25.11)
- `perl540Packages.ArchiveTar` (3.02@nixos-25.11)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/524782
