From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Accountsservice: accountsservice: arbitrary file read via seticonfile for systemd-homed users
Date: Sat, 25 Jul 2026 16:50:42 +0000
Message-ID: <545684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545684
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2280)

## [CVE-2026-16743](https://nvd.nist.gov/vuln/detail/CVE-2026-16743)

**5.5 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:L/UI:N/S:U/C:H/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Accountsservice: accountsservice: arbitrary file read via seticonfile for systemd-homed users**
A flaw was found in accountsservice. The systemd-homed code path for SetIconFile opens a user-supplied filename as root without the validation and privilege drop performed by the classic handler. A local attacker with a systemd-homed-managed account can read arbitrary files accessible to the accounts-daemon process.

### References

- https://access.redhat.com/security/cve/CVE-2026-16743 (`x_refsource_REDHAT`, `vdb-entry`)
- [RHBZ#2506381](https://bugzilla.redhat.com/show_bug.cgi?id=2506381) (`issue-tracking`, `x_refsource_REDHAT`)
- https://gitlab.freedesktop.org/accountsservice/accountsservice/-/work_items/138 (`exploit`)

### Affected packages

- `accountsservice` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+accountsservice+in%3Atitle+-%3E+in%3Atitle))
  - 23.13.9@nixos-26.05
  - 26.13.3@nixos-unstable
Affected package maintainers: cc @jtojnar, @pSub

### Additional comment
```
Fixed in 26.26.9

https://gitlab.freedesktop.org/accountsservice/accountsservice/-/work_items/138#note_3536647
```
# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/545684
