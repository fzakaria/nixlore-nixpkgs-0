From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: komodo: security issues <= 2.3.4
Date: Tue, 08 Dec 2026 14:00:10 +0000
Message-ID: <599272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599272
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3797)

## [CVE-2026-142252](https://tracker.security.nixos.org/suggestions/by-id/83810) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-142252))

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:L/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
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

**Komodo through 2.3.4 Missing Authorization in ListSecrets and Config Listing APIs**
Komodo through 2.3.4 contains a missing authorization vulnerability in the ListSecrets, ListGitProvidersFromConfig and ListImageRegistriesFromConfig read API handlers that allows authenticated users to query any Server or Builder. Attackers with no permissions on a resource can supply its ID to disclose configured secret names, git provider accounts and image registry account names.

### References

- https://github.com/moghtech/komodo/blob/v2.3.4/bin/core/src/api/read/mod.rs#L388-L440 (`technical-description`)
- https://github.com/moghtech/komodo/blob/v2.3.4/bin/core/src/api/read/mod.rs#L606-L620 (`technical-description`)
- [VulnCheck Advisory: Komodo through 2.3.4 Missing Authorization in ListSecrets and Config Listing APIs](https://www.vulncheck.com/advisories/komodo-through-2.3.4-missing-authorization-in-listsecrets-and-config-listing-apis) (`third-party-advisory`)

## [CVE-2026-133542](https://tracker.security.nixos.org/suggestions/by-id/87391) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-133542))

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

**Komodo DOM-Based XSS via /login?backto= (Session Hijack)**
Mogh Tech's Komodo v2.3.4 and earlier versions contain a DOM-based cross-site scripting vulnerability on the login page (CWE-79). After login, the page redirects to a destination taken from the URL without checking it, so a crafted login link can run attacker-supplied JavaScript inside the victim's logged-in Komodo session. That script can read the session token the browser stores, which grants access as the victim for up to 24 hours. The attacker needs no account on the target, but the victim must open the crafted link and log in.

### References

- https://takeonme.org/gcves/GCVE-1337-2026-00000000000000111111111101011111111111100000000000000011111110101111111111000000000000001111111111110111111111111000000000000011010 (`third-party-advisory`)

## [CVE-2026-133546](https://tracker.security.nixos.org/suggestions/by-id/87305) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-133546))

**4.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:N/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Komodo Disabled User Can Perform Account Management via /auth**
Mogh Tech's Komodo v2.3.4 and earlier versions do not apply the enabled-user check to the account-management API (CWE-863). A user whose account is disabled, or not yet enabled, but who holds a valid login token can still create API keys, change their password and username, and enroll in two-factor authentication. An API key created while the account is disabled stays in place if an administrator later re-enables the account. The main data APIs remain blocked while the account is disabled.

### References

- https://takeonme.org/gcves/GCVE-1337-2026-11111000001111111111111110000011111111100000000000000011111111011011111110000000000000001111111111000001111111111110100000000011101 (`third-party-advisory`)

## [CVE-2026-133538](https://tracker.security.nixos.org/suggestions/by-id/87389) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-133538))

**9.8 CRITICAL** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Komodo Default/Placeholder KOMODO_JWT_SECRET Token Forgery**
Mogh Tech's Komodo, versions 1.13.0 through 2.3.4, ships with a published default value for the secret used to sign login tokens (CWE-1392). If a deployment keeps that default, an unauthenticated attacker who knows the published value can create valid login tokens for any user, including Komodo's internal System user, and gain privileged access to the Komodo API without credentials. Deployments that set their own secret, or leave it empty so that Komodo generates a random one at startup, are not affected.

### References

- https://takeonme.org/gcves/GCVE-1337-2026-00000000000000111111111111111111111000000000000000000011111101101111111110000000000000001111111111111111111111110000000000000010110 (`third-party-advisory`)

## [CVE-2026-133544](https://tracker.security.nixos.org/suggestions/by-id/87220) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-133544))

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

**Komodo No Server-Side Session or JWT Revocation**
Mogh Tech's Komodo v2.3.4 and earlier versions have no way to revoke an individual login token or session (CWE-613). Changing a user's password does not invalidate tokens that were already issued, so a stolen token remains usable until it expires, by default after 24 hours. Disabling an account blocks its access to data, but its existing tokens work again if the account is re-enabled. Ending a token's access early requires disabling the account or changing the server's signing secret, which logs out all users. This weakness matters only after an attacker has already obtained a token.

### References

- https://takeonme.org/gcves/GCVE-1337-2026-11111000001111111111111100000111111111100000000000000011111111001011111110000000000000001111111111000001111111111111100000000011100 (`third-party-advisory`)

## Affected packages

- `komodo` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+komodo+in%3Atitle))
  - 2.3.4@master
  - 1.19.5@release-26.05
  - 2.3.4@release-26.11

## Affected package maintainers

@ChanningHe, @r17x

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599272
