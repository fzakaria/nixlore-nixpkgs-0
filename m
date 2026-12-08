From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Avahi through 0.9-rc5 Resource Exhaustion via EntryGroup.AddService AVAHI_PUBLISH_UPDATE
Date: Tue, 08 Dec 2026 15:49:55 +0000
Message-ID: <599391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599391
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3873)

## [CVE-2026-145354](https://tracker.security.nixos.org/suggestions/by-id/85424) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-145354))

**6.8 MEDIUM** | CVSS:4.0/AV:L/AC:L/AT:N/PR:L/UI:N/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): High (H)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): Negligible (N)
- Modified Subsequent System Impact Availability (MSA): Negligible (N)
- Safety (S): Not Defined (X)
- Automatable (AU): Not Defined (X)
- Recovery (R): Not Defined (X)
- Value Density (V): Not Defined (X)
- Vulnerability Response Effort (RE): Not Defined (X)
- Provider Urgency (U): Not Defined (X)
- Confidentiality Req. (CR): Not Defined (X)
- Integrity Req. (IR): Not Defined (X)
- Availability Req. (AR): Not Defined (X)
- Exploit Maturity (E): Not Defined (X)

**Avahi through 0.9-rc5 Resource Exhaustion via EntryGroup.AddService AVAHI_PUBLISH_UPDATE**
Avahi through 0.9-rc5 contains an uncontrolled resource allocation vulnerability that allows local users to bypass the per-group entry limit by calling EntryGroup.AddService with AVAHI_PUBLISH_UPDATE. Attackers can repeatedly call AddService with flag 64 on an uncommitted entry group to grow avahi-daemon memory until the OOM killer terminates it, denying mDNS/DNS-SD service.

### References

- https://github.com/avahi/avahi (`product`)
- https://github.com/avahi/avahi/issues/1031 (`exploit`, `issue-tracking`)
- https://github.com/avahi/avahi/blob/v0.9-rc5/avahi-core/entry.c#L627-L685 (`technical-description`)
- https://github.com/avahi/avahi/blob/v0.9-rc5/avahi-daemon/dbus-entry-group.c#L190-L207 (`technical-description`)
- [VulnCheck Advisory: Avahi through 0.9-rc5 Resource Exhaustion via EntryGroup.AddService AVAHI_PUBLISH_UPDATE](https://www.vulncheck.com/advisories/avahi-through-0.9-rc5-resource-exhaustion-via-entrygroup-addservice-avahi-publish-update) (`third-party-advisory`)

## Affected packages

- `avahi` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+avahi+in%3Atitle))
  - 0.8@master
  - 0.8@release-26.05
  - 0.8@release-26.11
- `python313Packages.avahi` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.avahi+in%3Atitle))
  - 0.8@master
  - 0.8@release-26.05
  - 0.8@release-26.11
- `python314Packages.avahi` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.avahi+in%3Atitle))
  - 0.8@master
  - 0.8@release-26.05
  - 0.8@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599391
