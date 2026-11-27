From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PDF::API2 versions before 2.049 for Perl allow unbounded recursion via circular cross-reference chains in readxrtr
Date: Fri, 27 Nov 2026 13:49:36 +0000
Message-ID: <594116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/594116
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3653)

## [CVE-2026-135092](https://tracker.security.nixos.org/suggestions/by-id/79006) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-135092))

**PDF::API2 versions before 2.049 for Perl allow unbounded recursion via circular cross-reference chains in readxrtr**
PDF::API2 versions before 2.049 for Perl allow unbounded recursion via circular cross-reference chains in readxrtr.

When a PDF is opened, readxrtr reads each cross-reference table and calls itself on the offset in the trailer's /Prev entry. Nothing records which offsets it has already read, so a /Prev entry pointing back to an earlier table, or to its own, makes it recurse without end.

An attacker who supplies a crafted PDF can cause a denial of service in any application that opens it.

### References

- https://github.com/ssimms/pdfapi2/commit/70a5ab29638bd92205ecc5186ca8728609f0f706.patch (`patch`)
- https://metacpan.org/release/SSIMMS/PDF-API2-2.049/changes (`release-notes`)

## Affected packages

- `perlPackages.PDFAPI2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perlPackages.PDFAPI2+in%3Atitle))
  - 2.045@master
  - 2.045@release-26.05
  - 2.045@release-26.11
- `perl5Packages.PDFAPI2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perl5Packages.PDFAPI2+in%3Atitle))
  - 2.045@master
  - 2.045@release-26.05
  - 2.045@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/594116
