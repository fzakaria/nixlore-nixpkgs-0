From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gimp: security issues < 3.3.2
Date: Tue, 15 Sep 2026 06:31:04 +0000
Message-ID: <563459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563459
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org//issues/NIXPKGS-2026-2569)

## [CVE-2026-78465](https://nvd.nist.gov/vuln/detail/CVE-2026-78465)

**7.0 HIGH** | CVSS:3.1/AV:L/AC:H/PR:N/UI:R/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Gimp: integer overflow in pcx loader (planes=4) leads to heap overflow on 32-bit**
A flaw was found in the file-pcx plugin in GIMP, affecting 32-bit builds only. When processing a PCX image file, the plugin calculates memory allocation sizes based on the image dimensions and the number of color planes. If a crafted file sets the number of planes to 4 alongside sufficiently large dimensions, the calculation exceeds the 32-bit integer limit and overflows, resulting in an undersized heap-based buffer allocation. This integer overflow issue results in a heap-based buffer overflow when the plugin subsequently writes image data into the undersized buffer, causing memory corruption, potentially leading to arbitrary code execution or a denial of service.

### References

- https://access.redhat.com/security/cve/CVE-2026-78465 (`x_refsource_REDHAT`, `vdb-entry`)
- [RHBZ#2522057](https://bugzilla.redhat.com/show_bug.cgi?id=2522057) (`x_refsource_REDHAT`, `issue-tracking`)
- https://gitlab.gnome.org/GNOME/gimp/-/work_items/16578 (`exploit`)

### Affected packages

- `gimp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gimp+in%3Atitle+-%3E+in%3Atitle))
  - 3.0.8@nixos-26.05
  - 3.2.4@nixos-unstable
- `gimp3` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gimp3+in%3Atitle+-%3E+in%3Atitle))
  - 3.0.8@nixos-26.05
  - 3.2.4@nixos-unstable
Affected package maintainers: cc @bddvlpr, @jtojnar

### Additional comment
```
32 bits build only
```
## [CVE-2026-80101](https://nvd.nist.gov/vuln/detail/CVE-2026-80101)

**4.4 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:L/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**Gimp: multiple heap out-of-bounds reads in xwd loader from unrelated width and bytes-per-line validation**
A flaw was found in the file-xwd plugin in GIMP. When processing a specially crafted XWD image file, the plugin validates the image width and bytes-per-line parameters independently rather than ensuring their combined values are consistent with the allocated buffer size. This incorrect validation leads to improper bounds checking, causing a heap out-of-bounds read. This issue can result in an application crash, leading to a denial of service, or a limited information disclosure of heap memory contents into the produced image.

### References

- https://access.redhat.com/security/cve/CVE-2026-80101 (`vdb-entry`, `x_refsource_REDHAT`)
- [RHBZ#2523738](https://bugzilla.redhat.com/show_bug.cgi?id=2523738) (`issue-tracking`, `x_refsource_REDHAT`)
- https://gitlab.gnome.org/GNOME/gimp/-/work_items/16583

### Affected packages

- `gimp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gimp+in%3Atitle+-%3E+in%3Atitle))
  - 3.0.8@nixos-26.05
  - 3.2.4@nixos-unstable
- `gimp3` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gimp3+in%3Atitle+-%3E+in%3Atitle))
  - 3.0.8@nixos-26.05
  - 3.2.4@nixos-unstable
Affected package maintainers: cc @bddvlpr, @jtojnar

## [CVE-2026-79902](https://nvd.nist.gov/vuln/detail/CVE-2026-79902)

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

**Gimp: stack vla size underflow denial of service in seattle**
A flaw was found in the Seattle FilmWorks plugin in GIMP. When processing a specially crafted SFW image file, the plugin allocates a Variable-Length Array (VLA) on the stack without integer overflow checks, causing an unbounded stack allocation. This issue leads to an application crash, resulting in a denial of service.

### References

