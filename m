From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: iSponsorBlockTV: SSRF via Malicious SSDP Response Spoofing in Local Device Discovery
Date: Sun, 06 Dec 2026 03:11:00 +0000
Message-ID: <598182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598182
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3781)

## [CVE-2026-77597](https://tracker.security.nixos.org/suggestions/by-id/73085) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-77597))

**3.5 LOW** | CVSS:3.1/AV:A/AC:L/PR:N/UI:R/S:U/C:N/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Adjacent (A)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Adjacent (A)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**iSponsorBlockTV: SSRF via Malicious SSDP Response Spoofing in Local Device Discovery**
iSponsorBlockTV is a SponsorBlock client for YouTube TV clients. Prior to 2.11.0, src/iSponsorBlockTV/dial_client.py trusts the SSDP LOCATION URL supplied by a local-network responder without validating its destination. During automatic discovery, this can cause an attacker-directed GET request and a constrained POST request to a path ending in /YouTube; the POST uses application-defined headers and an application-defined payload rather than attacker-selected request contents. The requests can reach internal services, but the detailed request behavior states that response data and errors are not returned to the attacker, making the demonstrated behavior blind SSRF with bounded integrity impact. This issue is fixed in version 2.11.0.

### References

- [https://github.com/dmunozv04/iSponsorBlockTV/releases/tag/v2.11.0](https://github.com/dmunozv04/iSponsorBlockTV/releases/tag/v2.11.0) (`x_refsource_MISC`)
- [https://github.com/dmunozv04/iSponsorBlockTV/security/advisories/GHSA-56v3-jrq2-4q9m](https://github.com/dmunozv04/iSponsorBlockTV/security/advisories/GHSA-56v3-jrq2-4q9m) (`x_refsource_CONFIRM`)
- [https://github.com/dmunozv04/iSponsorBlockTV/commit/7d315115f41523632588fb0b22d46d85807172b7](https://github.com/dmunozv04/iSponsorBlockTV/commit/7d315115f41523632588fb0b22d46d85807172b7) (`x_refsource_MISC`)

## Affected packages

- `isponsorblocktv` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+isponsorblocktv+in%3Atitle))
  - 2.11.0@master
  - 2.6.1@release-26.05
  - 2.11.0@release-26.11

## Affected package maintainers

@lukegb

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/598182
