From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: puma: security issues < 7.2.1
Date: Tue, 21 Jul 2026 11:20:35 +0000
Message-ID: <544155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544155
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2200)

## [CVE-2026-47737](https://nvd.nist.gov/vuln/detail/CVE-2026-47737)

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

**Puma PROXY Protocol v1 Accepts Repeated Protocol Headers on Persistent Connections**
Puma is a Ruby/Rack web server built for parallelism. From 5.5.0 until 7.2.1 and 8.0.2, Puma is vulnerable to source IP spoofing when set_remote_address proxy_protocol: :v1 is enabled and persistent connections are used because Puma incorrectly re-parses PROXY protocol headers after each keep-alive request on the same connection, allowing an attacker to inject a second PROXY header and overwrite REMOTE_ADDR. This issue is fixed in versions 7.2.1 and 8.0.2.

### References

- [https://github.com/puma/puma/security/advisories/GHSA-2vqw-3mp8-cgmx](https://github.com/puma/puma/security/advisories/GHSA-2vqw-3mp8-cgmx) (`x_refsource_CONFIRM`)
- [https://github.com/puma/puma/pull/3944](https://github.com/puma/puma/pull/3944) (`x_refsource_MISC`)
- [https://github.com/puma/puma/pull/3947](https://github.com/puma/puma/pull/3947) (`x_refsource_MISC`)
- [https://github.com/puma/puma/commit/439c6136d9c2275721b7864db3ee78af7c80889f](https://github.com/puma/puma/commit/439c6136d9c2275721b7864db3ee78af7c80889f) (`x_refsource_MISC`)
- [https://github.com/puma/puma/commit/ebe9db3929ab8299d19c8f5b41e8ef4f4b22fa58](https://github.com/puma/puma/commit/ebe9db3929ab8299d19c8f5b41e8ef4f4b22fa58) (`x_refsource_MISC`)
- [https://github.com/puma/puma/releases/tag/v7.2.1](https://github.com/puma/puma/releases/tag/v7.2.1) (`x_refsource_MISC`)
- [https://github.com/puma/puma/releases/tag/v8.0.2](https://github.com/puma/puma/releases/tag/v8.0.2) (`x_refsource_MISC`)

### Affected packages

- `rubyPackages.puma` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rubyPackages.puma+in%3Atitle+-%3E+in%3Atitle))
  - 7.1.0@nixos-26.05
  - 7.1.0@nixos-unstable
- `rubyPackages_3_3.puma` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rubyPackages_3_3.puma+in%3Atitle+-%3E+in%3Atitle))
  - 7.1.0@nixos-26.05
  - 7.1.0@nixos-unstable
- `rubyPackages_3_4.puma` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rubyPackages_3_4.puma+in%3Atitle+-%3E+in%3Atitle))
  - 7.1.0@nixos-26.05
  - 7.1.0@nixos-unstable
- `rubyPackages_4_0.puma` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rubyPackages_4_0.puma+in%3Atitle+-%3E+in%3Atitle))
  - 7.1.0@nixos-26.05
  - 7.1.0@nixos-unstable

## [CVE-2026-47736](https://nvd.nist.gov/vuln/detail/CVE-2026-47736)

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

**Puma PROXY Protocol v1 Parser Allows Remote Memory Exhaustion**
Puma is a Ruby/Rack web server built for parallelism. From 5.5.0 until 7.2.1 and 8.0.2, when PROXY protocol v1 support is enabled, Puma reads incoming bytes into an internal buffer while waiting for CRLF to determine whether a PROXY v1 line is present, allowing an attacker that continuously sends bytes without CRLF to cause unbounded in-process memory growth and additional CPU cost from repeatedly scanning the growing buffer. This issue is fixed in versions 7.2.1 and 8.0.2.

### References

- [https://github.com/puma/puma/security/advisories/GHSA-qpgp-93vx-g8v8](https://github.com/puma/puma/security/advisories/GHSA-qpgp-93vx-g8v8) (`x_refsource_CONFIRM`)
- [https://github.com/puma/puma/commit/439c6136d9c2275721b7864db3ee78af7c80889f](https://github.com/puma/puma/commit/439c6136d9c2275721b7864db3ee78af7c80889f) (`x_refsource_MISC`)
- [https://github.com/puma/puma/commit/ebe9db3929ab8299d19c8f5b41e8ef4f4b22fa58](https://github.com/puma/puma/commit/ebe9db3929ab8299d19c8f5b41e8ef4f4b22fa58) (`x_refsource_MISC`)
- [https://github.com/puma/puma/releases/tag/v7.2.1](https://github.com/puma/puma/releases/tag/v7.2.1) (`x_refsource_MISC`)
- [https://github.com/puma/puma/releases/tag/v8.0.2](https://github.com/puma/puma/releases/tag/v8.0.2) (`x_refsource_MISC`)

### Affected packages

- `rubyPackages.puma` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rubyPackages.puma+in%3Atitle+-%3E+in%3Atitle))
  - 7.1.0@nixos-26.05
  - 7.1.0@nixos-unstable
- `rubyPackages_3_3.puma` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rubyPackages_3_3.puma+in%3Atitle+-%3E+in%3Atitle))
  - 7.1.0@nixos-26.05
  - 7.1.0@nixos-unstable
- `rubyPackages_3_4.puma` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rubyPackages_3_4.puma+in%3Atitle+-%3E+in%3Atitle))
  - 7.1.0@nixos-26.05
  - 7.1.0@nixos-unstable
- `rubyPackages_4_0.puma` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rubyPackages_4_0.puma+in%3Atitle+-%3E+in%3Atitle))
  - 7.1.0@nixos-26.05
  - 7.1.0@nixos-unstable

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/544155
