From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python314Packages.authlib: security issues < 1.9.1
Date: Fri, 23 Oct 2026 11:27:12 +0000
Message-ID: <577778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577778
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3145)

## [CVE-2026-114614](https://tracker.security.nixos.org/suggestions/by-id/59964) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-114614))

**2.6 LOW** | CVSS:3.1/AV:N/AC:H/PR:L/UI:R/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Authlib: is_secure_transport() loopback exemption can be bypassed with a userinfo component, allowing cleartext-HTTP URLs to non-loopback hosts**
Authlib is a Python library which builds OAuth and OpenID Connect servers. From 0.13 until 1.8.0, authlib.common.security.is_secure_transport() uses a textual prefix comparison for loopback HTTP exemptions, so a URL whose userinfo begins with a loopback host can be accepted even when its parsed host is an external non-loopback system. An external party able to supply a URL to OIDC RP-Initiated Logout registration, authorization-server metadata validation, or another call site can bypass the TLS-required guard and cause cleartext redirection or acceptance of cleartext endpoints. The issue does not bypass redirect URI exact matching and does not by itself forge tokens or authenticate users. The vulnerable authlib.common.security.is_secure_transport() implementation in authlib/common/security.py misinterprets the userinfo component before OIDC RP-Initiated Logout dynamic client registration and other consumers enforce transport security. This issue is fixed in version 1.8.0.

### References

