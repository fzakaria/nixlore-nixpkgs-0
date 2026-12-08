From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gtk-vnc: integer overflow in cursor handling leads to heap buffer overflow
Date: Tue, 08 Dec 2026 14:08:05 +0000
Message-ID: <599298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599298
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3822)

## [CVE-2026-142107](https://tracker.security.nixos.org/suggestions/by-id/83615) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-142107))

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

**Gtk-vnc: integer overflow in cursor handling leads to heap buffer overflow**
A flaw was found in gtk-vnc. A malicious Virtual Network Computing (VNC) server can exploit an integer overflow vulnerability when processing server-sent cursor data during a client connection. This issue causes an undersized memory buffer to be allocated, leading to a heap-based buffer overflow that can result in a Denial of Service (DoS) or potential memory corruption on the client system.

### References

- https://gitlab.gnome.org/GNOME/gtk-vnc/-/issues/38
- [RHBZ#2588666](https://bugzilla.redhat.com/show_bug.cgi?id=2588666) (`x_refsource_REDHAT`, `issue-tracking`)
- https://access.redhat.com/security/cve/CVE-2026-142107 (`vdb-entry`, `x_refsource_REDHAT`)

### Additional comment
```
Patch: https://gitlab.gnome.org/GNOME/gtk-vnc/-/commit/7e4b8fed5eb18a9faaaf0d99c31da403982699c6
```
## Affected packages

- `gtk-vnc` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gtk-vnc+in%3Atitle))
  - 1.6.0@master
  - 1.5.0@release-26.05
  - 1.6.0@release-26.11

## Affected package maintainers

@7c6f434c

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599298
