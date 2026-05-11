From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Net::CIDR::Lite versions before 0.24 for Perl does not properly validate IP address and CIDR mask inputs, which may allow IP ACL bypass
Date: Mon, 11 May 2026 17:42:41 +0000
Message-ID: <519087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519087
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-45190](https://nvd.nist.gov/vuln/detail/CVE-2026-45190)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1472)

## Description

Net::CIDR::Lite versions before 0.24 for Perl does not properly validate IP address and CIDR mask inputs, which may allow IP ACL bypass.

Inputs containing a trailing newline or non-ASCII digit characters pass the validators but are then re-encoded by the parser to a different address than the input string spelled. find() and bin_find() can match or miss addresses as a result.

Example:

  my $cidr = Net::CIDR::Lite->new();
  $cidr->add("::1\n/128");
  $cidr->find("::1a");  # incorrectly returns true

See also CVE-2026-45191.

## References

- https://github.com/stigtsp/Net-CIDR-Lite/commit/ca9542adec87110556601d7ce48381ea8d13e692.patch (`patch`)
- https://metacpan.org/release/STIGTSP/Net-CIDR-Lite-0.24/changes (`release-notes`)
- https://www.cve.org/CVERecord?id=CVE-2026-45191 (`related`)

Affected packages
- `perlPackages.NetCIDRLite` (0.23@nixos-25.11, 0.23@nixos-unstable)
- `perl5Packages.NetCIDRLite` (0.23@nixos-unstable)
- `perl538Packages.NetCIDRLite` (0.23@nixos-25.11)
- `perl540Packages.NetCIDRLite` (0.23@nixos-25.11)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/519087
