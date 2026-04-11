From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Juju CloudSpec API could leak senstive information
Date: Sat, 11 Apr 2026 08:50:52 +0000
Message-ID: <508879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508879
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-5412](https://nvd.nist.gov/vuln/detail/CVE-2026-5412)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1049)
- affected package maintainers: cc @RealityAnomaly

## Description

In Juju versions prior to 2.9.57 and 3.6.21, an authorization issue exists in the Controller facade. An authenticated user can call the CloudSpec API method to extract the cloud credentials used to bootstrap the controller. This allows a low-privileged user to access sensitive credentials. This issue is resolved in Juju versions 2.9.57 and 3.6.21.

## References

- [CloudSpec method leaking cloud credentials](https://github.com/juju/juju/security/advisories/GHSA-w5fq-8965-c969) (`vdb-entry`, `vendor-advisory`)
- https://github.com/juju/juju/pull/22206 (`issue-tracking`, `patch`)
- https://github.com/juju/juju/pull/22205 (`issue-tracking`, `patch`)

**9.9 CRITICAL** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:C/C:H/I:H/A:H
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)

Affected packages
- `juju` (3.6.11@nixos-25.11, 3.6.12@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/508879
