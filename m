From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SQL::Abstract versions before 2.000003 for Perl allow SQL injection via an arrayref column value in insert and update
Date: Sun, 08 Nov 2026 10:38:43 +0000
Message-ID: <584894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584894
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3410)

## [CVE-2026-121265](https://tracker.security.nixos.org/suggestions/by-id/67835) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-121265))

**SQL::Abstract versions before 2.000003 for Perl allow SQL injection via an arrayref column value in insert and update**
SQL::Abstract versions before 2.000003 for Perl allow SQL injection via an arrayref column value in insert and update.

With the array_datatypes option off, which is the default, insert(), update() and values() treat an arrayref column value as literal SQL. Its first element goes into the SQL text unescaped and the rest become bind values. A JSON array, or a repeated form field decoded as an arrayref, is such a value.

An application that passes request data as column values to insert or update with the default options allows SQL injection.

Releases before 2.000003 also treat an arrayref in generate() as literal SQL, including through AUTOLOAD when allow_autoload is on, whatever array_datatypes is set to.

### References

- https://metacpan.org/release/GETTY/SQL-Abstract-2.000003/changes (`release-notes`)
- https://metacpan.org/release/GETTY/SQL-Abstract-2.000003/diff/GETTY/SQL-Abstract-2.000001_04
- http://www.openwall.com/lists/oss-security/2026/11/07/10

## Affected packages

- `perlPackages.SQLAbstract` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perlPackages.SQLAbstract+in%3Atitle))
  - 2.000001@master
  - 2.000001@release-26.05
- `perl5Packages.SQLAbstract` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perl5Packages.SQLAbstract+in%3Atitle))
  - 2.000001@master
  - 2.000001@release-26.05

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/584894
