From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.asyncssh: security issues < 2.23.1
Date: Thu, 09 Jul 2026 09:05:54 +0000
Message-ID: <539876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539876
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2103)

## [CVE-2026-54591](https://nvd.nist.gov/vuln/detail/CVE-2026-54591)

**8.1 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:U/C:N/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**AsyncSSH: SCP Path Traversal to Arbitrary File Write**
AsyncSSH is a Python package which provides an asynchronous client and server implementation of the SSHv2 protocol on top of the Python asyncio framework. Prior to 2.23.1, a malicious SSH server can write arbitrary files on the asyncssh SCP client's filesystem by sending filenames containing ../ traversal sequences because _parse_cd_args in scp.py returns server-provided names verbatim and _recv_files joins them to the destination path without enforcing the target directory boundary. This issue is fixed in version 2.23.1.

### References

- [https://github.com/ronf/asyncssh/security/advisories/GHSA-2wxc-x7rj-hg8f](https://github.com/ronf/asyncssh/security/advisories/GHSA-2wxc-x7rj-hg8f) (`x_refsource_CONFIRM`)
- [https://github.com/ronf/asyncssh/commit/d730803b8e4e94c20c7580d90f94d1e05f9f58de](https://github.com/ronf/asyncssh/commit/d730803b8e4e94c20c7580d90f94d1e05f9f58de) (`x_refsource_MISC`)
- [https://github.com/ronf/asyncssh/releases/tag/v2.23.1](https://github.com/ronf/asyncssh/releases/tag/v2.23.1) (`x_refsource_MISC`)

### Affected packages

- `python313Packages.asyncssh` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.asyncssh+in%3Atitle+-%3E+in%3Atitle))
  - 2.22.0@nixos-26.05
  - 2.22.0@nixos-unstable
- `python314Packages.asyncssh` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.asyncssh+in%3Atitle+-%3E+in%3Atitle))
  - 2.22.0@nixos-26.05
  - 2.22.0@nixos-unstable

## [CVE-2026-54590](https://nvd.nist.gov/vuln/detail/CVE-2026-54590)

**5.9 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:N/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**AsyncSSH AuthorizedKeysFile username substitution bypass through ~ and environment expansion**
AsyncSSH is a Python package which provides an asynchronous client and server implementation of the SSHv2 protocol on top of the Python asyncio framework. Version 2.23.0 contains an incomplete fix for CVE-2026-45309 in SSHServerConfig._set_tokens that blocks /, , and .. before %u substitution in AuthorizedKeysFile but does not block a leading ~ or ${ENV}, allowing later expansion in _expand_val and Path(filename).expanduser() to escape the intended authorized-keys directory. This issue is fixed in version 2.23.1.

### References

- [https://github.com/ronf/asyncssh/security/advisories/GHSA-qr67-gv47-xwwh](https://github.com/ronf/asyncssh/security/advisories/GHSA-qr67-gv47-xwwh) (`x_refsource_CONFIRM`)
- [https://github.com/ronf/asyncssh/commit/3d515ba9ba0cd9990d248bdf62bcf05d51261a88](https://github.com/ronf/asyncssh/commit/3d515ba9ba0cd9990d248bdf62bcf05d51261a88) (`x_refsource_MISC`)
- [https://github.com/ronf/asyncssh/releases/tag/v2.23.1](https://github.com/ronf/asyncssh/releases/tag/v2.23.1) (`x_refsource_MISC`)

### Affected packages

- `python313Packages.asyncssh` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.asyncssh+in%3Atitle+-%3E+in%3Atitle))
  - 2.22.0@nixos-26.05
  - 2.22.0@nixos-unstable
- `python314Packages.asyncssh` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.asyncssh+in%3Atitle+-%3E+in%3Atitle))
  - 2.22.0@nixos-26.05
  - 2.22.0@nixos-unstable

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/539876
