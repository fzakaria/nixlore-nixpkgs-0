From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Criu: criu: external mount key delimiter injection allows host path bind-mount on restore
Date: Tue, 08 Dec 2026 15:54:11 +0000
Message-ID: <599410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599410
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3889)

## [CVE-2026-119614](https://tracker.security.nixos.org/suggestions/by-id/85603) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-119614))

**7.9 HIGH** | CVSS:3.1/AV:L/AC:L/PR:L/UI:R/S:C/C:H/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**Criu: criu: external mount key delimiter injection allows host path bind-mount on restore**
A flaw was found in CRIU. This vulnerability allows an attacker to break container isolation by supplying a malicious container image. During checkpoint and restore, CRIU stores external mount mappings as a single unescaped mnt[KEY]:VAL string and matches by prefix. By placing delimiter characters in a mount key derived from container-controlled paths, an attacker can shift the key/value boundary and force CRIU to bind-mount an arbitrary host directory into the restored container with read-write access.

### References

- [RHBZ#2563961](https://bugzilla.redhat.com/show_bug.cgi?id=2563961) (`x_refsource_REDHAT`, `issue-tracking`)
- https://access.redhat.com/security/cve/CVE-2026-115520
- https://access.redhat.com/security/cve/CVE-2026-119101
- https://access.redhat.com/security/cve/CVE-2026-119614 (`vdb-entry`, `x_refsource_REDHAT`)
- https://github.com/checkpoint-restore/criu/security/advisories/GHSA-7ww7-53q2-wrwx

## Affected packages

- `criu` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+criu+in%3Atitle))
  - 4.3.1@master
  - 4.1.1@release-26.05
  - 4.3.1@release-26.11

## Affected package maintainers

@thoughtpolice

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599410
