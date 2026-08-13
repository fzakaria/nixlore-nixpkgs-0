From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ffuf denial of service (OOM) via HTTP response decompression bomb
Date: Thu, 13 Aug 2026 08:08:17 +0000
Message-ID: <552185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/552185
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org//issues/NIXPKGS-2026-2418)

## [CVE-2026-73232](https://nvd.nist.gov/vuln/detail/CVE-2026-73232)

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

**ffuf denial of service (OOM) via HTTP response decompression bomb**
ffuf is a fast web fuzzer written in Go. Prior to 2.2.0, ffuf allows a malicious target server to cause an out-of-memory denial of service because the response size guard in pkg/runner/simple.go checks only the compressed Content-Length while io.ReadAll reads gzip, brotli, deflate, transparently decompressed, or chunked response bodies without a decompressed-size bound. This issue is fixed in version 2.2.0.

### References

- [https://github.com/ffuf/ffuf/security/advisories/GHSA-jcvh-xf52-2cwm](https://github.com/ffuf/ffuf/security/advisories/GHSA-jcvh-xf52-2cwm) (`x_refsource_CONFIRM`)
- [https://github.com/ffuf/ffuf/pull/897](https://github.com/ffuf/ffuf/pull/897) (`x_refsource_MISC`)
- [https://github.com/ffuf/ffuf/commit/fb0da86c60443b0dddbc9a86e91e3a6487dff79b](https://github.com/ffuf/ffuf/commit/fb0da86c60443b0dddbc9a86e91e3a6487dff79b) (`x_refsource_MISC`)
- [https://github.com/ffuf/ffuf/releases/tag/v2.2.0](https://github.com/ffuf/ffuf/releases/tag/v2.2.0) (`x_refsource_MISC`)

### Affected packages

- `ffuf` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+ffuf+in%3Atitle+-%3E+in%3Atitle))
  - 2.1.0@nixos-26.05
  - 2.1.0@nixos-unstable
Affected package maintainers: cc @fabaff

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/552185
