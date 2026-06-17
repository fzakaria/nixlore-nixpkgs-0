From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gnutls: fix use-after-free in gnutls_pkcs11_token_set_pin
Date: Wed, 17 Jun 2026 07:10:27 +0000
Message-ID: <532552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532552
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1932)

## [CVE-2026-42014](https://nvd.nist.gov/vuln/detail/CVE-2026-42014)

**6.6 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:L/UI:N/S:U/C:L/I:L/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): High (H)

**Gnutls: fix use-after-free in gnutls_pkcs11_token_set_pin**
A flaw was found in GnuTLS. The `gnutls_pkcs11_token_set_pin` function, used for changing the Security Officer PIN, can lead to a use-after-free vulnerability. This occurs when an attacker attempts to change the PIN with a NULL old PIN for a token that lacks a protected authentication path.

### References

- [RHSA-2026:20611](https://access.redhat.com/errata/RHSA-2026:20611) (`x_refsource_REDHAT`, `vendor-advisory`)
- [RHSA-2026:20612](https://access.redhat.com/errata/RHSA-2026:20612) (`x_refsource_REDHAT`, `vendor-advisory`)
- [RHSA-2026:20613](https://access.redhat.com/errata/RHSA-2026:20613) (`x_refsource_REDHAT`, `vendor-advisory`)
- [RHSA-2026:26319](https://access.redhat.com/errata/RHSA-2026:26319) (`x_refsource_REDHAT`, `vendor-advisory`)
- [RHSA-2026:26409](https://access.redhat.com/errata/RHSA-2026:26409) (`x_refsource_REDHAT`, `vendor-advisory`)
- https://access.redhat.com/security/cve/CVE-2026-42014 (`vdb-entry`, `x_refsource_REDHAT`)
- [RHBZ#2467451](https://bugzilla.redhat.com/show_bug.cgi?id=2467451) (`x_refsource_REDHAT`, `issue-tracking`)
- https://gitlab.com/gnutls/gnutls/-/issues/1766
- https://www.gnutls.org/security-new.html#GNUTLS-SA-2026-04-29-9

### Affected packages

- `gnutls` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gnutls+in%3Atitle+-%3E+in%3Atitle))
  - 3.8.13@nixos-unstable

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/532552
