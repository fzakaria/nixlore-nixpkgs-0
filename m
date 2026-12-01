From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Email::Address::XS versions before 1.06 for Perl allow injection of extra addresses when formatting a display name that contains "=?"
Date: Tue, 01 Dec 2026 20:52:24 +0000
Message-ID: <596260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596260
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3744)

## [CVE-2026-120362](https://tracker.security.nixos.org/suggestions/by-id/81087) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-120362))

**Email::Address::XS versions before 1.06 for Perl allow injection of extra addresses when formatting a display name that contains "=?"**
Email::Address::XS versions before 1.06 for Perl allow injection of extra addresses when formatting a display name that contains "=?".

The formatter treats any display name or group name containing "=?" as an RFC 2047 encoded word and writes it without quoting or escaping. A name such as "=? <admin@example.com>, x" is emitted as address-list syntax.

An attacker who controls a display name passed to format_email_addresses or format can add recipients to the formatted address list.

### References

- http://www.openwall.com/lists/oss-security/2026/11/30/2
- https://metacpan.org/release/PALI/Email-Address-XS-1.06/changes (`release-notes`)
- https://metacpan.org/release/PALI/Email-Address-XS-1.06/diff/PALI/Email-Address-XS-1.05

## Affected packages

- `perlPackages.EmailAddressXS` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perlPackages.EmailAddressXS+in%3Atitle))
  - 1.05@master
  - 1.05@release-26.05
  - 1.05@release-26.11
- `perl5Packages.EmailAddressXS` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perl5Packages.EmailAddressXS+in%3Atitle))
  - 1.05@master
  - 1.05@release-26.05
  - 1.05@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/596260
