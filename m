From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Runc: github.com/opencontainers/runc: runc: criu external mount key delimiter injection via symlink allows host path bind-mount on restore
Date: Tue, 08 Dec 2026 15:57:40 +0000
Message-ID: <599418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599418
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3895)

## [CVE-2026-119101](https://tracker.security.nixos.org/suggestions/by-id/85698) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-119101))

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

**Runc: github.com/opencontainers/runc: runc: criu external mount key delimiter injection via symlink allows host path bind-mount on restore**
A flaw was found in runc. This vulnerability allows an attacker to break container isolation by supplying a malicious container image. During container checkpoint and restore operations, runc fails to properly sanitize mount destination paths when registering them with CRIU (Checkpoint/Restore In Userspace). By placing specific delimiter characters within a symbolic link inside the container filesystem, an attacker can manipulate mount definitions and force runc to mount arbitrary host directories into the restored container with read-write access.

### References

- https://redhat.atlassian.net/browse/PSIRTSUPT-29472
- https://access.redhat.com/security/cve/CVE-2026-115520
- https://access.redhat.com/security/cve/CVE-2026-119101 (`vdb-entry`, `x_refsource_REDHAT`)
- https://github.com/opencontainers/runc/security/advisories
- https://github.com/opencontainers/runc/security/advisories/GHSA-g2c3-j8g3-7gpw

## Affected packages

- `runc` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+runc+in%3Atitle))
  - 1.6.0@master
  - 1.4.3@release-26.05
  - 1.5.3@release-26.11

## Affected package maintainers

@saschagrunert, @vdemeester

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599418
