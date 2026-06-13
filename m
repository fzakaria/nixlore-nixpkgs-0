From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Qemu-kvm: heap buffer overflow in virtio-blk scsi request handling
Date: Sat, 13 Jun 2026 08:53:34 +0000
Message-ID: <531285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/531285
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1917)

## [CVE-2026-48914](https://nvd.nist.gov/vuln/detail/CVE-2026-48914)

**6.7 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:H/UI:N/S:C/C:N/I:L/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): High (H)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): High (H)

**Qemu-kvm: heap buffer overflow in virtio-blk scsi request handling**
A flaw was found in QEMU's virtio-blk device. The issue arises because the device does not properly validate the size of input descriptors before writing data. A malicious guest with high privileges could exploit this vulnerability by submitting a malformed virtio-blk SCSI request, leading to an out-of-bounds write in the host heap memory and a potential denial of service (DoS) for the QEMU process.

### References

- https://access.redhat.com/security/cve/CVE-2026-48914 (`x_refsource_REDHAT`, `vdb-entry`)
- [RHBZ#2488283](https://bugzilla.redhat.com/show_bug.cgi?id=2488283) (`x_refsource_REDHAT`, `issue-tracking`)
- https://lore.kernel.org/qemu-devel/20260526154957.1741622-1-stefanha@redhat.com/

### Affected packages

- `qemu_kvm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+qemu_kvm+in%3Atitle+-%3E+in%3Atitle))
  - 10.2.2@nixos-26.05
  - 10.2.2@nixos-unstable
Affected package maintainers: cc @alyssais

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/531285
