From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: perlPackages.DBI: security issues < 1.654
Date: Tue, 29 Sep 2026 06:02:51 +0000
Message-ID: <568122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/568122
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2794)

## [CVE-2026-88816](https://nvd.nist.gov/vuln/detail/CVE-2026-88816)

**DBI versions before 1.654 for Perl incorrectly treat numeric values as strings in FetchHashKeyName**
DBI versions before 1.654 for Perl incorrectly treat numeric values as strings in FetchHashKeyName.

fetchrow_hashref uses the string pointer of the FetchHashKeyName attribute as the key name without stringifying it first. When FetchHashKeyName has been set to an integer (IV) or floating-point (NV) value, that pointer is invalid, so reading the key name triggers a segmentation fault.

This can be triggered with the following code:

   my $dbh = DBI->connect( "dbi:ExampleP:", "", "",
       { RaiseError => 0, PrintError => 0 } );
   $dbh->{FetchHashKeyName} = 42;

   my $sth = $dbh->prepare("select mode, size, name from .");
   $sth->execute;
   $sth->fetchrow_hashref;

### References

- https://github.com/perl5-dbi/dbi/security/advisories/GHSA-f4qx-mr9m-q2hq (`vendor-advisory`)
- https://github.com/perl5-dbi/dbi/commit/70962570212dc60a5428098cf2a0462ad5945851.patch (`patch`)
- https://metacpan.org/release/HMBRAND/DBI-1.654/changes (`release-notes`)
- http://www.openwall.com/lists/oss-security/2026/09/28/13

### Affected packages

- `perlPackages.DBI` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perlPackages.DBI+in%3Atitle+-%3E+in%3Atitle))
- `perl5Packages.DBI` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perl5Packages.DBI+in%3Atitle+-%3E+in%3Atitle))

## [CVE-2026-88815](https://nvd.nist.gov/vuln/detail/CVE-2026-88815)

**DBI versions before 1.654 for Perl incorrectly treat numeric values as strings in sql_type_cast_svpv**
DBI versions before 1.654 for Perl incorrectly treat numeric values as strings in sql_type_cast_svpv.

When casting to SQL_NUMERIC, sql_type_cast_svpv passes the string pointer and length of the SV to grok_number without stringifying it first. An integer (IV) or floating-point (NV) value has no valid string pointer, so grok_number reads from an invalid address, triggering a segmentation fault.

This is reachable in Perl using the sql_type_cast function:

  my $num = 42;
  DBI::sql_type_cast( $num, DBI::SQL_NUMERIC, 0 );

### References

- https://github.com/perl5-dbi/dbi/security/advisories/GHSA-c8vq-w3wr-6979 (`vendor-advisory`)
- https://github.com/perl5-dbi/dbi/commit/e5ad87e5602da995d28b4d65df222368b58d6702.patch (`patch`)
- https://metacpan.org/release/HMBRAND/DBI-1.654/changes (`release-notes`)
- http://www.openwall.com/lists/oss-security/2026/09/28/12

### Affected packages

- `perlPackages.DBI` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perlPackages.DBI+in%3Atitle+-%3E+in%3Atitle))
- `perl5Packages.DBI` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perl5Packages.DBI+in%3Atitle+-%3E+in%3Atitle))

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/568122
