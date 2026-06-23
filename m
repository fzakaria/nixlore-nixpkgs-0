From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Libsoup: incomplete fix for cve-2026-2443: range suffix overflow in libsoup soupserver
Date: Tue, 23 Jun 2026 06:30:28 +0000
Message-ID: <534494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/534494
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1965)

## [CVE-2026-12549](https://nvd.nist.gov/vuln/detail/CVE-2026-12549)

**4.8 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:L/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**Libsoup: incomplete fix for cve-2026-2443: range suffix overflow in libsoup soupserver**
The fix for CVE-2026-2443 was regressed by a subsequent rework commit that replaced specific overflow checks with a general signed comparison. When a client sends a Range request with a suffix length exceeding the content size, the resulting negative start value is not properly clamped, leading to malformed HTTP 206 responses and log flooding.

### References

- https://access.redhat.com/security/cve/CVE-2026-12549 (`vdb-entry`, `x_refsource_REDHAT`)
- [cve-2026-0716](https://access.redhat.com/security/cve/cve-2026-0716) (`x_refsource_REDHAT`, `technical-description`)
- [RHBZ#2489999](https://bugzilla.redhat.com/show_bug.cgi?id=2489999) (`x_refsource_REDHAT`, `issue-tracking`)
- https://gitlab.gnome.org/GNOME/libsoup/-/work_items/516

### Affected packages

- `libsoup_3` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+libsoup_3+in%3Atitle+-%3E+in%3Atitle))
  - 3.6.6@nixos-26.05
  - 3.6.6@nixos-unstable
Affected package maintainers: cc @jtojnar, @bobby285271, @hedning, @7c6f434c, @dasj19

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/534494
