From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Imager versions before 1.033 for Perl treat unsigned EXIF IFD entry counts as signed
Date: Thu, 09 Jul 2026 09:18:30 +0000
Message-ID: <539897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539897
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2120)

## [CVE-2026-14454](https://nvd.nist.gov/vuln/detail/CVE-2026-14454)

**Imager versions before 1.033 for Perl treat unsigned EXIF IFD entry counts as signed**
Imager versions before 1.033 for Perl treat unsigned EXIF IFD entry counts as signed.

Imager mishandled large EXIF IFD entry count values, treating them as negative numbers.  This could lead to an attempt to allocate a block nearly the size of the address space, which fails and kills the process.

An attacker could craft an image with EXIF data that terminates a worker process.

### References

- https://metacpan.org/release/TONYC/Imager-1.033/changes (`release-notes`)
- https://github.com/tonycoz/imager/commit/06f01a5d0fd591259aeba589370d6888384a6b6d.patch (`patch`)
- http://www.openwall.com/lists/oss-security/2026/07/08/6

### Affected packages

- `perlPackages.Imager` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perlPackages.Imager+in%3Atitle+-%3E+in%3Atitle))
  - 1.031@nixos-26.05
  - 1.031@nixos-unstable
- `perl5Packages.Imager` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perl5Packages.Imager+in%3Atitle+-%3E+in%3Atitle))
  - 1.031@nixos-26.05
  - 1.031@nixos-unstable

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/539897
