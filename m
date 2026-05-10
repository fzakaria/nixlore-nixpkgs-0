From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: apko `DiscoverKeys` has a panic on non-rsa jwks key that causes crash during key discovery
Date: Sun, 10 May 2026 16:16:33 +0000
Message-ID: <518751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518751
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-42576](https://nvd.nist.gov/vuln/detail/CVE-2026-42576)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1455)
- affected package maintainers: cc @06kellyjac, @developer-guy

## Description

apko allows users to build and publish OCI container images built from apk packages. Prior to version 1.2.7, DiscoverKeys in pkg/apk/apk/implementation.go unconditionally type-asserts JWKS keys as *rsa.PublicKey without checking the key type. If a repository JWKS endpoint returns a non-RSA key (e.g. EC), the unchecked assertion panics and crashes apko. This affects any workflow that initializes the APK database and fetches repository keys. This issue has been patched in version 1.2.7.

## References

- [https://github.com/chainguard-dev/apko/security/advisories/GHSA-m7hm-vm4x-28jf](https://github.com/chainguard-dev/apko/security/advisories/GHSA-m7hm-vm4x-28jf) (`x_refsource_CONFIRM`)
- [https://github.com/chainguard-dev/apko/commit/6604826b19e36e9bc6e196592800fad93738f4a1](https://github.com/chainguard-dev/apko/commit/6604826b19e36e9bc6e196592800fad93738f4a1) (`x_refsource_MISC`)
- [https://github.com/chainguard-dev/apko/releases/tag/v1.2.7](https://github.com/chainguard-dev/apko/releases/tag/v1.2.7) (`x_refsource_MISC`)

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

Affected packages
- `apko` (1.1.9@nixos-25.11, 1.2.4@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/518751
