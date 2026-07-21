From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mojo::JWT versions before 1.02 for Perl verify HMAC signatures with a non-constant-time string comparison
Date: Tue, 21 Jul 2026 11:29:01 +0000
Message-ID: <544184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544184
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2227)

## [CVE-2026-9537](https://nvd.nist.gov/vuln/detail/CVE-2026-9537)

**Mojo::JWT versions before 1.02 for Perl verify HMAC signatures with a non-constant-time string comparison**
Mojo::JWT versions before 1.02 for Perl verify HMAC signatures with a non-constant-time string comparison.

The decode() method compares the supplied signature to the recomputed HMAC with Perl's eq operator, which stops at the first differing byte, so the comparison time varies with the number of matching leading bytes.

A caller that decodes attacker supplied tokens leaks the expected signature through this timing variation, which can be aggregated over many requests to recover the signature and forge a token.

### References

- https://github.com/jberger/Mojo-JWT/commit/b8aefb846613e44b5b12bc170898ffd5b05094a2.patch (`patch`)
- http://www.openwall.com/lists/oss-security/2026/07/17/11

### Affected packages

- `perlPackages.MojoJWT` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perlPackages.MojoJWT+in%3Atitle+-%3E+in%3Atitle))
  - 0.09@nixos-26.05
  - 0.09@nixos-unstable
- `perl5Packages.MojoJWT` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perl5Packages.MojoJWT+in%3Atitle+-%3E+in%3Atitle))
  - 0.09@nixos-26.05
  - 0.09@nixos-unstable
Affected package maintainers: cc @stigtsp

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/544184