- https://access.redhat.com/security/cve/CVE-2026-79902 (`vdb-entry`, `x_refsource_REDHAT`)
- [RHBZ#2523512](https://bugzilla.redhat.com/show_bug.cgi?id=2523512) (`issue-tracking`, `x_refsource_REDHAT`)
- https://gitlab.gnome.org/GNOME/gimp/-/work_items/16582 (`exploit`)

### Affected packages

- `gimp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gimp+in%3Atitle+-%3E+in%3Atitle))
  - 3.0.8@nixos-26.05
  - 3.2.4@nixos-unstable
- `gimp3` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gimp3+in%3Atitle+-%3E+in%3Atitle))
  - 3.0.8@nixos-26.05
  - 3.2.4@nixos-unstable
Affected package maintainers: cc @jtojnar, @bddvlpr

## [CVE-2026-82328](https://nvd.nist.gov/vuln/detail/CVE-2026-82328)

**6.1 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:L/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Gimp: heap out-of-bounds read in ico loader via unvalidated used_clrs palette count**
A flaw was found in the file-ico plugin in GIMP. When processing a specially crafted ICO image file, the plugin does not properly validate the used_clrs (palette count) parameter. This incorrect validation leads to improper memory bounds checking, resulting in a heap out-of-bounds read. This issue can result in an application crash, leading to a denial of service or a limited information disclosure of heap memory contents.

### References

- https://access.redhat.com/security/cve/CVE-2026-82328 (`vdb-entry`, `x_refsource_REDHAT`)
- [RHBZ#2525612](https://bugzilla.redhat.com/show_bug.cgi?id=2525612) (`issue-tracking`, `x_refsource_REDHAT`)
- https://gitlab.gnome.org/GNOME/gimp/-/work_items/16585 (`exploit`)

### Affected packages

- `gimp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gimp+in%3Atitle+-%3E+in%3Atitle))
  - 3.0.8@nixos-26.05
  - 3.2.4@nixos-unstable
- `gimp3` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gimp3+in%3Atitle+-%3E+in%3Atitle))
  - 3.0.8@nixos-26.05
  - 3.2.4@nixos-unstable
Affected package maintainers: cc @bddvlpr, @jtojnar

## [CVE-2026-82343](https://nvd.nist.gov/vuln/detail/CVE-2026-82343)

**6.1 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:L/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Gimp: heap out-of-bounds read and stack out-of-bounds access in psd loader from channel-count handling**
A flaw was found in the file-psd plugin in GIMP. When processing a specially crafted PSD image file, the plugin does not properly validate the channel-count parameter. This incorrect validation leads to improper memory bounds checking, resulting in both a heap out-of-bounds read and a stack out-of-bounds access. This issue can result in an application crash, leading to a denial of service or a limited information disclosure of memory contents.

### References

- https://access.redhat.com/security/cve/CVE-2026-82343 (`vdb-entry`, `x_refsource_REDHAT`)
- [RHBZ#2525644](https://bugzilla.redhat.com/show_bug.cgi?id=2525644) (`issue-tracking`, `x_refsource_REDHAT`)
- https://gitlab.gnome.org/GNOME/gimp/-/work_items/16587

### Affected packages

- `gimp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gimp+in%3Atitle+-%3E+in%3Atitle))
  - 3.0.8@nixos-26.05
  - 3.2.4@nixos-unstable
- `gimp3` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gimp3+in%3Atitle+-%3E+in%3Atitle))
  - 3.0.8@nixos-26.05
  - 3.2.4@nixos-unstable
Affected package maintainers: cc @bddvlpr, @jtojnar

## [CVE-2026-82324](https://nvd.nist.gov/vuln/detail/CVE-2026-82324)

**6.1 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:L/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Gimp: heap out-of-bounds reads in iff/ilbm loader from ham row size mismatch and nplanes=0**
A flaw was found in the file-iff (IFF/ILBM) plugin in GIMP. When processing a specially crafted IFF/ILBM image file, the plugin does not properly validate the HAM row size and improperly handles cases where the number of color planes (nPlanes) is zero. This causes a row size mismatch that bypasses memory bounds checking, resulting in heap out-of-bounds reads. This issue can result in an application crash, leading to a denial of service or a limited information disclosure of heap memory contents.

### References

- https://access.redhat.com/security/cve/CVE-2026-82324 (`vdb-entry`, `x_refsource_REDHAT`)
- [RHBZ#2525609](https://bugzilla.redhat.com/show_bug.cgi?id=2525609) (`issue-tracking`, `x_refsource_REDHAT`)
- https://gitlab.gnome.org/GNOME/gimp/-/work_items/16584

### Affected packages

- `gimp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gimp+in%3Atitle+-%3E+in%3Atitle))
  - 3.0.8@nixos-26.05
  - 3.2.4@nixos-unstable
- `gimp3` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gimp3+in%3Atitle+-%3E+in%3Atitle))
  - 3.0.8@nixos-26.05
  - 3.2.4@nixos-unstable
Affected package maintainers: cc @bddvlpr, @jtojnar

## [CVE-2026-82330](https://nvd.nist.gov/vuln/detail/CVE-2026-82330)

**6.1 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:L/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Gimp: heap out-of-bounds read in pvr vq (compressed) decoder due to missing bounds check**
A flaw was found in the file-pvr plugin in GIMP. When processing a specially crafted PVR image file, the VQ (compressed) decoder does not properly perform memory bounds checking. This missing validation results in a heap out-of-bounds read. This issue can result in an application crash, leading to a denial of service or a limited information disclosure of heap memory contents.

