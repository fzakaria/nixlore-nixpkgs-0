From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Perl Crypt::PBKDF2: cryptography weaknesses
Date: Sat, 13 Jun 2026 08:58:16 +0000
Message-ID: <531288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/531288
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1918)

## [CVE-2026-9641](https://nvd.nist.gov/vuln/detail/CVE-2026-9641)

**5.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Crypt::PBKDF2 versions before 0.261630 for Perl have a weak default algorithm and number of iterations**
Crypt::PBKDF2 versions before 0.261630 for Perl have a weak default algorithm and number of iterations.

The default algorithm is HMAC-SHA1, which should only be used for legacy systems.

These versions default to using 1000 iterations.

Depending on the chosen algorithm, 220,000 to 1,400,000 iterations should be used.

### References

- https://cheatsheetseries.owasp.org/cheatsheets/Password_Storage_Cheat_Sheet.html#pbkdf2 (`technical-description`)
- https://metacpan.org/release/ARODLAND/Crypt-PBKDF2-0.261630/changes (`release-notes`)
- http://www.openwall.com/lists/oss-security/2026/06/12/5

### Affected packages

- `perlPackages.CryptPBKDF2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perlPackages.CryptPBKDF2+in%3Atitle+-%3E+in%3Atitle))
  - 0.161520@nixos-26.05
  - 0.161520@nixos-unstable
- `perl5Packages.CryptPBKDF2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perl5Packages.CryptPBKDF2+in%3Atitle+-%3E+in%3Atitle))
  - 0.161520@nixos-26.05
  - 0.161520@nixos-unstable
Affected package maintainers: cc @stigtsp

## [CVE-2026-9638](https://nvd.nist.gov/vuln/detail/CVE-2026-9638)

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

**Crypt::PBKDF2 versions before 0.261630 for Perl generate insecure random values for salts**
Crypt::PBKDF2 versions before 0.261630 for Perl generate insecure random values for salts.

These versions use the built-in rand function, which is predictable and unsuitable for cryptography.

### References

- https://metacpan.org/dist/Crypt-PBKDF2/source/lib/Crypt/PBKDF2.pm#L86-93
- https://metacpan.org/release/ARODLAND/Crypt-PBKDF2-0.261630/changes (`release-notes`)
- http://www.openwall.com/lists/oss-security/2026/06/12/4

### Affected packages

- `perlPackages.CryptPBKDF2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perlPackages.CryptPBKDF2+in%3Atitle+-%3E+in%3Atitle))
  - 0.161520@nixos-26.05
  - 0.161520@nixos-unstable
- `perl5Packages.CryptPBKDF2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perl5Packages.CryptPBKDF2+in%3Atitle+-%3E+in%3Atitle))
  - 0.161520@nixos-26.05
  - 0.161520@nixos-unstable
Affected package maintainers: cc @stigtsp

## [CVE-2017-20240](https://nvd.nist.gov/vuln/detail/CVE-2017-20240)

**5.9 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:H/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Crypt::PBKDF2 versions before 0.261630 for Perl are vulnerable to timing attacks**
Crypt::PBKDF2 versions before 0.261630 for Perl are vulnerable to timing attacks.

These versions use Perl's built-in eq comparison. Discrepancies in timing could be used to guess the underlying derived-key.

### References

- https://github.com/arodland/Crypt-PBKDF2/pull/6 (`issue-tracking`)
- https://metacpan.org/release/ARODLAND/Crypt-PBKDF2-0.161520/source/lib/Crypt/PBKDF2.pm#L123-148
- https://metacpan.org/release/ARODLAND/Crypt-PBKDF2-0.261630/changes (`release-notes`)
- http://www.openwall.com/lists/oss-security/2026/06/12/3

### Affected packages

- `perlPackages.CryptPBKDF2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perlPackages.CryptPBKDF2+in%3Atitle+-%3E+in%3Atitle))
  - 0.161520@nixos-26.05
  - 0.161520@nixos-unstable
- `perl5Packages.CryptPBKDF2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perl5Packages.CryptPBKDF2+in%3Atitle+-%3E+in%3Atitle))
  - 0.161520@nixos-26.05
  - 0.161520@nixos-unstable
Affected package maintainers: cc @stigtsp

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/531288
