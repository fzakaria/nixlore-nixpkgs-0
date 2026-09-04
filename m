From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gfs2-utils: gfs2-utils: stack overflow via alloca(1<<di_depth) in hash table traversal
Date: Fri, 04 Sep 2026 08:58:03 +0000
Message-ID: <559821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/559821
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org//issues/NIXPKGS-2026-2506)

## [CVE-2026-71219](https://nvd.nist.gov/vuln/detail/CVE-2026-71219)

**4.7 MEDIUM** | CVSS:3.1/AV:L/AC:H/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Gfs2-utils: gfs2-utils: stack overflow via alloca(1<<di_depth) in hash table traversal**
A stack overflow vulnerability was found in gfs2-utils. The hash table traversal code in metawalk.c uses alloca() with an exponentially-derived size from the untrusted on-disk di_depth field without bounds validation. A crafted GFS2 filesystem image with a large di_depth value causes stack exhaustion and a denial of service when processed by fsck.gfs2, gfs2_edit, or savemeta.

### References

- https://access.redhat.com/security/cve/CVE-2026-71219 (`vdb-entry`, `x_refsource_REDHAT`)
- [RHBZ#2507750](https://bugzilla.redhat.com/show_bug.cgi?id=2507750) (`issue-tracking`, `x_refsource_REDHAT`)

### Affected packages

- `gfs2-utils` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gfs2-utils+in%3Atitle+-%3E+in%3Atitle))
  - 3.6.1@nixos-26.05
  - 3.6.1@nixos-unstable
Affected package maintainers: cc @alyssais

### Additional comment
```
No upstream fix as of 2026-09-04
```
# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/559821