### References

- https://access.redhat.com/security/cve/CVE-2026-82330 (`vdb-entry`, `x_refsource_REDHAT`)
- [RHBZ#2525615](https://bugzilla.redhat.com/show_bug.cgi?id=2525615) (`issue-tracking`, `x_refsource_REDHAT`)
- https://gitlab.gnome.org/GNOME/gimp/-/work_items/16586 (`exploit`)

### Affected packages

- `gimp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gimp+in%3Atitle+-%3E+in%3Atitle))
  - 3.0.8@nixos-26.05
  - 3.2.4@nixos-unstable
- `gimp3` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gimp3+in%3Atitle+-%3E+in%3Atitle))
  - 3.0.8@nixos-26.05
  - 3.2.4@nixos-unstable
Affected package maintainers: cc @bddvlpr, @jtojnar

## [CVE-2026-90948](https://nvd.nist.gov/vuln/detail/CVE-2026-90948)

**7.8 HIGH** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Gimp: gimp: heap-based buffer overflow in ico loader via integer overflow in embedded png dimensions**
A flaw was found in GIMP's ICO file loader. When processing an ICO file containing an embedded PNG image, an integer overflow can occur during the calculation of the required buffer size. This leads to an undersized buffer being allocated, causing a heap-based buffer overflow when the decoded pixel data is written. A remote attacker could exploit this by crafting a malicious ICO file, which, when opened, could lead to arbitrary code execution or a crash.

### References

- https://access.redhat.com/security/cve/CVE-2026-90948 (`vdb-entry`, `x_refsource_REDHAT`)
- [RHBZ#2533008](https://bugzilla.redhat.com/show_bug.cgi?id=2533008) (`issue-tracking`, `x_refsource_REDHAT`)
- https://gitlab.gnome.org/GNOME/gimp/-/work_items/16742

### Affected packages

- `gimp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gimp+in%3Atitle+-%3E+in%3Atitle))
  - 3.0.8@nixos-26.05
  - 3.2.4@nixos-unstable
- `gimp3` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gimp3+in%3Atitle+-%3E+in%3Atitle))
  - 3.0.8@nixos-26.05
  - 3.2.4@nixos-unstable
Affected package maintainers: cc @jtojnar, @bddvlpr

## [CVE-2026-90947](https://nvd.nist.gov/vuln/detail/CVE-2026-90947)

**7.8 HIGH** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Gimp: gimp: out-of-bounds write in lighting effects plugin via crafted preset file**
A flaw was found in GIMP. When processing a specially crafted lighting preset file, the Lighting Effects filter does not properly validate the number of light sources. This can lead to an out-of-bounds write, corrupting memory. An attacker could exploit this by convincing a user to open a malicious preset file, potentially causing a crash or enabling arbitrary code execution.

### References

- https://access.redhat.com/security/cve/CVE-2026-90947 (`vdb-entry`, `x_refsource_REDHAT`)
- [RHBZ#2533005](https://bugzilla.redhat.com/show_bug.cgi?id=2533005) (`issue-tracking`, `x_refsource_REDHAT`)
- https://gitlab.gnome.org/GNOME/gimp/-/work_items/16682

### Affected packages

- `gimp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gimp+in%3Atitle+-%3E+in%3Atitle))
  - 3.0.8@nixos-26.05
  - 3.2.4@nixos-unstable
- `gimp3` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gimp3+in%3Atitle+-%3E+in%3Atitle))
  - 3.0.8@nixos-26.05
  - 3.2.4@nixos-unstable
Affected package maintainers: cc @jtojnar, @bddvlpr

## [CVE-2026-90949](https://nvd.nist.gov/vuln/detail/CVE-2026-90949)

**7.8 HIGH** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Gimp: gimp: heap-based buffer overflow in psp loader due to selection-channel geometry mismatch**
A flaw was found in GIMP's PSP (Paint Shop Pro) file loader. When processing a compressed selection channel, a heap-based buffer overflow can occur due to a mismatch between the allocated buffer size and the amount of data decompressed. A remote attacker could exploit this vulnerability by crafting a malicious PSP file. Opening this file in GIMP could lead to a crash or arbitrary code execution.

### References

- https://access.redhat.com/security/cve/CVE-2026-90949 (`vdb-entry`, `x_refsource_REDHAT`)
- [RHBZ#2533013](https://bugzilla.redhat.com/show_bug.cgi?id=2533013) (`issue-tracking`, `x_refsource_REDHAT`)
- https://gitlab.gnome.org/GNOME/gimp/-/work_items/16753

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
Fixed in 3.3.2
```
# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/563459
