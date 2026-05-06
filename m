From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CoreDNS DoH GET path missing size validation causes CPU and memory amplification
Date: Wed, 06 May 2026 07:50:42 +0000
Message-ID: <517198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517198
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-32936](https://nvd.nist.gov/vuln/detail/CVE-2026-32936)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1409)
- affected package maintainers: cc @rushmorem, @djds, @DeltaEvo, @johanot, @rtreffer

## Description

CoreDNS is a DNS server that chains plugins. In versions prior to 1.14.3, the DNS-over-HTTPS (DoH) GET path accepts oversized dns= query parameter values and performs URL query parsing, base64 decoding, and DNS message unpacking before rejecting the request. Unlike the POST path, which applies a bounded read via http.MaxBytesReader limited to 65536 bytes, the GET path has no equivalent size validation before expensive processing. A remote, unauthenticated attacker can repeatedly send oversized DoH GET requests to force high CPU usage, large transient memory allocations, and elevated garbage-collection pressure, leading to denial of service. This issue has been fixed in version 1.14.3.

## References

- [https://github.com/coredns/coredns/security/advisories/GHSA-63cw-r7xf-jmwr](https://github.com/coredns/coredns/security/advisories/GHSA-63cw-r7xf-jmwr) (`x_refsource_CONFIRM`, `exploit`)

Affected packages
- `coredns` (1.13.2@nixos-25.11, 1.14.2@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/517198
