From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zitadel: security issues < 4.15.3
Date: Wed, 15 Jul 2026 07:04:56 +0000
Message-ID: <542115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542115
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2152)

## [CVE-2026-56665](https://nvd.nist.gov/vuln/detail/CVE-2026-56665)

**4.2 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:L/UI:N/S:U/C:L/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**ZITADEL: Missing Token Expiration (`exp`) Validation in JWT IdP Provider**
ZITADEL is an open source identity management platform. Prior to 3.4.12 and 4.15.2, ZITADEL is an open source identity management platform. From 3.0.0-rc.1 through 3.4.11 and from 4.0.0-rc.1 through 4.15.1, ZITADEL's external JWT Identity Provider validation in internal/idp/providers/jwt/session.go skips expiration handling when an incoming token omits the exp claim, allowing a token from a trusted issuer to be treated as valid without an automatic expiration window. This issue is fixed in versions 3.4.12 and 4.15.2.

### References

- [https://github.com/zitadel/zitadel/security/advisories/GHSA-v77h-2w3m-94hx](https://github.com/zitadel/zitadel/security/advisories/GHSA-v77h-2w3m-94hx) (`x_refsource_CONFIRM`)
- [https://github.com/zitadel/zitadel/commit/4925fab849d39a88674485d937b79e54318b48a8](https://github.com/zitadel/zitadel/commit/4925fab849d39a88674485d937b79e54318b48a8) (`x_refsource_MISC`)
- [https://github.com/zitadel/zitadel/commit/d1c3aa84af8fcb0f33910ada30b866f4afb551ac](https://github.com/zitadel/zitadel/commit/d1c3aa84af8fcb0f33910ada30b866f4afb551ac) (`x_refsource_MISC`)
- [https://github.com/zitadel/zitadel/releases/tag/v3.4.12](https://github.com/zitadel/zitadel/releases/tag/v3.4.12) (`x_refsource_MISC`)
- [https://github.com/zitadel/zitadel/releases/tag/v4.15.2](https://github.com/zitadel/zitadel/releases/tag/v4.15.2) (`x_refsource_MISC`)

### Affected packages

- `zitadel` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+zitadel+in%3Atitle+-%3E+in%3Atitle))
  - 2.71.7@nixos-26.05
  - 2.71.7@nixos-unstable
Affected package maintainers: cc @nrabulinski

## [CVE-2026-56667](https://nvd.nist.gov/vuln/detail/CVE-2026-56667)

**7.3 HIGH** | CVSS:3.1/AV:N/AC:H/PR:H/UI:R/S:C/C:H/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): High (H)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): High (H)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**ZITADEL: Stored XSS via Default URI Redirect in Login V2**
ZITADEL is an open source identity management platform. Prior to 4.15.3, ZITADEL Login V2 OIDC and SAML FailedPrecondition error paths return loginSettings.defaultRedirectUri to router.push without applying the isSafeRedirectUri check, allowing an organization or instance administrator to store a javascript or data URI that can execute in a user's browser when an affected login error path is reached. This issue is fixed in version 4.15.3.

### References

- [https://github.com/zitadel/zitadel/security/advisories/GHSA-5wcj-9wj4-j65h](https://github.com/zitadel/zitadel/security/advisories/GHSA-5wcj-9wj4-j65h) (`x_refsource_CONFIRM`)
- [https://github.com/zitadel/zitadel/commit/038265925a3b05ac1df8aad461ab071983e9eb85](https://github.com/zitadel/zitadel/commit/038265925a3b05ac1df8aad461ab071983e9eb85) (`x_refsource_MISC`)
- [https://github.com/zitadel/zitadel/releases/tag/v4.15.3](https://github.com/zitadel/zitadel/releases/tag/v4.15.3) (`x_refsource_MISC`)

### Affected packages

- `zitadel` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+zitadel+in%3Atitle+-%3E+in%3Atitle))
  - 2.71.7@nixos-26.05
  - 2.71.7@nixos-unstable
Affected package maintainers: cc @nrabulinski

## [CVE-2026-55672](https://nvd.nist.gov/vuln/detail/CVE-2026-55672)

**7.4 HIGH** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:H/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**ZITADEL: Missing client_id binding in OIDC authorization code exchange and refresh token flows (RFC 6749 Section 4.1.3 violation)**
ZITADEL is an open source identity management platform. Prior to 3.4.12 and 4.15.2, ZITADEL's OAuth2 and OIDC CodeExchange, RefreshToken, and device token flows fail to verify that the requesting client matches the client that initiated the authorization flow, allowing intercepted grants or refresh tokens to be exchanged under a different client. This issue is fixed in versions 3.4.12 and 4.15.2.

### References

- [https://github.com/zitadel/zitadel/security/advisories/GHSA-xqxv-4jc2-x56x](https://github.com/zitadel/zitadel/security/advisories/GHSA-xqxv-4jc2-x56x) (`x_refsource_CONFIRM`)
- [https://github.com/zitadel/zitadel/commit/562403079a98cf2059cdac11865a45e2f285be71](https://github.com/zitadel/zitadel/commit/562403079a98cf2059cdac11865a45e2f285be71) (`x_refsource_MISC`)
- [https://github.com/zitadel/zitadel/commit/5b1708e0e650398f0ebc3341714f0798b0118917](https://github.com/zitadel/zitadel/commit/5b1708e0e650398f0ebc3341714f0798b0118917) (`x_refsource_MISC`)
- [https://github.com/zitadel/zitadel/releases/tag/v3.4.12](https://github.com/zitadel/zitadel/releases/tag/v3.4.12) (`x_refsource_MISC`)
- [https://github.com/zitadel/zitadel/releases/tag/v4.15.2](https://github.com/zitadel/zitadel/releases/tag/v4.15.2) (`x_refsource_MISC`)

### Affected packages

- `zitadel` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+zitadel+in%3Atitle+-%3E+in%3Atitle))
  - 2.71.7@nixos-26.05
  - 2.71.7@nixos-unstable
Affected package maintainers: cc @nrabulinski

## [CVE-2026-55671](https://nvd.nist.gov/vuln/detail/CVE-2026-55671)

**2.3 LOW** | CVSS:4.0/AV:N/AC:L/AT:P/PR:L/UI:N/VC:L/VI:L/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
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

**ZITADEL: Server-Side Request Forgery (SSRF) and Denylist Bypass in Outgoing HTTP Components**
ZITADEL is an open source identity management platform. From 4.0.0-rc.1 through 4.15.1, ZITADEL's HTTP notification channels, OIDC BackChannel Logout, and SAML metadata URL fetches do not consistently validate user-defined URLs against protected denylist handling, allowing server-side requests to loopback, internal IP, link-local, or redirected endpoints through DNS rebinding, redirects, or protocol downgrades. This issue is fixed in version 4.15.2.

### References

- [https://github.com/zitadel/zitadel/security/advisories/GHSA-29jh-8cfq-rr8x](https://github.com/zitadel/zitadel/security/advisories/GHSA-29jh-8cfq-rr8x) (`x_refsource_CONFIRM`)
- [https://github.com/zitadel/zitadel/commit/b6f78086913b8d916bce9ab2e049ab0d84f947fd](https://github.com/zitadel/zitadel/commit/b6f78086913b8d916bce9ab2e049ab0d84f947fd) (`x_refsource_MISC`)
- [https://github.com/zitadel/zitadel/releases/tag/v4.15.2](https://github.com/zitadel/zitadel/releases/tag/v4.15.2) (`x_refsource_MISC`)

### Affected packages

- `zitadel` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+zitadel+in%3Atitle+-%3E+in%3Atitle))
  - 2.71.7@nixos-26.05
  - 2.71.7@nixos-unstable
Affected package maintainers: cc @nrabulinski

## [CVE-2026-56668](https://nvd.nist.gov/vuln/detail/CVE-2026-56668)

**8.1 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**ZITADEL: Unauthorized Token Privilege Escalation in OAuth2 Token Exchange**
ZITADEL is an open source identity management platform. Prior to 4.15.3, ZITADEL's OAuth2 Token Exchange endpoint for urn:ietf:params:oauth:grant-type:token-exchange does not verify that the subject token belongs to the requesting client or that requested scopes remain within the original token's scopes, allowing a low-privilege token to be exchanged for elevated permissions at another application. This issue is fixed in version 4.15.3.

### References

- [https://github.com/zitadel/zitadel/security/advisories/GHSA-vrh8-c9cm-wh8v](https://github.com/zitadel/zitadel/security/advisories/GHSA-vrh8-c9cm-wh8v) (`x_refsource_CONFIRM`)
- [https://github.com/zitadel/zitadel/commit/e2886a61670ca8fd41c9434f87036546e5620bcc](https://github.com/zitadel/zitadel/commit/e2886a61670ca8fd41c9434f87036546e5620bcc) (`x_refsource_MISC`)
- [https://github.com/zitadel/zitadel/releases/tag/v4.15.3](https://github.com/zitadel/zitadel/releases/tag/v4.15.3) (`x_refsource_MISC`)

### Affected packages

- `zitadel` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+zitadel+in%3Atitle+-%3E+in%3Atitle))
  - 2.71.7@nixos-26.05
  - 2.71.7@nixos-unstable
Affected package maintainers: cc @nrabulinski

## [CVE-2026-56664](https://nvd.nist.gov/vuln/detail/CVE-2026-56664)

**4.2 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:L/UI:N/S:U/C:L/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**ZITADEL: Missing Token Lifecyle Validation (`exp` and `iat`) in JWT IdP Provider**
ZITADEL is an open source identity management platform. Prior to 3.4.12 and 4.15.2, ZITADEL's external JWT Identity Provider validation in internal/idp/providers/jwt/session.go skips the maximum token age freshness check when an incoming token omits the iat claim, allowing arbitrarily old tokens from a trusted issuer to pass authentication. This issue is fixed in versions 3.4.12 and 4.15.2.

### References

- [https://github.com/zitadel/zitadel/security/advisories/GHSA-wxg7-w2v3-w38g](https://github.com/zitadel/zitadel/security/advisories/GHSA-wxg7-w2v3-w38g) (`x_refsource_CONFIRM`)
- [https://github.com/zitadel/zitadel/commit/4925fab849d39a88674485d937b79e54318b48a8](https://github.com/zitadel/zitadel/commit/4925fab849d39a88674485d937b79e54318b48a8) (`x_refsource_MISC`)
- [https://github.com/zitadel/zitadel/commit/d1c3aa84af8fcb0f33910ada30b866f4afb551ac](https://github.com/zitadel/zitadel/commit/d1c3aa84af8fcb0f33910ada30b866f4afb551ac) (`x_refsource_MISC`)
- [https://github.com/zitadel/zitadel/releases/tag/v3.4.12](https://github.com/zitadel/zitadel/releases/tag/v3.4.12) (`x_refsource_MISC`)
- [https://github.com/zitadel/zitadel/releases/tag/v4.15.2](https://github.com/zitadel/zitadel/releases/tag/v4.15.2) (`x_refsource_MISC`)

### Affected packages

- `zitadel` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+zitadel+in%3Atitle+-%3E+in%3Atitle))
  - 2.71.7@nixos-26.05
  - 2.71.7@nixos-unstable
Affected package maintainers: cc @nrabulinski

## [CVE-2026-55669](https://nvd.nist.gov/vuln/detail/CVE-2026-55669)

**4.2 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:L/UI:N/S:U/C:L/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**ZITADEL: Missing Token Audience Validation (`aud`) in JWT IdP Provider**
ZITADEL is an open source identity management platform. Prior to 3.4.12 and 4.15.2, ZITADEL's external JWT Identity Provider validates a token's signature and issuer (iss) but not the audience (aud) claim, allowing a validly signed token from a trusted issuer for another relying party to be accepted by ZITADEL. This issue is fixed in versions 3.4.12 and 4.15.2.

### References

- [https://github.com/zitadel/zitadel/security/advisories/GHSA-g5h5-m4hm-xjrr](https://github.com/zitadel/zitadel/security/advisories/GHSA-g5h5-m4hm-xjrr) (`x_refsource_CONFIRM`)
- [https://github.com/zitadel/zitadel/releases/tag/v3.4.12](https://github.com/zitadel/zitadel/releases/tag/v3.4.12) (`x_refsource_MISC`)
- [https://github.com/zitadel/zitadel/releases/tag/v4.15.2](https://github.com/zitadel/zitadel/releases/tag/v4.15.2) (`x_refsource_MISC`)

### Affected packages

- `zitadel` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+zitadel+in%3Atitle+-%3E+in%3Atitle))
  - 2.71.7@nixos-26.05
  - 2.71.7@nixos-unstable
Affected package maintainers: cc @nrabulinski

## [CVE-2026-55670](https://nvd.nist.gov/vuln/detail/CVE-2026-55670)

**2.3 LOW** | CVSS:4.0/AV:N/AC:H/AT:P/PR:L/UI:N/VC:L/VI:L/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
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

**ZITADEL: Cross-Tenant User Leakage via Recycled Identifiers**
ZITADEL is an open source identity management platform. Prior to 4.15.1, ZITADEL's event store validation can retain the original resource owner for a deleted user identifier, causing a later user recreated with the same identifier in another organization to be provisioned under the original organization and exposed to that organization's administrator. This issue is fixed in version 4.15.2.

### References

- [https://github.com/zitadel/zitadel/security/advisories/GHSA-6x8v-2fq5-2229](https://github.com/zitadel/zitadel/security/advisories/GHSA-6x8v-2fq5-2229) (`x_refsource_CONFIRM`)
- [https://github.com/zitadel/zitadel/pull/12261](https://github.com/zitadel/zitadel/pull/12261) (`x_refsource_MISC`)
- [https://github.com/zitadel/zitadel/commit/a939b847d90c3370bd162064e57764b89c01be46](https://github.com/zitadel/zitadel/commit/a939b847d90c3370bd162064e57764b89c01be46) (`x_refsource_MISC`)
- [https://github.com/zitadel/zitadel/releases/tag/v4.15.2](https://github.com/zitadel/zitadel/releases/tag/v4.15.2) (`x_refsource_MISC`)

### Affected packages

- `zitadel` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+zitadel+in%3Atitle+-%3E+in%3Atitle))
  - 2.71.7@nixos-26.05
  - 2.71.7@nixos-unstable
Affected package maintainers: cc @nrabulinski

## [CVE-2026-56666](https://nvd.nist.gov/vuln/detail/CVE-2026-56666)

**4.8 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:L/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**ZITADEL: Auto-linking by email: IdP-side email verification is not checked**
ZITADEL is an open source identity management platform. Prior to 4.15.3, ZITADEL's external identity provider handler checks that the local user's email is verified but does not verify that the external IdP confirmed ownership of the same email before auto-linking by email, allowing a permissive provider account with a victim email address to be linked to the victim's local account. This issue is fixed in version 4.15.3.

### References

- [https://github.com/zitadel/zitadel/security/advisories/GHSA-992q-9gwp-7r79](https://github.com/zitadel/zitadel/security/advisories/GHSA-992q-9gwp-7r79) (`x_refsource_CONFIRM`)
- [https://github.com/zitadel/zitadel/commit/c97012f0c5dc2fe960ae6e940cbea23229f0557f](https://github.com/zitadel/zitadel/commit/c97012f0c5dc2fe960ae6e940cbea23229f0557f) (`x_refsource_MISC`)
- [https://github.com/zitadel/zitadel/releases/tag/v4.15.3](https://github.com/zitadel/zitadel/releases/tag/v4.15.3) (`x_refsource_MISC`)

### Affected packages

- `zitadel` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+zitadel+in%3Atitle+-%3E+in%3Atitle))
  - 2.71.7@nixos-26.05
  - 2.71.7@nixos-unstable
Affected package maintainers: cc @nrabulinski

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/542115
