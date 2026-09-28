From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flatpak: security issues < 1.18.1
Date: Mon, 28 Sep 2026 09:21:45 +0000
Message-ID: <567800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/567800
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2785)

## [CVE-2026-96281](https://nvd.nist.gov/vuln/detail/CVE-2026-96281)

**6.2 MEDIUM** | CVSS:3.1/AV:P/AC:H/PR:L/UI:R/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Physical (P)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Physical (P)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Flatpak: flatpak: unprivileged active user can bypass anti-downgrade checks for system apps/runtimes**
On a multi-user system, a user with an active local login session could downgrade a system-wide Flatpak app to an older version by removing the app's remote ref via the unprivileged system-helper RemoveLocalRef method, causing the anti-downgrade check to fail to find a reference date. A malicious local user could use this to expose other users of the same system to an app version with unfixed vulnerabilities.

### References

- https://access.redhat.com/security/cve/CVE-2026-96281 (`vdb-entry`, `x_refsource_REDHAT`)
- [RHBZ#2539421](https://bugzilla.redhat.com/show_bug.cgi?id=2539421) (`issue-tracking`, `x_refsource_REDHAT`)
- https://github.com/flatpak/flatpak/security/advisories/GHSA-q4gr-vc25-57m5

### Affected packages

- `flatpak` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+flatpak+in%3Atitle+-%3E+in%3Atitle))

## [CVE-2026-96282](https://nvd.nist.gov/vuln/detail/CVE-2026-96282)

**3.1 LOW** | CVSS:3.1/AV:N/AC:H/PR:N/UI:R/S:U/C:N/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Flatpak: flatpak: extension metadata path traversal file existence oracle**
A malicious Flatpak extension can probe the host filesystem to determine what files and directories exist at arbitrary paths, and host directory listings can be disclosed to sandboxed applications using the extension. Additionally, unvalidated extension metadata can cause extension content to be mounted at unintended locations inside the sandbox.

### References

- https://access.redhat.com/security/cve/CVE-2026-96282 (`x_refsource_REDHAT`, `vdb-entry`)
- [RHBZ#2539422](https://bugzilla.redhat.com/show_bug.cgi?id=2539422) (`issue-tracking`, `x_refsource_REDHAT`)
- https://github.com/flatpak/flatpak/security/advisories/GHSA-w69g-9x8j-7p8f

### Affected packages

- `flatpak` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+flatpak+in%3Atitle+-%3E+in%3Atitle))

## [CVE-2026-96280](https://nvd.nist.gov/vuln/detail/CVE-2026-96280)

**7.5 HIGH** | CVSS:3.1/AV:N/AC:H/PR:N/UI:R/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Flatpak: flatpak: buffer overflow in oci delta stream path names on 32-bit systems**
The OCI delta stream parser read sizes as guint64 but passed them to GLib I/O and allocation functions expecting gsize (32 bits on 32-bit systems), causing undersized allocations while subsequent operations use the original 64-bit size, leading to heap buffer overflows. An attacker controlling an OCI registry can craft a delta stream that triggers this during flatpak install/update, potentially achieving code execution on 32-bit systems.

### References

- https://access.redhat.com/security/cve/CVE-2026-96280 (`x_refsource_REDHAT`, `vdb-entry`)
- [RHBZ#2539419](https://bugzilla.redhat.com/show_bug.cgi?id=2539419) (`issue-tracking`, `x_refsource_REDHAT`)
- https://github.com/flatpak/flatpak/security/advisories/GHSA-jr92-2v97-wgvc

### Affected packages

- `flatpak` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+flatpak+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @getchoo

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/567800
