From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Crypt::ScryptKDF versions through 0.010 for Perl uses insecure random number source when no CSPRNG module is available
Date: Wed, 27 May 2026 10:04:54 +0000
Message-ID: <524771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524771
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-8647](https://nvd.nist.gov/vuln/detail/CVE-2026-8647)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1718)
- affected package maintainers: cc @stigtsp

## Description

Crypt::ScryptKDF versions through 0.010 for Perl uses insecure random number source when no CSPRNG module is available.

The random_bytes function fell back to using the built-in rand() function when none of the Perl modules Crypt::PRNG, Crypt::OpenSSL::Random, Net::SSLeay, Crypt::Random, or Bytes::Random::Secure were available.

## References

- https://metacpan.org/release/MIK/Crypt-ScryptKDF-0.011/changes (`release-notes`)
- https://metacpan.org/release/MIK/Crypt-ScryptKDF-0.011/diff/MIK/Crypt-ScryptKDF-0.010#lib/Crypt/ScryptKDF.pm

Affected packages
- `perlPackages.CryptScryptKDF` (0.010@nixos-25.11, 0.010@nixos-unstable)
- `perl5Packages.CryptScryptKDF` (0.010@nixos-unstable)
- `perl538Packages.CryptScryptKDF` (0.010@nixos-25.11)
- `perl540Packages.CryptScryptKDF` (0.010@nixos-25.11)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/524771
