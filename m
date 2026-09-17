From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CoreDNS DoH/DoQ/gRPC bypass UPDATE rejection enforced on UDP/TCP
Date: Thu, 17 Sep 2026 14:30:00 +0000
Message-ID: <564230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564230
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org//issues/NIXPKGS-2026-2620)

## [CVE-2026-86003](https://nvd.nist.gov/vuln/detail/CVE-2026-86003)

**7.5 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**CoreDNS DoH/DoQ/gRPC bypass UPDATE rejection enforced on UDP/TCP**
CoreDNS is a DNS server written in Go. Prior to 1.14.7, the DNS-over-HTTPS, DNS-over-HTTP/3, DNS-over-QUIC, and DNS-over-gRPC listeners in plugin/pkg/doh/doh.go, core/dnsserver/server_quic.go, and core/dnsserver/server_grpc.go call dns.Msg.Unpack without the dns.DefaultMsgAcceptFunc request policy used by UDP, TCP, and DNS-over-TLS. An unauthenticated client can send an RFC 2136 UPDATE that the proxy or forward plugin passes unchanged to an update-capable upstream. If that upstream trusts CoreDNS's source address or connection and does not require an attacker-unknown end-to-end TSIG, the request appears to originate from CoreDNS and can add, replace, or delete DNS records, redirect traffic, take over names, alter mail routing, or disrupt the writable zone. This issue is fixed in version 1.14.7.

### References

- [https://github.com/coredns/coredns/security/advisories/GHSA-9gm5-9rfh-m6vx](https://github.com/coredns/coredns/security/advisories/GHSA-9gm5-9rfh-m6vx) (`x_refsource_CONFIRM`)
- [https://github.com/coredns/coredns/commit/530b0a5ff2ad68cc0421f10dd93568945cc671c9](https://github.com/coredns/coredns/commit/530b0a5ff2ad68cc0421f10dd93568945cc671c9) (`x_refsource_MISC`)
- [https://github.com/coredns/coredns/releases/tag/v1.14.7](https://github.com/coredns/coredns/releases/tag/v1.14.7) (`x_refsource_MISC`)

### Affected packages

- `coredns` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+coredns+in%3Atitle+-%3E+in%3Atitle))
  - 1.14.3@nixos-26.05
  - 1.14.3@nixos-unstable
Affected package maintainers: cc @rtreffer, @johanot, @djds, @rushmorem, @DeltaEvo

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/564230
