From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Crypt::DSA versions before 1.21 for Perl reused the nonce across signatures, leading to private-key recovery
Date: Tue, 16 Jun 2026 09:42:10 +0000
Message-ID: <532251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532251
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1925)

## [CVE-2026-12205](https://nvd.nist.gov/vuln/detail/CVE-2026-12205)

**Crypt::DSA versions before 1.21 for Perl reused the nonce across signatures, leading to private-key recovery**
Crypt::DSA versions before 1.21 for Perl reused the nonce across signatures, leading to private-key recovery.

Crypt::DSA::sign caches the per-signature nonce material in the Key object without ever clearing it.

The first sign() on a Key object picks a nonce, and every later sign() on that same object reuses it, producing an identical "r".

Keys used to sign more than once with an affected version should be considered compromised.

### References

- https://metacpan.org/release/TIMLEGGE/Crypt-DSA-1.20/source/lib/Crypt/DSA.pm#L47
- https://metacpan.org/release/TIMLEGGE/Crypt-DSA-1.21/changes (`release-notes`)
- http://www.openwall.com/lists/oss-security/2026/06/15/4

### Affected packages

- `perlPackages.CryptDSA` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perlPackages.CryptDSA+in%3Atitle+-%3E+in%3Atitle))
  - 1.17@nixos-unstable
- `perl5Packages.CryptDSA` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perl5Packages.CryptDSA+in%3Atitle+-%3E+in%3Atitle))
  - 1.17@nixos-unstable
Affected package maintainers: cc @stigtsp

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/532251
