From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kronosnet: CVE-2026-15812 and CVE-2026-15811
Date: Wed, 22 Jul 2026 17:44:32 +0000
Message-ID: <544623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544623
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2238)

## [CVE-2026-15811](https://nvd.nist.gov/vuln/detail/CVE-2026-15811)

**5.8 MEDIUM** | CVSS:3.1/AV:L/AC:H/PR:L/UI:N/S:U/C:H/I:L/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): Low (L)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): Low (L)

**Kronosnet: kronosnet: encryption key exposure in memory after cryptographic configuration changes**
A vulnerability was found in kronosnet's (version <=1.34) cryptographic configuration management. The framework does not correctly zero-out or wipe sensitive memory segments after executing changes to its cryptographic configuration. This omission leaves raw encryption keys resident in memory after the associated structures are freed. A local attacker capable of leveraging memory disclosure techniques could exploit this flaw to retrieve the active encryption key, allowing them to decrypt cluster network communications or inject malicious packets to cause severe high-availability cluster instability.

### References

- https://access.redhat.com/security/cve/CVE-2026-15811 (`x_refsource_REDHAT`, `vdb-entry`)
- [RHBZ#2500849](https://bugzilla.redhat.com/show_bug.cgi?id=2500849) (`issue-tracking`, `x_refsource_REDHAT`)

### Affected packages

- `kronosnet` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+kronosnet+in%3Atitle+-%3E+in%3Atitle))
  - 1.33@nixos-26.05
  - 1.33@nixos-unstable
Affected package maintainers: cc @ryantm

### Additional comment
```
Fixed in https://github.com/kronosnet/kronosnet/releases/tag/v1.35
```
## [CVE-2026-15812](https://nvd.nist.gov/vuln/detail/CVE-2026-15812)

**4.8 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:N/I:L/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): Low (L)

**Kronosnet: kronosnet: access control list bypass via link id spoofing on unencrypted dynamic links**
A vulnerability was found in the internal Access Control List (ACL) subsystem of kronosnet (Version affected: <= 1.34). When the framework is explicitly configured to manage dynamic links (accepting network traffic from any IP address) without network payload encryption, the validation architecture implicitly trusts the link ID provided within incoming data packets. A remote, unauthenticated attacker can exploit this lack of validation by spoofing a legitimate link ID inside crafted network frames. This allows the attacker to fully bypass the ACL framework and inject arbitrary data packets into the application layer, potentially leading to data corruption or service instabilities.

### References

- https://access.redhat.com/security/cve/CVE-2026-15812 (`x_refsource_REDHAT`, `vdb-entry`)
- [RHBZ#2500851](https://bugzilla.redhat.com/show_bug.cgi?id=2500851) (`issue-tracking`, `x_refsource_REDHAT`)

### Affected packages

- `kronosnet` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+kronosnet+in%3Atitle+-%3E+in%3Atitle))
  - 1.33@nixos-26.05
  - 1.33@nixos-unstable
Affected package maintainers: cc @ryantm

### Additional comment
```
Fixed in https://github.com/kronosnet/kronosnet/releases/tag/v1.35
```
# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/544623
