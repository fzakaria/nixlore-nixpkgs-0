From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: podman: security issues < 5.8.10, < 6.2.0
Date: Sun, 29 Nov 2026 19:28:44 +0000
Message-ID: <595183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/595183
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3725)

## [CVE-2026-121885](https://tracker.security.nixos.org/suggestions/by-id/70871) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-121885))

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Podman: untrusted image labels allow auto-update to restart arbitrary systemd units**
A flaw was found in Podman. An attacker can trigger a Denial of Service (DoS) by supplying a container image containing crafted metadata labels. Podman's auto-update mechanism improperly trusts these image labels to determine which system services to restart. If a user runs the malicious container and auto-update processes it, arbitrary system services are restarted with the user's privileges, potentially allowing an attacker to shut down the host system when Podman runs with administrative privileges.

### References

- https://access.redhat.com/security/cve/CVE-2026-121885 (`vdb-entry`, `x_refsource_REDHAT`)
- [RHBZ#2566844](https://bugzilla.redhat.com/show_bug.cgi?id=2566844) (`issue-tracking`, `x_refsource_REDHAT`)

## [CVE-2026-123876](https://tracker.security.nixos.org/suggestions/by-id/67433) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-123876))

**4.4 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:L/UI:N/S:U/C:L/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Podman: containers-common: containers-common: default seccomp af_vsock/netlink_audit deny rules bypassable via 32-bit truncation**
A flaw was found in the default seccomp profile used by Podman via containers-common. Deny rules for AF_VSOCK and NETLINK_AUDIT compared socket arguments with unmasked 64-bit equality. Because the kernel truncates those int arguments to 32 bits, setting upper bits can bypass the deny rules.

### References

- https://access.redhat.com/security/cve/CVE-2026-123876 (`x_refsource_REDHAT`, `vdb-entry`)
- [RHBZ#2566536](https://bugzilla.redhat.com/show_bug.cgi?id=2566536) (`x_refsource_REDHAT`, `issue-tracking`)
- https://github.com/podman-container-tools/container-libs/issues/1248
- https://github.com/podman-container-tools/container-libs/pull/1249
- https://www.openwall.com/lists/oss-security/2026/10/27/3

## Affected packages

- `podman` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+podman+in%3Atitle))
  - 6.1.4@master
  - 5.8.9@release-26.05
  - 6.1.4@release-26.11

## Affected package maintainers

@vdemeester, @saschagrunert

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/595183
