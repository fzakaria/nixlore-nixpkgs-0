From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Data::Entropy versions before 0.010 for Perl read remote entropy sources over plain HTTP
Date: Sun, 02 Aug 2026 20:02:22 +0000
Message-ID: <548545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548545
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2338)

## [CVE-2026-18536](https://nvd.nist.gov/vuln/detail/CVE-2026-18536)

**Data::Entropy versions before 0.010 for Perl read remote entropy sources over plain HTTP**
Data::Entropy versions before 0.010 for Perl read remote entropy sources over plain HTTP.

The Data::Entropy::RawSource::RandomOrg and Data::Entropy::RawSource::RandomnumbersInfo remote sources are accessed over plain HTTP.

The Data::Entropy::RawSource::RandomOrg integrity check trivially matches any non-empty byte string.

Any on-path attacker, such as open WiFi, a compromised ISP, captive portal, or a hostile egress proxy substitutes the response and thereby chooses the bytes returned by rand_bits and rand_int for every application that selected one of these sources via with_entropy_source. The _checkbuf method response is equally attacker-controlled, so the retry/sleep behaviour is steerable too.

### References

- https://github.com/robrwo/Data-Entropy/security/advisories/GHSA-845w-rcqw-jwvv (`vendor-advisory`)
- https://metacpan.org/release/RRWO/Data-Entropy-0.010/changes (`release-notes`)
- https://metacpan.org/release/RRWO/Data-Entropy-0.008/view/lib/Data/Entropy.pm#STATUS
- https://security.metacpan.org/docs/guides/random-data-for-security.html (`technical-description`)
- http://www.openwall.com/lists/oss-security/2026/08/01/8

### Affected packages

- `perlPackages.DataEntropy` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perlPackages.DataEntropy+in%3Atitle+-%3E+in%3Atitle))
  - 0.008@nixos-26.05
  - 0.008@nixos-unstable
- `perl5Packages.DataEntropy` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perl5Packages.DataEntropy+in%3Atitle+-%3E+in%3Atitle))
  - 0.008@nixos-26.05
  - 0.008@nixos-unstable

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/548545
