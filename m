From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: perlPackages.NetDNS: security issues < 1.56
Date: Tue, 21 Jul 2026 10:30:03 +0000
Message-ID: <544128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544128
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2182)

## [CVE-2026-64193](https://nvd.nist.gov/vuln/detail/CVE-2026-64193)

**Net::DNS versions through 1.55 for Perl allow remote execution injection via EDNS EXTENDED ERROR**
Net::DNS versions through 1.55 for Perl allow remote execution injection via EDNS EXTENDED ERROR.

Net::DNS::RR::OPT::EXTENDED_ERROR::_decompose parses the EXTRA-TEXT field of an EDNS EXTENDED-ERROR option (RFC 8914) by tokenising the raw bytes and passing the result to Perl's eval. There is some escaping done for $ and @, but not for backticks. This can be exploited for command execution if $pkt->edns->option('EXTENDED-ERROR') is called in array context, for example with a payload of {0:`"<command>"`} in EXTRA-TEXT.

### References

- https://www.net-dns.org/blog/#release-candidate-for-netdns-1.56
- https://rt.cpan.org/Ticket/Display.html?id=179945 (`issue-tracking`)
- https://metacpan.org/release/NLNETLABS/Net-DNS-1.55_01/changes (`release-notes`)
- http://www.openwall.com/lists/oss-security/2026/07/20/12

### Affected packages

- `perlPackages.NetDNS` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perlPackages.NetDNS+in%3Atitle+-%3E+in%3Atitle))
  - 1.48@nixos-26.05
  - 1.48@nixos-unstable
- `perl5Packages.NetDNS` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perl5Packages.NetDNS+in%3Atitle+-%3E+in%3Atitle))
  - 1.48@nixos-26.05
  - 1.48@nixos-unstable

## [CVE-2026-64194](https://nvd.nist.gov/vuln/detail/CVE-2026-64194)

**Net::DNS versions through 1.55 for Perl allow Denial of Service via deep DNS compression pointer chains**
Net::DNS versions through 1.55 for Perl allow Denial of Service via deep DNS compression pointer chains.

Net::DNS::DomainName::decode follows RFC 1035 compression pointers by recursing into itself with no depth limit. It is possible to construct a name which saturates the call stack (at least with larger TCP responses), leading to a potential Denial of Service.

The guard `$link < $offset` prevents forward and circular chains, but still allows arbitrarily long backward chains. The per-offset cache (`$cache`) is populated at the start of each call and short-circuits only re-traverses of the same offset - the initial descent through a fresh chain still recurses at full depth.

A crafted packet can chain two-byte compression pointers so that each one points two bytes earlier than the previous, producing a chain length of `offset / 2`. For the 14-bit pointer field (max offset 16383) this gives up to ~8191 recursive frames. For a TCP DNS message the limit is the 16-bit length field (~32767 frames). Perl's default C stack handles only a few thousand frames; beyond that the process receives SIGSEGV or similar, which is a denial-of-service for any application parsing untrusted DNS data.

The vulnerability is triggered by `Net::DNS::Packet->new(\$wire)` i.e. any point where the library decodes a DNS message from the network.

### References

- https://www.net-dns.org/blog/#release-candidate-for-netdns-1.56
- https://rt.cpan.org/Ticket/Display.html?id=179946 (`issue-tracking`)
- https://metacpan.org/release/NLNETLABS/Net-DNS-1.55_01/changes (`release-notes`)
- http://www.openwall.com/lists/oss-security/2026/07/20/13

### Affected packages

- `perlPackages.NetDNS` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perlPackages.NetDNS+in%3Atitle+-%3E+in%3Atitle))
  - 1.48@nixos-26.05
  - 1.48@nixos-unstable
- `perl5Packages.NetDNS` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perl5Packages.NetDNS+in%3Atitle+-%3E+in%3Atitle))
  - 1.48@nixos-26.05
  - 1.48@nixos-unstable

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/544128
