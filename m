From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CoreDNS transfer plugin subzone ACL bypass via lexicographic zone comparison
Date: Wed, 06 May 2026 07:50:34 +0000
Message-ID: <517195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517195
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-33489](https://nvd.nist.gov/vuln/detail/CVE-2026-33489)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1406)
- affected package maintainers: cc @rushmorem, @djds, @DeltaEvo, @johanot, @rtreffer

## Description

CoreDNS is a DNS server that chains plugins. In versions prior to 1.14.3, the transfer plugin can select the wrong ACL stanza when both a parent zone and a more-specific subzone are configured. The longestMatch() function in plugin/transfer/transfer.go uses a lexicographic string comparison instead of an actual longest-suffix match to select the winning zone. As a result, a permissive parent-zone transfer rule can override a restrictive subzone rule depending on zone name ordering (e.g., "example.org." > "a.example.org." lexicographically). This allows an unauthorized remote client to perform AXFR/IXFR for the subzone and retrieve its full zone contents. This issue has been fixed in version 1.14.3.

## References

- [https://github.com/coredns/coredns/security/advisories/GHSA-h8mm-c463-wjq3](https://github.com/coredns/coredns/security/advisories/GHSA-h8mm-c463-wjq3) (`x_refsource_CONFIRM`, `exploit`)

Affected packages
- `coredns` (1.13.2@nixos-25.11, 1.14.2@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/517195