- [https://github.com/authlib/authlib/security/advisories/GHSA-jj7h-c3hg-m23x](https://github.com/authlib/authlib/security/advisories/GHSA-jj7h-c3hg-m23x) (`x_refsource_CONFIRM`)
- [https://github.com/authlib/authlib/commit/95ad1f90acf0c7b9cf2a8f25e6eb3f1135b8dc70](https://github.com/authlib/authlib/commit/95ad1f90acf0c7b9cf2a8f25e6eb3f1135b8dc70) (`x_refsource_MISC`)
- [https://github.com/authlib/authlib/releases/tag/v1.8.0](https://github.com/authlib/authlib/releases/tag/v1.8.0) (`x_refsource_MISC`)

## [CVE-2026-114618](https://tracker.security.nixos.org/suggestions/by-id/60005) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-114618))

**6.8 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:L/UI:N/S:U/C:H/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**Authlib: Default JWT bearer grant accepts assertions for the wrong audience**
Authlib is a Python library which builds OAuth and OpenID Connect servers. Prior to 1.9.0, the default RFC 7523 JWTBearerGrant.get_audiences() returns an empty list, causing JWTBearerGrant.verify_claims() to require only that an aud claim exists without matching the current authorization server. An attacker holding a legitimate assertion for another service can present it to a server that shares the signing key and uses the default grant, obtaining an access token across a trust boundary. Implementations that override get_audiences() with the server's valid audience identifiers are not affected. This issue is fixed in version 1.9.0.

### References

- [https://github.com/authlib/authlib/security/advisories/GHSA-fch4-3c6x-j4gc](https://github.com/authlib/authlib/security/advisories/GHSA-fch4-3c6x-j4gc) (`x_refsource_CONFIRM`)
- [https://github.com/authlib/authlib/pull/945](https://github.com/authlib/authlib/pull/945) (`x_refsource_MISC`)
- [https://github.com/authlib/authlib/commit/e3bd41cb29dcfee434453b135ffb487884baeedf](https://github.com/authlib/authlib/commit/e3bd41cb29dcfee434453b135ffb487884baeedf) (`x_refsource_MISC`)
- [https://github.com/authlib/authlib/releases/tag/v1.9.0](https://github.com/authlib/authlib/releases/tag/v1.9.0) (`x_refsource_MISC`)

## [CVE-2026-114616](https://tracker.security.nixos.org/suggestions/by-id/60128) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-114616))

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

**Authlib accepts an empty HMAC key, allowing JWS/JWT signature forgery (HS256/HS384/HS512)**
Authlib is a Python library which builds OAuth and OpenID Connect servers. Prior to 1.9.1, Authlib's OctKey.import_key() and HMAC signing and verification path accept zero-length key material. If an application's secret lookup can return an empty string or empty bytes, a remote attacker can compute the deterministic HS256, HS384, or HS512 signature for arbitrary token claims and have Authlib treat the token as authentic. This issue is fixed in version 1.9.1.

### References

- [https://github.com/authlib/authlib/security/advisories/GHSA-8m4g-j4wp-wgcg](https://github.com/authlib/authlib/security/advisories/GHSA-8m4g-j4wp-wgcg) (`x_refsource_CONFIRM`)
- [https://github.com/authlib/authlib/commit/4ff30db442c70e29486e1982cb0ad37c037f5f4b](https://github.com/authlib/authlib/commit/4ff30db442c70e29486e1982cb0ad37c037f5f4b) (`x_refsource_MISC`)
- [https://github.com/authlib/authlib/releases/tag/v1.9.1](https://github.com/authlib/authlib/releases/tag/v1.9.1) (`x_refsource_MISC`)

## [CVE-2026-114617](https://tracker.security.nixos.org/suggestions/by-id/60213) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-114617))

**4.2 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:R/S:U/C:L/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Authlib: ID token can disable its own nonce validation via the nonce_supported claim**
Authlib is a Python library which builds OAuth and OpenID Connect servers. Prior to 1.9.0, OpenIDMixin.parse_id_token() reads the nonce_supported decision from the untrusted ID token being validated and sets the expected nonce to null when that claim is the JSON boolean false. In implicit and hybrid relying parties, or applications that directly accept externally supplied ID tokens, an attacker with a captured validly signed token can bypass the nonce-to-session binding and replay the victim's token into an attacker-controlled session. Plain authorization code flow is not affected, and the token must still pass signature, issuer, and audience validation. OpenIDMixin.parse_id_token() trusts nonce_supported in both authlib/integrations/base_client/sync_openid.py and authlib/integrations/base_client/async_openid.py to disable the expected nonce. This issue is fixed in version 1.9.0.

### References

- [https://github.com/authlib/authlib/security/advisories/GHSA-c5mf-xmp2-59rc](https://github.com/authlib/authlib/security/advisories/GHSA-c5mf-xmp2-59rc) (`x_refsource_CONFIRM`)
- [https://github.com/authlib/authlib/pull/949](https://github.com/authlib/authlib/pull/949) (`x_refsource_MISC`)
- [https://github.com/authlib/authlib/commit/6563f6f7a8c2f71d2f85ee7511d72a4fbae3acc0](https://github.com/authlib/authlib/commit/6563f6f7a8c2f71d2f85ee7511d72a4fbae3acc0) (`x_refsource_MISC`)
- [https://github.com/authlib/authlib/releases/tag/v1.9.0](https://github.com/authlib/authlib/releases/tag/v1.9.0) (`x_refsource_MISC`)

## [CVE-2026-114619](https://tracker.security.nixos.org/suggestions/by-id/60232) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-114619))

**4.6 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:R/S:U/C:L/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Authlib: OpenID implicit grant checks raw scope instead of allowed scope before issuing ID tokens**
Authlib is a Python library which builds OAuth and OpenID Connect servers. Prior to 1.9.0, OpenIDImplicitGrant.validate_authorization_request() checks the client-controlled raw request.payload.scope for openid after the parent grant has filtered allowed scopes into request.scope. A registered client permitted an ID token response type but not the openid scope can add openid to the request, obtain user consent, and receive a signed ID token containing the user's subject and allowed profile claims. Authorization code flow and deployments that allow openid for every client permitted an ID token response are not affected. In authlib/oidc/core/grants/implicit.py, OpenIDImplicitGrant.validate_authorization_request() checks request.payload.scope instead of the filtered request.scope. This issue is fixed in version 1.9.0.

### References

- [https://github.com/authlib/authlib/security/advisories/GHSA-q686-2qmg-hqc7](https://github.com/authlib/authlib/security/advisories/GHSA-q686-2qmg-hqc7) (`x_refsource_CONFIRM`)
- [https://github.com/authlib/authlib/pull/945](https://github.com/authlib/authlib/pull/945) (`x_refsource_MISC`)
- [https://github.com/authlib/authlib/commit/e3bd41cb29dcfee434453b135ffb487884baeedf](https://github.com/authlib/authlib/commit/e3bd41cb29dcfee434453b135ffb487884baeedf) (`x_refsource_MISC`)
- [https://github.com/authlib/authlib/releases/tag/v1.9.0](https://github.com/authlib/authlib/releases/tag/v1.9.0) (`x_refsource_MISC`)

## [CVE-2026-114615](https://tracker.security.nixos.org/suggestions/by-id/60278) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-114615))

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

**Authlib incomplete algorithm-confusion fix permits HMAC forgery with prefixed public keys**
Authlib is a Python library which builds OAuth and OpenID Connect servers. From 1.3.1 until 1.9.0, OctKey.import_key() checks asymmetric-key markers only at byte zero while Authlib's PEM loaders accept leading whitespace, comments, or a byte-order mark. In deployments that use the documented mixed algorithm registry and already configure verification with PEM or certificate bytes containing such a prefix, an unauthenticated attacker who knows those same public-key bytes can use them as an HMAC secret and forge HS256 tokens with arbitrary identity or authorization claims. This is a bypass of the remediation for CVE-2024-37568. The module-level jwt object reaches OctKey.import_key() in authlib/jose/rfc7518/oct_key.py, where POSSIBLE_UNSAFE_KEYS fails to identify prefixed asymmetric key material. This issue is fixed in version 1.9.0.

### References

- [https://github.com/authlib/authlib/security/advisories/GHSA-7vr2-2fgp-9w7p](https://github.com/authlib/authlib/security/advisories/GHSA-7vr2-2fgp-9w7p) (`x_refsource_CONFIRM`)
- [https://github.com/authlib/authlib/pull/945](https://github.com/authlib/authlib/pull/945) (`x_refsource_MISC`)
- [https://github.com/authlib/authlib/commit/e3bd41cb29dcfee434453b135ffb487884baeedf](https://github.com/authlib/authlib/commit/e3bd41cb29dcfee434453b135ffb487884baeedf) (`x_refsource_MISC`)
- [https://github.com/authlib/authlib/releases/tag/v1.9.0](https://github.com/authlib/authlib/releases/tag/v1.9.0) (`x_refsource_MISC`)

## [CVE-2026-114620](https://tracker.security.nixos.org/suggestions/by-id/60291) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-114620))

**5.4 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:C/C:L/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Authlib: Unvalidated request_uri fetch in JWT-secured authorization request (JAR) leading to SSRF**
Authlib is a Python library which builds OAuth and OpenID Connect servers. Prior to 1.9.0, Authlib's RFC 9101 JWTAuthenticationRequest passes the unauthenticated, client-controlled request_uri parameter to the abstract get_request_object() hook before applying a destination or registration policy; the hook itself performs no network request, while the documentation demonstrates an unrestricted HTTP fetch. In deployments whose integrator implements that hook as an unrestricted outbound fetch, a remote attacker who knows a valid public client identifier can make the authorization server request internal, link-local, or otherwise unintended URLs and can distinguish fetch outcomes through different error responses and timing. Deployments whose custom hook already applies a secure allowlist, destination controls, and retrieval limits are not affected. The JWTAuthenticationRequest implementation in authlib/oauth2/rfc9101/authorization_server.py forwards request_uri to get_request_object() before an application-approved retrieval policy accepts the destination. This issue is fixed in version 1.9.0.

### References

- [https://github.com/authlib/authlib/security/advisories/GHSA-x4rv-c3wx-4cr8](https://github.com/authlib/authlib/security/advisories/GHSA-x4rv-c3wx-4cr8) (`x_refsource_CONFIRM`)
- [https://github.com/authlib/authlib/pull/949](https://github.com/authlib/authlib/pull/949) (`x_refsource_MISC`)
- [https://github.com/authlib/authlib/commit/6563f6f7a8c2f71d2f85ee7511d72a4fbae3acc0](https://github.com/authlib/authlib/commit/6563f6f7a8c2f71d2f85ee7511d72a4fbae3acc0) (`x_refsource_MISC`)
- [https://github.com/authlib/authlib/commit/891e3f10ae5989176211f8be35dcc7cd40aa92c6](https://github.com/authlib/authlib/commit/891e3f10ae5989176211f8be35dcc7cd40aa92c6) (`x_refsource_MISC`)
- [https://github.com/authlib/authlib/releases/tag/v1.9.0](https://github.com/authlib/authlib/releases/tag/v1.9.0) (`x_refsource_MISC`)

## Affected packages

- `python313Packages.authlib` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.authlib+in%3Atitle+-%3E+in%3Atitle))
  - 1.7.2@master
  - 1.7.2@release-26.05
- `python314Packages.authlib` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.authlib+in%3Atitle+-%3E+in%3Atitle))
  - 1.7.2@master
  - 1.7.2@release-26.05

## Affected package maintainers

@flokli

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/577778
