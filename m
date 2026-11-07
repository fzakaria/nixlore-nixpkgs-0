From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rucio: Authorisation Bypass on REST API endpoint for signing URLs
Date: Sat, 07 Nov 2026 11:53:32 +0000
Message-ID: <584424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584424
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3384)

## [CVE-2026-58273](https://tracker.security.nixos.org/suggestions/by-id/67050) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-58273))

**8.1 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**Rucio: Authorisation Bypass on REST API endpoint for signing URLs**
Rucio is a scientific data management framework. From 1.16.1 until 35.9.0, 38.6.0, and 41.0.0rc1, the /credentials/signurl endpoint reads X-Rucio-Account instead of the account stored in request.environ['issuer'] by token authentication. Any authenticated low-privilege user can supply root as the header value and pass the root-only get_signed_url permission check. The server then returns a presigned read, write, or delete URL for an attacker-selected object using stored S3, GCS, or Swift credentials, and X-Rucio-VO can select another tenant in multi-VO deployments. This permits data disclosure, modification, deletion, and cross-tenant access on cloud-backed RSEs. This issue is fixed in versions 35.9.0, 38.6.0, and 41.0.0rc1.

### References

- [https://github.com/rucio/rucio/security/advisories/GHSA-5j9r-fx4x-rpvg](https://github.com/rucio/rucio/security/advisories/GHSA-5j9r-fx4x-rpvg) (`x_refsource_CONFIRM`)
- [https://github.com/rucio/rucio/commit/64c0e6a6a93ae88427ff3b7d77532ce08c8a69ec](https://github.com/rucio/rucio/commit/64c0e6a6a93ae88427ff3b7d77532ce08c8a69ec) (`x_refsource_MISC`)
- [https://github.com/rucio/rucio/commit/8bdc38994a8766658d0314d36afc104c9242c96f](https://github.com/rucio/rucio/commit/8bdc38994a8766658d0314d36afc104c9242c96f) (`x_refsource_MISC`)
- [https://github.com/rucio/rucio/commit/8d9ba31514e6f5dca32b8c1db4738582cb37ec3a](https://github.com/rucio/rucio/commit/8d9ba31514e6f5dca32b8c1db4738582cb37ec3a) (`x_refsource_MISC`)
- [https://github.com/rucio/rucio/releases/tag/35.9.0](https://github.com/rucio/rucio/releases/tag/35.9.0) (`x_refsource_MISC`)
- [https://github.com/rucio/rucio/releases/tag/38.6.0](https://github.com/rucio/rucio/releases/tag/38.6.0) (`x_refsource_MISC`)
- [https://github.com/rucio/rucio/releases/tag/41.0.0rc1](https://github.com/rucio/rucio/releases/tag/41.0.0rc1) (`x_refsource_MISC`)

### Additional comment
```
Needs something for stable
```
## Affected packages

- `rucio` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rucio+in%3Atitle))
  - 41.5.1@master
  - 39.4.2@release-26.05
- `python313Packages.rucio` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.rucio+in%3Atitle))
  - 41.5.1@master
  - 39.4.2@release-26.05
- `python314Packages.rucio` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.rucio+in%3Atitle))
  - 41.5.1@master
  - 39.4.2@release-26.05

## Affected package maintainers

@veprbl

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/584424
