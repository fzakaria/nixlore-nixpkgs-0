From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Poppler: integer overflow in poppler splashoutputdev::tilingpatternfill leads to heap buffer overflow via unchecked dimension multiplication
Date: Tue, 02 Jun 2026 07:01:24 +0000
Message-ID: <527015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527015
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-10118](https://nvd.nist.gov/vuln/detail/CVE-2026-10118)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1831)
- affected package maintainers: cc @jtojnar, @ttuegel

## Description

A flaw was found in Poppler's Splash backend. A remote attacker could exploit this vulnerability by crafting a malicious PDF file that, when rendered, triggers an integer overflow in the `tilingPatternFill` function. This overflow leads to an undersized heap memory allocation, allowing a subsequent out-of-bounds write. Successful exploitation could result in arbitrary code execution, information disclosure, or denial of service within the context of the application processing the PDF.

## References

- https://access.redhat.com/security/cve/CVE-2026-10118 (`vdb-entry`, `x_refsource_REDHAT`)
- [RHBZ#2460428](https://bugzilla.redhat.com/show_bug.cgi?id=2460428) (`issue-tracking`, `x_refsource_REDHAT`)
- https://gitlab.freedesktop.org/poppler/poppler/-/work_items/1715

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

Affected packages
- `poppler` (25.10.0@nixos-25.11, 25.10.0@nixos-unstable)
- `poppler_gi` (25.10.0@nixos-25.11, 25.10.0@nixos-unstable)
- `poppler_min` (25.10.0@nixos-25.11, 25.10.0@nixos-unstable)
- `poppler-utils` (25.10.0@nixos-25.11, 25.10.0@nixos-unstable)

## Additional comment
```
Patch: https://gitlab.freedesktop.org/poppler/poppler/-/commit/8352264766652b98336e92359a70b3161a9ab97a
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/527015
