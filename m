From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: goshs has a file-based ACL authorization bypass in goshs state-changing routes
Date: Sat, 11 Apr 2026 08:52:14 +0000
Message-ID: <508896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508896
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-40189](https://nvd.nist.gov/vuln/detail/CVE-2026-40189)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1066)
- affected package maintainers: cc @SEIAROTg, @matthiasbeyer, @fabaff

## Description

goshs is a SimpleHTTPServer written in Go. Prior to 2.0.0-beta.4, goshs enforces the documented per-folder .goshs ACL/basic-auth mechanism for directory listings and file reads, but it does not enforce the same authorization checks for state-changing routes. An unauthenticated attacker can upload files with PUT, upload files with multipart POST /upload, create directories with ?mkdir, and delete files with ?delete inside a .goshs-protected directory. By deleting the .goshs file itself, the attacker can remove the folder's auth policy and then access previously protected content without credentials. This results in a critical authorization bypass affecting confidentiality, integrity, and availability. This vulnerability is fixed in 2.0.0-beta.4.

## References

- [https://github.com/patrickhener/goshs/security/advisories/GHSA-wvhv-qcqf-f3cx](https://github.com/patrickhener/goshs/security/advisories/GHSA-wvhv-qcqf-f3cx) (`x_refsource_CONFIRM`)
- [https://github.com/patrickhener/goshs/commit/f212c4f4a126556bab008f79758e21a839ef2c0f](https://github.com/patrickhener/goshs/commit/f212c4f4a126556bab008f79758e21a839ef2c0f) (`x_refsource_MISC`)

Affected packages
- `goshs` (1.1.2@nixos-25.11, 1.1.4@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/508896
