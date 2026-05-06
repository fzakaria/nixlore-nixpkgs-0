From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CoreDNS DNS-over-QUIC unbounded goroutine growth leads to denial of service
Date: Wed, 06 May 2026 07:50:29 +0000
Message-ID: <517193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517193
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-32934](https://nvd.nist.gov/vuln/detail/CVE-2026-32934)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1404)
- affected package maintainers: cc @rushmorem, @djds, @DeltaEvo, @johanot, @rtreffer

## Description

CoreDNS is a DNS server that chains plugins. In versions prior to 1.14.3, the DNS-over-QUIC (DoQ) server can be driven into unbounded goroutine and memory growth by a remote client that opens many QUIC streams and sends only 1 byte per stream. When the worker pool is full, CoreDNS still spawns a goroutine per accepted stream to wait for a worker token. Additionally, active workers block indefinitely in io.ReadFull() with no per-stream read deadline, allowing an attacker to pin all workers by sending a single byte so the read blocks waiting for the second byte of the DoQ length prefix. This enables an unauthenticated remote attacker to cause memory exhaustion and OOM-kill. This issue has been fixed in version 1.14.3. No known workarounds exist.

## References

- [https://github.com/coredns/coredns/security/advisories/GHSA-2wpx-qpw2-g5h5](https://github.com/coredns/coredns/security/advisories/GHSA-2wpx-qpw2-g5h5) (`x_refsource_CONFIRM`)

Affected packages
- `coredns` (1.13.2@nixos-25.11, 1.14.2@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/517193
