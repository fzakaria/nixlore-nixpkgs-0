From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.tornado: security issues < 6.5.6
Date: Tue, 21 Jul 2026 11:16:19 +0000
Message-ID: <544151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544151
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2198)

## [CVE-2026-49854](https://nvd.nist.gov/vuln/detail/CVE-2026-49854)

**5.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Tornado: Out-of-bounds memory access in C extension**
Tornado is a Python web framework and asynchronous networking library. Prior to 6.5.6, the optional native extension tornado.speedups implemented websocket_mask without validating that the mask argument is exactly four bytes, allowing the C function to read up to three bytes beyond the provided buffer when reached through Tornado XSRF token decoding with the native extension active. This issue is fixed in version 6.5.6.

### References

- [https://github.com/tornadoweb/tornado/security/advisories/GHSA-cx3h-4qpv-8hc9](https://github.com/tornadoweb/tornado/security/advisories/GHSA-cx3h-4qpv-8hc9) (`x_refsource_CONFIRM`)
- [https://github.com/tornadoweb/tornado/pull/3626](https://github.com/tornadoweb/tornado/pull/3626) (`x_refsource_MISC`)
- [https://github.com/tornadoweb/tornado/commit/96dc88c2a05705287856b2cd6b4b4034f9a6aaac](https://github.com/tornadoweb/tornado/commit/96dc88c2a05705287856b2cd6b4b4034f9a6aaac) (`x_refsource_MISC`)
- [https://github.com/tornadoweb/tornado/releases/tag/v6.5.6](https://github.com/tornadoweb/tornado/releases/tag/v6.5.6) (`x_refsource_MISC`)

### Affected packages

- `python313Packages.tornado` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.tornado+in%3Atitle+-%3E+in%3Atitle))
  - 6.5.4@nixos-26.05
  - 6.5.4@nixos-unstable
- `python314Packages.tornado` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.tornado+in%3Atitle+-%3E+in%3Atitle))
  - 6.5.4@nixos-26.05
  - 6.5.4@nixos-unstable

## [CVE-2026-49855](https://nvd.nist.gov/vuln/detail/CVE-2026-49855)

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

**tornado AsyncHTTPClient accumulates decompressed chunks without size limit (gzip bomb)**
Tornado is a Python web framework and asynchronous networking library. Prior to 6.5.6, Tornado gzip decompression routines processed limited-size chunks but did not enforce an overall limit on accumulated decompressed chunks, allowing a malicious server accessed by SimpleAsyncHTTPClient or an HTTPServer configured with decompress_request=True to consume effectively unlimited memory. This issue is fixed in version 6.5.6.

### References

- [https://github.com/tornadoweb/tornado/security/advisories/GHSA-mgf9-4vpg-hj56](https://github.com/tornadoweb/tornado/security/advisories/GHSA-mgf9-4vpg-hj56) (`x_refsource_CONFIRM`)
- [https://github.com/tornadoweb/tornado/pull/3626](https://github.com/tornadoweb/tornado/pull/3626) (`x_refsource_MISC`)
- [https://github.com/tornadoweb/tornado/commit/ff808b33adc52d89a549376a5e3628e92abbc8ff](https://github.com/tornadoweb/tornado/commit/ff808b33adc52d89a549376a5e3628e92abbc8ff) (`x_refsource_MISC`)

### Affected packages

- `python313Packages.tornado` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.tornado+in%3Atitle+-%3E+in%3Atitle))
  - 6.5.4@nixos-26.05
  - 6.5.4@nixos-unstable
- `python314Packages.tornado` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.tornado+in%3Atitle+-%3E+in%3Atitle))
  - 6.5.4@nixos-26.05
  - 6.5.4@nixos-unstable

## [CVE-2026-49853](https://nvd.nist.gov/vuln/detail/CVE-2026-49853)

**7.7 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:C/C:H/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Tornado: Authorization header forwarded across cross-origin redirects in SimpleAsyncHTTPClient**
Tornado is a Python web framework and asynchronous networking library. Prior to 6.5.6, SimpleAsyncHTTPClient shallow-copied redirected requests and removed only the Host header, leaving Authorization, auth_username, auth_password, and auth_mode in place when a redirect changed scheme, host, or port. This issue is fixed in version 6.5.6.

### References

- [https://github.com/tornadoweb/tornado/security/advisories/GHSA-3x9g-8vmp-wqvf](https://github.com/tornadoweb/tornado/security/advisories/GHSA-3x9g-8vmp-wqvf) (`x_refsource_CONFIRM`)
- [https://github.com/tornadoweb/tornado/pull/3626](https://github.com/tornadoweb/tornado/pull/3626) (`x_refsource_MISC`)
- [https://github.com/tornadoweb/tornado/commit/aba2569f7ed7a6bdbef816658fb6b7182531b751](https://github.com/tornadoweb/tornado/commit/aba2569f7ed7a6bdbef816658fb6b7182531b751) (`x_refsource_MISC`)
- [https://github.com/tornadoweb/tornado/releases/tag/v6.5.6](https://github.com/tornadoweb/tornado/releases/tag/v6.5.6) (`x_refsource_MISC`)

### Affected packages

- `python313Packages.tornado` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.tornado+in%3Atitle+-%3E+in%3Atitle))
  - 6.5.4@nixos-26.05
  - 6.5.4@nixos-unstable
- `python314Packages.tornado` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.tornado+in%3Atitle+-%3E+in%3Atitle))
  - 6.5.4@nixos-26.05
  - 6.5.4@nixos-unstable

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/544151
