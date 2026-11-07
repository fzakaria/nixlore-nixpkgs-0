From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: HTTP::Body versions before 1.24_02 for Perl parse the trailer in quadratic time
Date: Sat, 07 Nov 2026 12:01:56 +0000
Message-ID: <584446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584446
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3403)

## [CVE-2026-121006](https://tracker.security.nixos.org/suggestions/by-id/67569) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-121006))

**HTTP::Body versions before 1.24_02 for Perl parse the trailer in quadratic time**
HTTP::Body versions before 1.24_02 for Perl parse the trailer in quadratic time.

Everything after the last chunk in the same call to add() is parsed with HTTP::Headers, which takes time quadratic in the number of fields of one name.  For example, it takes several seconds to parse 16 KiB of "a:" lines.

A remote attackercan exhause the CPU with a single request.

HTTP::Body version 1.25 limits the size and number of lines in the trailer.

### References

- https://metacpan.org/release/GETTY/HTTP-Body-1.24_02/changes (`release-notes`)
- https://github.com/libwww-perl/HTTP-Body/commit/983dd4ca3b863ab513240b02c91c3114fb299389.patch (`patch`)
- http://www.openwall.com/lists/oss-security/2026/11/06/8

## Affected packages

- `perlPackages.HTTPBody` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perlPackages.HTTPBody+in%3Atitle))
  - 1.24_01@master
  - 1.23@release-26.05
- `perl5Packages.HTTPBody` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perl5Packages.HTTPBody+in%3Atitle))
  - 1.24_01@master
  - 1.23@release-26.05

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/584446
