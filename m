From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CoreDNS TSIG authentication bypass on encrypted DNS transports
Date: Wed, 06 May 2026 07:51:14 +0000
Message-ID: <517207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517207
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-33190](https://nvd.nist.gov/vuln/detail/CVE-2026-33190)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1417)
- affected package maintainers: cc @rushmorem, @djds, @DeltaEvo, @johanot, @rtreffer

## Description

CoreDNS is a DNS server that chains plugins. In versions prior to 1.14.3, the tsig plugin can be bypassed on non-plain-DNS transports (DoT, DoH, DoH3, DoQ, and gRPC) because it trusts the transport writer's TsigStatus() instead of performing verification itself. The DoH and DoH3 writer's TsigStatus() always returns nil, the DoT server does not set TsigSecret on the dns.Server, and the DoQ and gRPC writers also unconditionally return nil. This allows an unauthenticated remote client to bypass TSIG-based authentication and access resources intended to be restricted behind a tsig require all policy. Plain DNS over TCP and UDP are not affected. This issue has been fixed in version 1.14.3.

## References

- [https://github.com/coredns/coredns/security/advisories/GHSA-qhmp-q7xh-99rh](https://github.com/coredns/coredns/security/advisories/GHSA-qhmp-q7xh-99rh) (`x_refsource_CONFIRM`)

Affected packages
- `coredns` (1.13.2@nixos-25.11, 1.14.2@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/517207
