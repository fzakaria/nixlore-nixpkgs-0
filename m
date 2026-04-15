From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Zarf_has_a_Path_Traversal_via_Malicious_Package_Metadata.Name_?= =?utf-8?q?=E2=80=94_Arbitrary_File_Write?=
Date: Wed, 15 Apr 2026 06:50:14 +0000
Message-ID: <510201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510201
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-40090](https://nvd.nist.gov/vuln/detail/CVE-2026-40090)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1116)
- affected package maintainers: cc @ragingpastry

## Description

Zarf is an Airgap Native Packager Manager for Kubernetes. Versions 0.23.0 through 0.74.1 contain an arbitrary file write vulnerability in the zarf package inspect sbom and zarf package inspect documentation subcommands. These subcommands output file paths are constructed by joining a user-controlled output directory with the package's Metadata.Name field read directly from the untrusted package's zarf.yaml manifest. Although Metadata.Name is validated against a regex on package creation, an attacker can unarchive a package to modify the Metadata.Name field to contain path traversal sequences such as ../../etc/cron.d/malicious or absolute paths like /home/user/.ssh/authorized_keys, along with the corresponding files inside SBOMS.tar. This allows writing attacker-controlled content to arbitrary filesystem locations within the permissions of the user running the inspect command. This issue has been fixed in version 0.74.2.

## References

- [https://github.com/zarf-dev/zarf/security/advisories/GHSA-pj97-4p9w-gx3q](https://github.com/zarf-dev/zarf/security/advisories/GHSA-pj97-4p9w-gx3q) (`x_refsource_CONFIRM`)
- [https://github.com/zarf-dev/zarf/pull/4793](https://github.com/zarf-dev/zarf/pull/4793) (`x_refsource_MISC`)

**7.1 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:U/C:N/I:H/A:L
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): Low (L)

Affected packages
- `zarf` (0.64.0@nixos-25.11, 0.73.1@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/510201
