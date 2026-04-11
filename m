From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Net::CIDR::Lite versions before 0.23 for Perl mishandles IPv4 mapped IPv6 addresses, which may allow IP ACL bypass
Date: Sat, 11 Apr 2026 08:50:50 +0000
Message-ID: <508878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508878
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-40199](https://nvd.nist.gov/vuln/detail/CVE-2026-40199)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1048)
- affected package maintainers: cc @stigtsp

## Description

Net::CIDR::Lite versions before 0.23 for Perl mishandles IPv4 mapped IPv6 addresses, which may allow IP ACL bypass.

_pack_ipv6() includes the sentinel byte from _pack_ipv4() when building the packed representation of IPv4 mapped addresses like ::ffff:192.168.1.1. This produces an 18 byte value instead of 17 bytes, misaligning the IPv4 part of the address.

The wrong length causes incorrect results in mask operations (bitwise AND truncates to the shorter operand) and in find() / bin_find() which use Perl string comparison (lt/gt). This can cause find() to incorrectly match or miss addresses.

Example:

  my $cidr = Net::CIDR::Lite->new("::ffff:192.168.1.0/120");
  $cidr->find("::ffff:192.168.2.0");  # incorrectly returns true

This is triggered by valid RFC 4291 IPv4 mapped addresses (::ffff:x.x.x.x).

See also CVE-2026-40198, a related issue in the same function affecting malformed IPv6 addresses.

## References

- https://github.com/stigtsp/Net-CIDR-Lite/commit/b7166b1fa17b3b14b4c795ace5b3fbf71a0bd04a.patch (`patch`)
- https://metacpan.org/release/STIGTSP/Net-CIDR-Lite-0.23/changes (`release-notes`)
- https://www.cve.org/CVERecord?id=CVE-2026-40198 (`related`)

Affected packages
- `perlPackages.NetCIDRLite` (0.22@nixos-25.11, 0.22@nixos-unstable)
- `perl5Packages.NetCIDRLite` (0.22@nixos-unstable)
- `perl538Packages.NetCIDRLite` (0.22@nixos-25.11)
- `perl540Packages.NetCIDRLite` (0.22@nixos-25.11)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/508878
