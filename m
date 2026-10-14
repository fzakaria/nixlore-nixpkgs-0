From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.oauthlib: security issues < 4.0.0
Date: Wed, 14 Oct 2026 10:34:02 +0000
Message-ID: <573963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/573963
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3016)

## [CVE-2026-49265](https://tracker.security.nixos.org/suggestions/by-id/53259) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-49265))

**6.8 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:R/S:U/C:H/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**OAuthLib: Timing Attack Vulnerability in PKCE code_verifier Comparison**
OAuthLib is an implementation of the OAuth request-signing logic for Python 3.6+. From 3.0.0 until 4.0.0, OAuthLib's PKCE checks in oauthlib/oauth2/rfc6749/grant_types/authorization_code.py compare attacker-supplied code_verifier values with stored challenges using ordinary string equality in code_challenge_method_plain and code_challenge_method_s256. Because the comparison can return after a length difference or the first mismatching character, repeated token endpoint measurements can reveal common-prefix timing information that could potentially allow recovery of the code_verifier, unauthorized access-token acquisition, and account takeover. Practical exploitation requires an intercepted, single-use authorization code and enough measurements to overcome real-world network noise; the local timing benchmark does not establish practical remote account takeover, so the weakness remains a defense-in-depth concern. This issue is fixed in version 4.0.0.

### References

- [https://github.com/oauthlib/oauthlib/security/advisories/GHSA-xpv3-w29h-x7cv](https://github.com/oauthlib/oauthlib/security/advisories/GHSA-xpv3-w29h-x7cv) (`x_refsource_CONFIRM`)
- [https://github.com/oauthlib/oauthlib/pull/963](https://github.com/oauthlib/oauthlib/pull/963) (`x_refsource_MISC`)
- [https://github.com/oauthlib/oauthlib/commit/74664d3fe037a354e180e305135c6bab1747a6b0](https://github.com/oauthlib/oauthlib/commit/74664d3fe037a354e180e305135c6bab1747a6b0) (`x_refsource_MISC`)
- [https://github.com/oauthlib/oauthlib/releases/tag/v4.0.0](https://github.com/oauthlib/oauthlib/releases/tag/v4.0.0) (`x_refsource_MISC`)
- [https://github.com/pypa/advisory-database/tree/main/vulns/oauthlib/PYSEC-2026-4114.yaml](https://github.com/pypa/advisory-database/tree/main/vulns/oauthlib/PYSEC-2026-4114.yaml) (`x_refsource_MISC`)

## [CVE-2026-49264](https://tracker.security.nixos.org/suggestions/by-id/54090) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-49264))

**6.1 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:C/C:L/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**OAuthLib: Unsafe JSONP callback injection in RevocationEndpoint allows arbitrary JavaScript response generation**
OAuthLib is an implementation of the OAuth request-signing logic for Python 3.6+. From 0.6.1 until 4.0.0, OAuthLib's RevocationEndpoint in oauthlib/oauth2/rfc6749/endpoints/revocation.py reflects an unvalidated callback request parameter into success and error response bodies when enable_jsonp=True. The callback can come from the query string or request body and is used without restricting it to a legal JavaScript function name. A browser application that loads the revocation response as trusted JSONP and permits attacker influence over callback can therefore execute attacker-controlled JavaScript in the including application's origin, with access to its DOM and script-accessible data. The feature is disabled by default, so only deployments that explicitly enable JSONP are affected. This issue is fixed in version 4.0.0.

### References

- [https://github.com/oauthlib/oauthlib/security/advisories/GHSA-hj66-6f7g-4r5v](https://github.com/oauthlib/oauthlib/security/advisories/GHSA-hj66-6f7g-4r5v) (`x_refsource_CONFIRM`)
- [https://github.com/oauthlib/oauthlib/pull/951](https://github.com/oauthlib/oauthlib/pull/951) (`x_refsource_MISC`)
- [https://github.com/oauthlib/oauthlib/commit/c888359f3c42bec235b2c5caab2069c9ed62457c](https://github.com/oauthlib/oauthlib/commit/c888359f3c42bec235b2c5caab2069c9ed62457c) (`x_refsource_MISC`)
- [https://github.com/oauthlib/oauthlib/releases/tag/v4.0.0](https://github.com/oauthlib/oauthlib/releases/tag/v4.0.0) (`x_refsource_MISC`)

## Affected packages

- `python313Packages.oauthlib` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.oauthlib+in%3Atitle+-%3E+in%3Atitle))
  - 3.3.1@master
  - 3.2.2@release-25.05
  - 3.3.1@release-25.11
  - 3.3.1@release-26.05
- `python314Packages.oauthlib` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.oauthlib+in%3Atitle+-%3E+in%3Atitle))
  - 3.3.1@master
  - 3.3.1@release-26.05

## Affected package maintainers

@prikhi

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/573963
