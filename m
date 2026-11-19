From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wavelog has unauthenticated SQL injection in the OQRS callsign log search
Date: Thu, 19 Nov 2026 12:32:17 +0000
Message-ID: <590424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590424
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3559)

## [CVE-2026-55508](https://tracker.security.nixos.org/suggestions/by-id/74908) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-55508))

**9.4 CRITICAL** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:H/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): Low (L)

**Wavelog has unauthenticated SQL injection in the OQRS callsign log search**
Wavelog is web-based amateur radio logging software. Prior to 2.5, the callsign parameter accepted by POST /oqrs/search_log in application/controllers/Oqrs.php search_log() reaches application/models/Oqrs_model.php search_log(), where it is concatenated directly into a raw SQL WHERE clause without parameter binding. An unauthenticated remote attacker can use UNION-based SQL injection to read arbitrary application database records, including account data, password hashes, API keys, station credentials, reset tokens, QSO data, and station metadata. Disclosure of password reset tokens can be combined with the forgot_password workflow to take over accounts, including administrator accounts. This issue is fixed in version 2.5.

### References

- [https://github.com/wavelog/wavelog/security/advisories/GHSA-rrrq-ch2q-pqmp](https://github.com/wavelog/wavelog/security/advisories/GHSA-rrrq-ch2q-pqmp) (`x_refsource_CONFIRM`)
- [https://github.com/wavelog/wavelog/pull/3293](https://github.com/wavelog/wavelog/pull/3293) (`x_refsource_MISC`)
- [https://github.com/wavelog/wavelog/commit/b65ecbfad21f4c14a4ae225b9f804c756701698c](https://github.com/wavelog/wavelog/commit/b65ecbfad21f4c14a4ae225b9f804c756701698c) (`x_refsource_MISC`)
- [https://github.com/wavelog/wavelog/releases/tag/2.5](https://github.com/wavelog/wavelog/releases/tag/2.5) (`x_refsource_MISC`)

## Affected packages

- `wavelog` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wavelog+in%3Atitle))
  - 3.2.5@master
  - 2.4.2@release-26.05

## Affected package maintainers

@ethancedwards8

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/590424
