From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: apko doesn't verify downloaded apk packages against APKINDEX checksum (package substitution possible)
Date: Sun, 10 May 2026 16:17:49 +0000
Message-ID: <518760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518760
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-42575](https://nvd.nist.gov/vuln/detail/CVE-2026-42575)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1464)
- affected package maintainers: cc @06kellyjac, @developer-guy

## Description

apko allows users to build and publish OCI container images built from apk packages. Prior to version 1.2.7, apko verifies the signature on APKINDEX.tar.gz but never compares individually downloaded .apk packages against the checksum recorded in the signed index. The checksum is parsed and available via ChecksumString(), and the downloaded package control hash is computed, but the two values are never compared in getPackageImpl(). Mismatched packages are silently accepted. An attacker who can substitute download responses (compromised mirror, HTTP repository, poisoned CDN cache) can install arbitrary packages into built images. This issue has been patched in version 1.2.7.

## References

- [https://github.com/chainguard-dev/apko/security/advisories/GHSA-hcwr-pq9g-rq3m](https://github.com/chainguard-dev/apko/security/advisories/GHSA-hcwr-pq9g-rq3m) (`x_refsource_CONFIRM`)
- [https://github.com/chainguard-dev/apko/commit/a118c3d604107532b5525bd4bee2fb369a6228aa](https://github.com/chainguard-dev/apko/commit/a118c3d604107532b5525bd4bee2fb369a6228aa) (`x_refsource_MISC`)
- [https://github.com/chainguard-dev/apko/releases/tag/v1.2.7](https://github.com/chainguard-dev/apko/releases/tag/v1.2.7) (`x_refsource_MISC`)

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

Affected packages
- `apko` (1.1.9@nixos-25.11, 1.2.4@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/518760
