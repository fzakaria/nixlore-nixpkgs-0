From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ntopng: Stack buffer overflow (write) in nDPI custom category detection allows remote code execution via crafted network packets
Date: Sat, 07 Nov 2026 11:53:01 +0000
Message-ID: <584421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584421
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3381)

## [CVE-2026-97371](https://tracker.security.nixos.org/suggestions/by-id/66901) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-97371))

**5.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**ntopng: Stack buffer overflow (write) in nDPI custom category detection allows remote code execution via crafted network packets**
ntopng is a web-based network traffic monitoring application. Prior to 6.7.260721, ndpi_get_custom_category_match writes a four-byte nDPI protocol-category value through a pointer to the two-byte id variable in IpAddress::reloadBlacklist in src/IpAddress.cpp during packet dissection and host initialization. A remote unauthenticated attacker on a monitored network segment can send packets that match custom-category rules, causing stack corruption and denial of service without user interaction. This issue is fixed in version 6.7.260721.

### References

- [https://github.com/ntop/ntopng/security/advisories/GHSA-26jm-9qfw-89w7](https://github.com/ntop/ntopng/security/advisories/GHSA-26jm-9qfw-89w7) (`exploit`, `x_refsource_CONFIRM`)
- [https://github.com/ntop/ntopng/commit/96acb6187950a6a49ca827e49973c3e0c27ea664](https://github.com/ntop/ntopng/commit/96acb6187950a6a49ca827e49973c3e0c27ea664) (`x_refsource_MISC`)

## Affected packages

- `ntopng` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+ntopng+in%3Atitle))
  - 7.0@master
  - 6.6@release-26.05

## Affected package maintainers

@bjornfor

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/584421
