From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gimp: signed integer overflow in file-sgi (sgi-lib) causes the plugin to crash on rle sgi images
Date: Tue, 28 Jul 2026 13:02:10 +0000
Message-ID: <546668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546668
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2284)

## [CVE-2026-66757](https://nvd.nist.gov/vuln/detail/CVE-2026-66757)

**5.5 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Gimp: signed integer overflow in file-sgi (sgi-lib) causes the plugin to crash on rle sgi images**
A flaw was found in the file-sgi plugin in GIMP. When processing an RLE-compressed SGI image, the plugin allocates memory for a row table. The image header dimensions (ysize and zsize) are read as 16-bit unsigned integers. If a crafted file sets both dimensions to their maximum value (65535), the multiplication ysize * zsize overflows the standard 32-bit int boundary before being passed to calloc. This integer overflow issue results in undefined behavior, aborting the plugin and causing a denial of service.

### References

- https://access.redhat.com/security/cve/CVE-2026-66757 (`x_refsource_REDHAT`, `vdb-entry`)
- [RHBZ#2507465](https://bugzilla.redhat.com/show_bug.cgi?id=2507465) (`issue-tracking`, `x_refsource_REDHAT`)
- https://gitlab.gnome.org/GNOME/gimp/-/work_items/16494 (`exploit`)

### Affected packages

- `gimp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gimp+in%3Atitle+-%3E+in%3Atitle))
  - 3.0.8@nixos-26.05
  - 3.2.4@nixos-unstable
- `gimp2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gimp2+in%3Atitle+-%3E+in%3Atitle))
  - 2.10.38@nixos-26.05
  - 2.10.38@nixos-unstable
- `gimp3` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gimp3+in%3Atitle+-%3E+in%3Atitle))
  - 3.0.8@nixos-26.05
  - 3.2.4@nixos-unstable
Affected package maintainers: cc @jtojnar, @bddvlpr

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/546668
