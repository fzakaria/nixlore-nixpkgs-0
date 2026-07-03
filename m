From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gimp: gimp: double-free in read_layer_block()
Date: Fri, 03 Jul 2026 20:00:06 +0000
Message-ID: <538216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538216
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2064)

## [CVE-2026-58381](https://nvd.nist.gov/vuln/detail/CVE-2026-58381)

**6.1 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:L/UI:R/S:U/C:L/I:L/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): High (H)

**Gimp: gimp: double-free in read_layer_block()**
A flaw was found in GIMP's PSP file format parser. A double-free condition occurs in the read_layer_block() function when processing a specially crafted PSP file. This could allow an attacker to cause memory corruption, potentially leading to denial of service or arbitrary code execution.

### References

- https://access.redhat.com/security/cve/CVE-2026-58381 (`x_refsource_REDHAT`, `vdb-entry`)
- [RHBZ#2496166](https://bugzilla.redhat.com/show_bug.cgi?id=2496166) (`issue-tracking`, `x_refsource_REDHAT`)
- https://gitlab.gnome.org/GNOME/gimp/-/commit/b22e147b
- https://gitlab.gnome.org/GNOME/gimp/-/issues/16207

### Affected packages

- `gimp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gimp+in%3Atitle+-%3E+in%3Atitle))
  - 3.0.8@nixos-26.05
  - 3.2.4@nixos-unstable
- `gimp3` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gimp3+in%3Atitle+-%3E+in%3Atitle))
  - 3.0.8@nixos-26.05
  - 3.2.4@nixos-unstable
Affected package maintainers: cc @jtojnar, @bddvlpr

### Additional comment
```
Needs some backports or patches for stable
```
# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/538216
