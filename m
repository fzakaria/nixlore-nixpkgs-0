From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: freeipa: security issues < 4.13.7
Date: Tue, 01 Dec 2026 20:57:09 +0000
Message-ID: <596278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596278
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3759)

## [CVE-2026-90958](https://tracker.security.nixos.org/suggestions/by-id/81058) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-90958))

**9.1 CRITICAL** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**Freeipa: freeipa: smb/ntlm authentication bypasses account lockout (krbloginfailedcount not incremented)**
A flaw was found in FreeIPA. When AD-trust/SMB support is enabled, SMB/NTLM authentication does not increment the account-lockout failure counter used by Kerberos authentication, allowing an attacker to make unlimited password-guessing attempts against an account over SMB without triggering the configured lockout policy.

### References

- [RHBZ#2549570](https://bugzilla.redhat.com/show_bug.cgi?id=2549570) (`x_refsource_REDHAT`, `issue-tracking`)
- https://access.redhat.com/security/cve/CVE-2026-90958 (`x_refsource_REDHAT`, `vdb-entry`)

### Additional comment
```
https://www.freeipa.org/release-notes/4-13-7.html
```
## [CVE-2026-109159](https://tracker.security.nixos.org/suggestions/by-id/81052) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-109159))

**8.2 HIGH** | CVSS:3.1/AV:N/AC:H/PR:L/UI:N/S:C/C:H/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**Freeipa: freeipa: targattrfilters restriction on service creation does not prevent unconstrained-delegation principals from working regardless of directory location**
A flaw was found in FreeIPA. A directory principal holding only the right to add new entries in the directory can create a Kerberos service principal configured for unconstrained delegation that remains fully functional regardless of its location in the directory tree, circumventing the intended scope of targattrfilters-based restrictions. This can allow an attacker who intercepts another user's authentication to the attacker-created service to harvest that user's Kerberos ticket-granting ticket and impersonate them within the FreeIPA domain.

### References

- [RHBZ#2549571](https://bugzilla.redhat.com/show_bug.cgi?id=2549571) (`x_refsource_REDHAT`, `issue-tracking`)
- https://access.redhat.com/security/cve/CVE-2026-109159 (`x_refsource_REDHAT`, `vdb-entry`)

### Additional comment
```
https://www.freeipa.org/release-notes/4-13-7.html
```
## [CVE-2026-108122](https://tracker.security.nixos.org/suggestions/by-id/81828) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-108122))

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

**Freeipa: freeipa: predictable all-zero nt hash accepted for samba pass-the-hash authentication when nthash generation is disabled**
A flaw was found in FreeIPA. When NT hash generation is disabled, the `ipaNTHash` attribute written on the next password change is a predictable all-zero value instead of being left unset. FreeIPA's Samba passdb backend accepts this value without validating its contents, allowing a remote attacker who knows a valid username to authenticate as that user via Samba NTLM pass-the-hash, without a password. On servers configured for Active Directory trust, this can allow impersonation of privileged accounts and unauthorized access to, or modification of, cross-forest trust configuration.

### References

- [RHBZ#2548605](https://bugzilla.redhat.com/show_bug.cgi?id=2548605) (`x_refsource_REDHAT`, `issue-tracking`)
- https://access.redhat.com/security/cve/CVE-2026-108122 (`x_refsource_REDHAT`, `vdb-entry`)

### Additional comment
```
https://www.freeipa.org/release-notes/4-13-7.html
```
## [CVE-2026-107934](https://tracker.security.nixos.org/suggestions/by-id/80752) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-107934))

**9.1 CRITICAL** | CVSS:3.1/AV:N/AC:L/PR:H/UI:N/S:C/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): High (H)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Freeipa: idm: freeipa: krbprincipalmatch uniqueness bypass via whitespace-padded kerberos principal names (incomplete fix of cve-2025-4404 / cve-2025-7493)**
A privilege escalation from host to domain admin vulnerability was found in the FreeIPA project. The krbPrincipalMatch matching rule used to enforce Kerberos principal name uniqueness does not perform RFC 4517 insignificant-space normalization, allowing a user who controls a service principal (such as an enrolled host) to create a principal whose krbCanonicalName, krbPrincipalName, or ipaKrbPrincipalAlias differs from a protected name (e.g. admin@REALM) only by leading, trailing, or duplicated whitespace. Uniqueness enforcement treats this as a different name and permits the write, while the KDC, the native LDAP attribute comparison, and the SASL-to-DN identity map all treat the whitespace as insignificant and resolve the padded name to the real privileged principal. This allows an attacker to obtain a Kerberos ticket for the impersonated identity, leading to full administrative access over the realm.

### References

- [RHBZ#2539966](https://bugzilla.redhat.com/show_bug.cgi?id=2539966) (`x_refsource_REDHAT`, `issue-tracking`)
- https://access.redhat.com/security/cve/CVE-2026-107934 (`x_refsource_REDHAT`, `vdb-entry`)

### Additional comment
```
https://www.freeipa.org/release-notes/4-13-7.html
```
## Affected packages

- `freeipa` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+freeipa+in%3Atitle))
  - 4.13.1@master
  - 4.12.5@release-26.05
  - 4.13.1@release-26.11

## Affected package maintainers

@s1341, @benley

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/596278
