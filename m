From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: coredns: security issues < 1.14.5
Date: Tue, 21 Jul 2026 10:49:18 +0000
Message-ID: <544139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544139
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2191)

## [CVE-2026-62299](https://nvd.nist.gov/vuln/detail/CVE-2026-62299)

**5.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**CoreDNS: rewrite-plugin EDNS0 response-revert nil-pointer panic (remote DoS) when a downstream plugin returns a response with no OPT record**
CoreDNS is a DNS server written in Go. Prior to 1.14.5, the CoreDNS rewrite plugin supports edns0 rewrite rules with an optional revert flag, and two response rules, edns0SetResponseRule and edns0ReplaceResponseRule[T] in plugin/rewrite/edns0.go, call res.IsEdns0() and immediately dereference the returned *dns.OPT without a nil check when a downstream plugin returns a response with no OPT record. A remote, unauthenticated client can send a single ordinary DNS query matching a rewrite edns0 <local|nsid|subnet> <set|append|replace> ... revert rule, causing ResponseReverter in plugin/rewrite/reverter.go to panic, return SERVFAIL, and degrade availability, or crash the CoreDNS process if the debug directive disables recovery. This issue is fixed in version 1.14.5.

### References

- [https://github.com/coredns/coredns/security/advisories/GHSA-9pmm-cxww-rrr7](https://github.com/coredns/coredns/security/advisories/GHSA-9pmm-cxww-rrr7) (`x_refsource_CONFIRM`)
- [https://github.com/coredns/coredns/pull/8190](https://github.com/coredns/coredns/pull/8190) (`x_refsource_MISC`)
- [https://github.com/coredns/coredns/commit/fc447d0658b093edc8cd29a6b171216a44a644c2](https://github.com/coredns/coredns/commit/fc447d0658b093edc8cd29a6b171216a44a644c2) (`x_refsource_MISC`)
- [https://github.com/coredns/coredns/releases/tag/v1.14.5](https://github.com/coredns/coredns/releases/tag/v1.14.5) (`x_refsource_MISC`)

### Affected packages

- `coredns` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+coredns+in%3Atitle+-%3E+in%3Atitle))
  - 1.14.3@nixos-26.05
  - 1.14.3@nixos-unstable
Affected package maintainers: cc @rushmorem, @rtreffer, @djds, @johanot, @DeltaEvo

## [CVE-2026-62994](https://nvd.nist.gov/vuln/detail/CVE-2026-62994)

**3.7 LOW** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:N/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**CoreDNS `k8s_external` headless AXFR can emit an empty transfer batch that panics the `transfer` plugin**
CoreDNS is a DNS server written in Go. From 1.9.4 until 1.14.5, a network DNS client allowed to request AXFR for a CoreDNS zone can trigger a panic when CoreDNS is configured with k8s_external headless-service zone transfers and Kubernetes contains a headless service endpoint with no declared ports; plugin/kubernetes/object/endpoint.go creates Port: -1, plugin/k8s_external/msg_to_dns.go skips that service, plugin/k8s_external/transfer.go sends an empty []dns.RR batch, and plugin/transfer/transfer.go indexes records[0] without checking the batch is non-empty. This issue is fixed in version 1.14.5.

### References

- [https://github.com/coredns/coredns/security/advisories/GHSA-74w3-63xv-x9mv](https://github.com/coredns/coredns/security/advisories/GHSA-74w3-63xv-x9mv) (`x_refsource_CONFIRM`)
- [https://github.com/coredns/coredns/pull/8207](https://github.com/coredns/coredns/pull/8207) (`x_refsource_MISC`)
- [https://github.com/coredns/coredns/commit/ab318db7b4a3a19273852ed627f54888198c8efb](https://github.com/coredns/coredns/commit/ab318db7b4a3a19273852ed627f54888198c8efb) (`x_refsource_MISC`)
- [https://github.com/coredns/coredns/releases/tag/v1.14.5](https://github.com/coredns/coredns/releases/tag/v1.14.5) (`x_refsource_MISC`)

### Affected packages

- `coredns` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+coredns+in%3Atitle+-%3E+in%3Atitle))
  - 1.14.3@nixos-26.05
  - 1.14.3@nixos-unstable
Affected package maintainers: cc @rushmorem, @rtreffer, @djds, @johanot, @DeltaEvo

## [CVE-2026-62309](https://nvd.nist.gov/vuln/detail/CVE-2026-62309)

**7.5 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**CoreDNS: proxyproto plugin panics on PPv2 datagram with non-UDP transport — single 28-byte packet remote DoS**
CoreDNS is a DNS server written in Go. Prior to 1.14.4, a single 28-byte UDP datagram can crash the CoreDNS process when the proxyproto plugin is enabled because plugin/pkg/proxyproto/proxyproto.go PacketConn.ReadFrom handles a PROXY v2 header with non-UDP transport such as family byte 0x11, reassigns addr from a nil readFrom result after parseProxyProtocol errors, and calls addr.String() in the warning log before ServeDNS recovery applies. This issue is fixed in version 1.14.4.

### References

- [https://github.com/coredns/coredns/security/advisories/GHSA-9rvv-m5g5-wc8r](https://github.com/coredns/coredns/security/advisories/GHSA-9rvv-m5g5-wc8r) (`x_refsource_CONFIRM`)
- [https://github.com/coredns/coredns/pull/8154](https://github.com/coredns/coredns/pull/8154) (`x_refsource_MISC`)
- [https://github.com/coredns/coredns/commit/60a439dd4febfcd78e3779e952fe3fbf3c16bb1f](https://github.com/coredns/coredns/commit/60a439dd4febfcd78e3779e952fe3fbf3c16bb1f) (`x_refsource_MISC`)
- [https://github.com/coredns/coredns/releases/tag/v1.14.4](https://github.com/coredns/coredns/releases/tag/v1.14.4) (`x_refsource_MISC`)

### Affected packages

- `coredns` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+coredns+in%3Atitle+-%3E+in%3Atitle))
  - 1.14.3@nixos-26.05
  - 1.14.3@nixos-unstable
Affected package maintainers: cc @rushmorem, @rtreffer, @djds, @johanot, @DeltaEvo

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/544139
