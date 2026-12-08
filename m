From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenObserve through 1.2.0 CSV Formula Injection via RUM Log Message Export
Date: Tue, 08 Dec 2026 16:03:18 +0000
Message-ID: <599443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599443
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3911)

## [CVE-2026-145557](https://tracker.security.nixos.org/suggestions/by-id/85969) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-145557))

**2.3 LOW** | CVSS:4.0/AV:N/AC:H/AT:P/PR:N/UI:P/VC:L/VI:L/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
- Modified Vulnerable System Impact Availability (MVA): None (N)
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

**OpenObserve through 1.2.0 CSV Formula Injection via RUM Log Message Export**
OpenObserve through 1.2.0 contains a CSV formula injection vulnerability that allows unauthenticated attackers to plant spreadsheet formulas in exported Logs CSV files by submitting crafted RUM log messages. Attackers can use the public RUM client token to POST a log whose message begins with a formula to /rum/v1/{org_id}/logs, which executes when an analyst opens the exported CSV.

### References

- https://github.com/openobserve/openobserve/pull/15040 (`patch`, `issue-tracking`)
- https://github.com/openobserve/openobserve/issues/17437 (`issue-tracking`)
- https://openobserve.ai/docs/user-guide/data-exploration/rum/setup/ (`product`)
- [VulnCheck Advisory: OpenObserve through 1.2.0 CSV Formula Injection via RUM Log Message Export](https://www.vulncheck.com/advisories/openobserve-through-1.2.0-csv-formula-injection-via-rum-log-message-export) (`third-party-advisory`)
- https://github.com/openobserve/openobserve/blob/511456cd4a3169fc131b18ff3d8f59206df0ec5a/web/src/plugins/logs/SearchBar.vue#L3257-L3283 (`technical-description`)
- https://github.com/openobserve/openobserve/blob/511456cd4a3169fc131b18ff3d8f59206df0ec5a/src/api/ingest/src/request/rum/ingest.rs#L188-L218 (`technical-description`)

## Affected packages

- `openobserve` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openobserve+in%3Atitle))
  - 1.2.0@master
  - 0.91.1@release-26.05
  - 1.1.2@release-26.11
- `openobserve-ee` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openobserve-ee+in%3Atitle))
  - 1.2.0@master
  - 1.1.2@release-26.11

## Affected package maintainers

@happysalada, @EpicEric, @kashw2

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599443
