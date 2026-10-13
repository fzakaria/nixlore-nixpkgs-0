From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mutter: mutter: client-triggered use-after-free in wayland color-management icc image description path
Date: Tue, 13 Oct 2026 16:57:04 +0000
Message-ID: <573678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/573678
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3007)

## [CVE-2026-108094](https://tracker.security.nixos.org/suggestions/by-id/51863) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-108094))

**7.8 HIGH** | CVSS:3.1/AV:L/AC:L/PR:L/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Mutter: mutter: client-triggered use-after-free in wayland color-management icc image description path**
A use-after-free flaw was found in mutter in the Wayland color-management ICC image-description path. A local attacker who can run a malicious Wayland client can destroy a wp_image_description_v1 resource while an asynchronous ICC file read is still in progress. When the read completes, the compositor uses the freed wl_resource, writes into freed memory, and frees a pointer derived from that memory. This can crash the GNOME session and may allow arbitrary code execution within the compositor process.

### References

- https://access.redhat.com/security/cve/CVE-2026-108094 (`x_refsource_REDHAT`, `vdb-entry`)
- [RHBZ#2549511](https://bugzilla.redhat.com/show_bug.cgi?id=2549511) (`issue-tracking`, `x_refsource_REDHAT`)

### Additional comment
```
Patch: https://gitlab.gnome.org/GNOME/mutter/-/commit/86141ab75b23f10f8b79a2d5fda1d4c1d20c61e2
```
## Affected packages

- `mutter` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+mutter+in%3Atitle+-%3E+in%3Atitle))
  - 50.4@master
  - 48.3.1@release-25.05
  - 49.4@release-25.11
  - 50.5@release-26.05
- `mutter46` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+mutter46+in%3Atitle+-%3E+in%3Atitle))
  - 46.8@release-25.05
  - 46.8@release-25.11
- `mutter48` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+mutter48+in%3Atitle+-%3E+in%3Atitle))
  - 48.7@master
  - 48.7@release-26.05
- `pantheon.mutter` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pantheon.mutter+in%3Atitle+-%3E+in%3Atitle))
  - 48.7@master
  - 46.8@release-25.05
  - 46.8@release-25.11
  - 48.7@release-26.05

## Affected package maintainers

@jtojnar, @amz-x, @davidak, @bobby285271, @thunze, @nekowinston, @theCapypara

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/573678
