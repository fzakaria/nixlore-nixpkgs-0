From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rsyslog: rsyslog: omdtls name and fingerprint modes do not verify the dtls server identity
Date: Fri, 27 Nov 2026 13:59:20 +0000
Message-ID: <594157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/594157
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3693)

## [CVE-2026-132145](https://tracker.security.nixos.org/suggestions/by-id/79588) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-132145))

**5.9 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:H/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Rsyslog: rsyslog: omdtls name and fingerprint modes do not verify the dtls server identity**
A flaw was found in rsyslog. When using the Datagram Transport Layer Security (DTLS) output module (omdtls) configured to authenticate receivers by name or fingerprint, the module validates the certificate chain against trusted certificate authorities but fails to verify that the certificate matches the intended receiver's identity or fingerprint. An attacker who can redirect or intercept outbound network traffic and present a certificate issued by a trusted certificate authority could capture forwarded log data, leading to information disclosure.

### References

- https://access.redhat.com/security/cve/CVE-2026-132145 (`vdb-entry`, `x_refsource_REDHAT`)
- [RHBZ#2575884](https://bugzilla.redhat.com/show_bug.cgi?id=2575884) (`issue-tracking`, `x_refsource_REDHAT`)
- http://www.openwall.com/lists/oss-security/2026/11/24/13
- http://www.openwall.com/lists/oss-security/2026/11/24/17

## Affected packages

- `rsyslog` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rsyslog+in%3Atitle))
  - 8.2610.0@master
  - 8.2610.0@release-26.05
  - 8.2610.0@release-26.11
- `rsyslog-light` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rsyslog-light+in%3Atitle))
  - 8.2610.0@master
  - 8.2610.0@release-26.05
  - 8.2610.0@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/594157
