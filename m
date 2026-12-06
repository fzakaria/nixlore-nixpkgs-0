From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pam: linux-pam pam_econf local privilege escalation via relative "(null)" config directory from empty vendor directory handling
Date: Sun, 06 Dec 2026 03:08:40 +0000
Message-ID: <598181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598181
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3780)

## [CVE-2026-137898](https://tracker.security.nixos.org/suggestions/by-id/80400) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-137898))

**7.3 HIGH** | CVSS:3.1/AV:L/AC:L/PR:L/UI:R/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Pam: linux-pam pam_econf local privilege escalation via relative "(null)" config directory from empty vendor directory handling**
A flaw was found in pam. When built with libeconf and an unconfigured vendor directory, the pam_econf configuration handler misinterprets the search path, causing it to look for configuration files in a relative directory within the current working directory. A local attacker can exploit this by placing crafted environment configuration files in a world-writable location. If an administrator executes a privileged command from that directory, the malicious variables are loaded into the privileged process, resulting in local privilege escalation.

### References

- https://github.com/linux-pam/linux-pam/pull/1070
- [RHBZ#2585412](https://bugzilla.redhat.com/show_bug.cgi?id=2585412) (`issue-tracking`, `x_refsource_REDHAT`)
- https://access.redhat.com/security/cve/CVE-2026-137898 (`x_refsource_REDHAT`, `vdb-entry`)

### Additional comment
```
https://github.com/linux-pam/linux-pam/releases/tag/v1.7.4
```
## Affected packages

- `pam` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pam+in%3Atitle))
  - 1.7.2@master
  - 1.7.2@release-26.05
  - 1.7.3@release-26.11
- `linux-pam` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+linux-pam+in%3Atitle))
  - 1.7.2@master
  - 1.7.2@release-26.05
  - 1.7.3@release-26.11

## Affected package maintainers

@GrimmTheShrimp

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/598181
