From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: QuestDB through 10.2.0 HTTP Response Header Injection via /exp filename Parameter
Date: Tue, 08 Dec 2026 14:05:45 +0000
Message-ID: <599292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599292
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3816)

## [CVE-2026-142336](https://tracker.security.nixos.org/suggestions/by-id/83461) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-142336))

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:P/VC:N/VI:L/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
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

**QuestDB through 10.2.0 HTTP Response Header Injection via /exp filename Parameter**
QuestDB through 10.2.0 contains an HTTP response header injection vulnerability in the /exp export endpoint that copies the filename parameter into the Content-Disposition header unsanitized. Attackers can lure users into opening crafted /exp links with encoded CRLF sequences to inject arbitrary response headers such as Set-Cookie from the QuestDB origin.

### References

- https://github.com/questdb/questdb/pull/8390 (`patch`, `issue-tracking`)
- https://github.com/questdb/questdb/commit/e28cef35f65a3eb85262ad151f4293232cbd82c9 (`patch`)
- [VulnCheck Advisory: QuestDB through 10.2.0 HTTP Response Header Injection via /exp filename Parameter](https://www.vulncheck.com/advisories/questdb-through-10.2.0-http-response-header-injection-via-exp-filename-parameter) (`third-party-advisory`)
- https://github.com/questdb/questdb/blob/10.2.0/core/src/main/java/io/questdb/cutlass/http/processors/ExportQueryProcessor.java#L1118-L1122 (`technical-description`)
- https://github.com/questdb/questdb/blob/10.2.0/core/src/main/java/io/questdb/cutlass/http/processors/ExportQueryProcessor.java#L1393-L1395 (`technical-description`)

## Affected packages

- `questdb` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+questdb+in%3Atitle))
  - 10.2.0@master
  - 9.3.5@release-26.05
  - 10.2.0@release-26.11

## Affected package maintainers

@jakub-pravda

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599292
