From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: httplib2: Decompression Bomb Denial of Service via Unbounded gzip/deflate Response Handling
Date: Thu, 09 Jul 2026 09:18:45 +0000
Message-ID: <539901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539901
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2124)

## [CVE-2026-59939](https://nvd.nist.gov/vuln/detail/CVE-2026-59939)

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

**httplib2: Decompression Bomb Denial of Service via Unbounded gzip/deflate Response Handling**
httplib2 is a comprehensive HTTP client library for Python. Prior to 0.32.0, httplib2 performs unbounded decompression of HTTP response bodies encoded with Content-Encoding: gzip or deflate in _decompressContent in httplib2/init.py, allowing a malicious or compromised HTTP server to return a small compressed payload that expands to an arbitrarily large size in memory and causes MemoryError or OOM-kill in the client process. This issue is fixed in version 0.32.0.

### References

- [https://github.com/httplib2/httplib2/security/advisories/GHSA-j5g9-f88f-gfj3](https://github.com/httplib2/httplib2/security/advisories/GHSA-j5g9-f88f-gfj3) (`x_refsource_CONFIRM`)
- [https://github.com/httplib2/httplib2/commit/87581ad6cf752fe3da2090c59058261d2d00a427](https://github.com/httplib2/httplib2/commit/87581ad6cf752fe3da2090c59058261d2d00a427) (`x_refsource_MISC`)
- [https://github.com/httplib2/httplib2/releases/tag/v0.32.0](https://github.com/httplib2/httplib2/releases/tag/v0.32.0) (`x_refsource_MISC`)

### Affected packages

- `python313Packages.httplib2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.httplib2+in%3Atitle+-%3E+in%3Atitle))
  - 0.31.1@nixos-26.05
  - 0.31.1@nixos-unstable
- `python314Packages.httplib2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.httplib2+in%3Atitle+-%3E+in%3Atitle))
  - 0.31.1@nixos-26.05
  - 0.31.1@nixos-unstable
Affected package maintainers: cc @fabaff

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/539901
