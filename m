From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bubblewrap: bubblewrap: symlink traversal via /oldroot allows writing files outside sandbox during setup
Date: Thu, 10 Sep 2026 13:43:47 +0000
Message-ID: <561922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/561922
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org//issues/NIXPKGS-2026-2549)

## [CVE-2026-87766](https://nvd.nist.gov/vuln/detail/CVE-2026-87766)

**8.8 HIGH** | CVSS:3.1/AV:L/AC:L/PR:L/UI:N/S:C/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Bubblewrap: bubblewrap: symlink traversal via /oldroot allows writing files outside sandbox during setup**
A flaw was found in bubblewrap. During sandbox setup, creating files or directories under the new root can follow a parent symlink onto the host via /oldroot, writing attacker-chosen paths outside the sandbox as the launching user. This happens before the sandboxed process starts. This issue is GHSA-pxhw-h44j-8pfx. It is fixed in bubblewrap 0.12.0.

### References

- https://access.redhat.com/security/cve/CVE-2026-87766 (`vdb-entry`, `x_refsource_REDHAT`)
- https://bugs.debian.org/1145655
- [RHBZ#2530542](https://bugzilla.redhat.com/show_bug.cgi?id=2530542) (`issue-tracking`, `x_refsource_REDHAT`)
- https://github.com/containers/bubblewrap/releases/tag/v0.12.0
- https://github.com/containers/bubblewrap/security/advisories/GHSA-pxhw-h44j-8pfx
- https://www.openwall.com/lists/oss-security/2026/08/27/7
- http://www.openwall.com/lists/oss-security/2026/09/09/3

### Affected packages

- `bubblewrap` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+bubblewrap+in%3Atitle+-%3E+in%3Atitle))
  - 0.11.2@nixos-26.05
  - 0.11.2@nixos-unstable
Affected package maintainers: cc @dotlambda

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/561922
