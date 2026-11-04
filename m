From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Furl versions through 3.15 for Perl allow memory exhaustion via unbounded decompression of HTTP responses
Date: Wed, 04 Nov 2026 08:10:37 +0000
Message-ID: <583057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583057
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3309)

## [CVE-2026-65059](https://tracker.security.nixos.org/suggestions/by-id/65182) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-65059))

**Furl versions through 3.15 for Perl allow memory exhaustion via unbounded decompression of HTTP responses**
Furl versions through 3.15 for Perl allow memory exhaustion via unbounded decompression of HTTP responses.

Furl inflates a response body sent with a gzip, x-gzip or deflate Content-Encoding and appends the output to the response string with no size limit. It does this whether or not the request asked for compression, and no option caps the decompressed size. Responses read with write_file or write_code are streamed rather than held in memory.

A malicious server, or an attacker on a plain HTTP connection, can send a small compressed response that expands to exhaust the client's memory and end the process.

### References

- https://metacpan.org/release/SYOHEX/Furl-3.15/source/lib/Furl/ZlibStream.pm (`technical-description`)
- https://github.com/tokuhirom/Furl/pull/139 (`issue-tracking`)
- http://www.openwall.com/lists/oss-security/2026/11/02/5

## Affected packages

- `perlPackages.Furl` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perlPackages.Furl+in%3Atitle+-%3E+in%3Atitle))
  - 3.14@master
  - 3.14@release-26.05
- `perl5Packages.Furl` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perl5Packages.Furl+in%3Atitle+-%3E+in%3Atitle))
  - 3.14@master
  - 3.14@release-26.05

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/583057
