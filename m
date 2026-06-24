From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Deno: security issues < 2.8.1
Date: Wed, 24 Jun 2026 12:10:15 +0000
Message-ID: <534913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/534913
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1968)

## [CVE-2026-49440](https://nvd.nist.gov/vuln/detail/CVE-2026-49440)

**7.4 HIGH** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:H/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**Deno: Miller-Rabin Primality Test Allows Zero Rounds**
Deno is a JavaScript, TypeScript, and WebAssembly runtime. Prior to 2.8.1, node:crypto.checkPrime(candidate[, options][, callback]) and crypto.checkPrimeSync(candidate[, options]) ran no Miller-Rabin rounds at all when the caller left options.checks at its default of 0. In that mode, the only test applied to the candidate was trial division by the primes up to 17,863. Any composite whose smallest prime factor exceeds that bound — for example the product of two primes just above it, such as 17,881 × 17,891 — was reported as true ("probably prime"). The same divergence affected the lower-level op_node_check_prime / op_node_check_prime_bytes paths that the polyfill calls into. This vulnerability is fixed in 2.8.1.

### References

- [https://github.com/denoland/deno/security/advisories/GHSA-9xg4-qhm4-g43w](https://github.com/denoland/deno/security/advisories/GHSA-9xg4-qhm4-g43w) (`x_refsource_CONFIRM`)
- [https://github.com/denoland/deno/pull/34391](https://github.com/denoland/deno/pull/34391) (`x_refsource_MISC`)

### Affected packages

- `deno` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+deno+in%3Atitle+-%3E+in%3Atitle))
  - 2.7.14@nixos-26.05
  - 2.7.14@nixos-unstable
Affected package maintainers: cc @06kellyjac, @ofalvai, @Mynacol

### Additional comment
```
26.05 needs some backports or patching.
```
## [CVE-2026-49860](https://nvd.nist.gov/vuln/detail/CVE-2026-49860)

**5.2 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:L/UI:N/S:C/C:L/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Deno: WebSocket API sandbox bypass via missing post-DNS check**
Deno is a JavaScript, TypeScript, and WebAssembly runtime. Prior to 2.8.1, when a WebSocket connection was opened, Deno checked the destination hostname against --deny-net rules but did not re-check the IP addresses that hostname resolved to. An attacker-controlled script could use a specially crafted domain name that passes the hostname check yet resolves to a denied IP, bypassing the network restriction entirely. This vulnerability is fixed in 2.8.1.

### References

- [https://github.com/denoland/deno/security/advisories/GHSA-83pc-3rw9-qpwj](https://github.com/denoland/deno/security/advisories/GHSA-83pc-3rw9-qpwj) (`x_refsource_CONFIRM`)

### Affected packages

- `deno` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+deno+in%3Atitle+-%3E+in%3Atitle))
  - 2.7.14@nixos-26.05
  - 2.7.14@nixos-unstable
Affected package maintainers: cc @06kellyjac, @ofalvai, @Mynacol

### Additional comment
```
26.05 needs some backports/patching
```
## [CVE-2026-49411](https://nvd.nist.gov/vuln/detail/CVE-2026-49411)

**6.5 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:L/UI:N/S:C/C:H/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Deno Node TCPWrap numeric hostname aliases bypass --deny-net resolved-IP deny checks**
Deno is a JavaScript, TypeScript, and WebAssembly runtime. Prior to 2.8.0, the Node.js compatibility TCP path checked the permission against the original hostname string before resolution and then did not re-check after resolution. A caller could therefore pass a numeric alias of an IP address (for example the decimal integer 2130706433 or the hex form 0x7f000001, both of which resolve to 127.0.0.1) and reach the denied destination through node:net.connect or node:http.request's { host, port } options form. This vulnerability is fixed in 2.8.0.

### References

- [https://github.com/denoland/deno/security/advisories/GHSA-v8fw-85r8-5m23](https://github.com/denoland/deno/security/advisories/GHSA-v8fw-85r8-5m23) (`x_refsource_CONFIRM`)

### Affected packages

- `deno` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+deno+in%3Atitle+-%3E+in%3Atitle))
  - 2.7.14@nixos-26.05
  - 2.7.14@nixos-unstable
Affected package maintainers: cc @06kellyjac, @ofalvai, @Mynacol

### Additional comment
```
26.05 needs some backports/patching
```
## [CVE-2026-49859](https://nvd.nist.gov/vuln/detail/CVE-2026-49859)

**5.2 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:L/UI:N/S:C/C:L/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Deno: `fetch()` API sandbox bypass via missing DNS resolution check**
Deno is a JavaScript, TypeScript, and WebAssembly runtime. Prior to 2.8.1, when fetch() was called, Deno checked the destination hostname against --deny-net rules but did not re-check the IP addresses that hostname resolved to. An attacker-controlled script could use a specially crafted domain name that passes the hostname check yet resolves to a denied IP, bypassing the network restriction entirely. This vulnerability is fixed in 2.8.1.

### References

- [https://github.com/denoland/deno/security/advisories/GHSA-cpgj-f7g3-2pp2](https://github.com/denoland/deno/security/advisories/GHSA-cpgj-f7g3-2pp2) (`x_refsource_CONFIRM`)

### Affected packages

- `deno` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+deno+in%3Atitle+-%3E+in%3Atitle))
  - 2.7.14@nixos-26.05
  - 2.7.14@nixos-unstable
Affected package maintainers: cc @06kellyjac, @ofalvai, @Mynacol

### Additional comment
```
26.05 needs some backports/patching
```
## [CVE-2026-49983](https://nvd.nist.gov/vuln/detail/CVE-2026-49983)

**5.2 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:L/UI:N/S:C/C:L/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Deno: process.loadEnvFile() bypasses env permission checks and mutates process.env with only read access**
Deno is a JavaScript, TypeScript, and WebAssembly runtime. Prior to 2.8.1, environment access is gated by the env permission. You can deny it with --deny-env, or restrict it to a specific allowlist with --allow-env=FOO,BAR. The expectation is that a program running without env permission cannot change process.env. process.loadEnvFile() (the Node-compatible API for loading variables from a .env file) does not honor this. It only checks that the program has read permission for the dotenv file, then writes every key in that file into the process environment — even when env access is denied. In effect, --allow-read plus a writable or attacker-controlled .env file is enough to defeat --deny-env. This vulnerability is fixed in 2.8.1.

### References

- [https://github.com/denoland/deno/security/advisories/GHSA-4c8g-jvcx-v4hv](https://github.com/denoland/deno/security/advisories/GHSA-4c8g-jvcx-v4hv) (`x_refsource_CONFIRM`)

### Affected packages

- `deno` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+deno+in%3Atitle+-%3E+in%3Atitle))
  - 2.7.14@nixos-26.05
  - 2.7.14@nixos-unstable
Affected package maintainers: cc @06kellyjac, @ofalvai, @Mynacol

### Additional comment
```
26.05 needs some backports/patching
```
# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/534913
