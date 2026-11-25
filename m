From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rsyslog: out-of-bounds read in tag parsing on imuxsock
Date: Wed, 25 Nov 2026 07:44:33 +0000
Message-ID: <592887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/592887
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3615)

## [CVE-2026-129830](https://tracker.security.nixos.org/suggestions/by-id/77853) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-129830))

**4.7 MEDIUM** | CVSS:3.1/AV:L/AC:H/PR:L/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Rsyslog: out-of-bounds read in tag parsing on imuxsock**
When the rsyslog's `imuxsock` is parsing the TAG field from a message with a accepted shorter timestamp, the cursor used to read the message fields and the remaining message length to be read are left in a inconsistent state in relation to the content in the raw message, leading the module to read one byte past the end of the buffer holding the message.

### References

- https://access.redhat.com/security/cve/CVE-2026-129830 (`vdb-entry`, `x_refsource_REDHAT`)
- [RHBZ#2571856](https://bugzilla.redhat.com/show_bug.cgi?id=2571856) (`issue-tracking`, `x_refsource_REDHAT`)
- http://www.openwall.com/lists/oss-security/2026/11/17/26

## Affected packages

- `rsyslog` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rsyslog+in%3Atitle))
  - 8.2610.0@master
  - 8.2610.0@release-26.05
- `rsyslog-light` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rsyslog-light+in%3Atitle))
  - 8.2610.0@master
  - 8.2610.0@release-26.05

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/592887
