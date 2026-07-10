From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hoppscotch: security issues < 2026.6.0
Date: Fri, 10 Jul 2026 11:11:36 +0000
Message-ID: <540289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540289
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2132)

## [CVE-2026-59721](https://nvd.nist.gov/vuln/detail/CVE-2026-59721)

**7.2 HIGH** | CVSS:3.1/AV:N/AC:L/PR:H/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): High (H)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Hoppscotch: Admin RCE via MAILER_SMTP_URL nodemailer sendmail-transport injection**
Hoppscotch is an open source API development ecosystem. Prior to 2026.6.0, the updateInfraConfigs GraphQL mutation in admin/infra.resolver.ts accepts an attacker-controlled MAILER_SMTP_URL value, and validateSMTPUrl in utils.ts permits path, query, or fragment content that nodemailer parses into sendmail transport options, allowing an admin to execute arbitrary commands as root in the backend container after restart and mail sending. This issue is fixed in version 2026.6.0.

### References

- [https://github.com/hoppscotch/hoppscotch/security/advisories/GHSA-v7q6-r45w-2c6r](https://github.com/hoppscotch/hoppscotch/security/advisories/GHSA-v7q6-r45w-2c6r) (`exploit`, `x_refsource_CONFIRM`)
- [https://github.com/hoppscotch/hoppscotch/pull/6413](https://github.com/hoppscotch/hoppscotch/pull/6413) (`x_refsource_MISC`)
- [https://github.com/hoppscotch/hoppscotch/commit/73a88c82b1b2cada26cc4b2bc095b54554242239](https://github.com/hoppscotch/hoppscotch/commit/73a88c82b1b2cada26cc4b2bc095b54554242239) (`x_refsource_MISC`)
- [https://github.com/hoppscotch/hoppscotch/releases/tag/2026.6.0](https://github.com/hoppscotch/hoppscotch/releases/tag/2026.6.0) (`x_refsource_MISC`)

### Affected packages

- `hoppscotch` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+hoppscotch+in%3Atitle+-%3E+in%3Atitle))
  - 26.4.1-0@nixos-26.05
  - 26.5.0-0@nixos-unstable
Affected package maintainers: cc @DataHearth

## [CVE-2026-59720](https://nvd.nist.gov/vuln/detail/CVE-2026-59720)

**7.5 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Hoppscotch: Insecure Default Configuration Allows Public Exposure of Private Collection Data via Mock Server**
Hoppscotch is an open source API development ecosystem. Prior to 2026.6.0, mock server creation in mock-server.service.ts does not persist the isPublic input field while schema.prisma defaults isPublic to true, causing mock servers linked to private collections to be publicly accessible without authentication and potentially expose sensitive API data. This issue is fixed in version 2026.6.0.

### References

- [https://github.com/hoppscotch/hoppscotch/security/advisories/GHSA-c68f-wr5p-j6jf](https://github.com/hoppscotch/hoppscotch/security/advisories/GHSA-c68f-wr5p-j6jf) (`exploit`, `x_refsource_CONFIRM`)
- [https://github.com/hoppscotch/hoppscotch/pull/6410](https://github.com/hoppscotch/hoppscotch/pull/6410) (`x_refsource_MISC`)
- [https://github.com/hoppscotch/hoppscotch/commit/e4332110d455a3012d5c77a9186bc4aa096e34f2](https://github.com/hoppscotch/hoppscotch/commit/e4332110d455a3012d5c77a9186bc4aa096e34f2) (`x_refsource_MISC`)
- [https://github.com/hoppscotch/hoppscotch/releases/tag/2026.6.0](https://github.com/hoppscotch/hoppscotch/releases/tag/2026.6.0) (`x_refsource_MISC`)

### Affected packages

- `hoppscotch` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+hoppscotch+in%3Atitle+-%3E+in%3Atitle))
  - 26.4.1-0@nixos-26.05
  - 26.5.0-0@nixos-unstable
Affected package maintainers: cc @DataHearth

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/540289
