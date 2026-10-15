From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Evolution-data-server: local file disclosure via attach file:// uris
Date: Thu, 15 Oct 2026 09:56:20 +0000
Message-ID: <574388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574388
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3055)

## [CVE-2026-110777](https://tracker.security.nixos.org/suggestions/by-id/54668) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-110777))

**5.7 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:R/S:U/C:H/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Evolution-data-server: local file disclosure via attach file:// uris**
A flaw was found in evolution-data-server. Calendar events containing a file:// URI in their ATTACH property automatically read the targeted local file, base64-encode its contents and upload it back to the server when the event is saved. There are no file path restrictions or checks to verify whether the attachment originally came from the server or was added locally. This allows an attacker with access to a shared CalDAV calendar to exfiltrate arbitrary files the user has access to when interacting with malicious calendar events.

### References

- https://access.redhat.com/security/cve/CVE-2026-110777 (`vdb-entry`, `x_refsource_REDHAT`)
- [RHBZ#2552693](https://bugzilla.redhat.com/show_bug.cgi?id=2552693) (`issue-tracking`, `x_refsource_REDHAT`)
- https://gitlab.gnome.org/GNOME/evolution-data-server/-/issues/672

## Affected packages

- `evolution-data-server` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+evolution-data-server+in%3Atitle+-%3E+in%3Atitle))
  - 3.60.2@master
  - 3.58.3@release-25.11
  - 3.60.2@release-26.05
- `evolution-data-server-gtk4` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+evolution-data-server-gtk4+in%3Atitle+-%3E+in%3Atitle))
  - 3.60.2@master
  - 3.58.3@release-25.11
  - 3.60.2@release-26.05

## Affected package maintainers

@jtojnar, @bobby285271, @thunze, @nekowinston, @theCapypara

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/574388
