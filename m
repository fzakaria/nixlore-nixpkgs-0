From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: perlPackages.ExtUtilsTypemapsDefault: security issues < 1.07
Date: Sun, 11 Oct 2026 14:56:05 +0000
Message-ID: <572845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/572845
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2973)

## [CVE-2026-107794](https://tracker.security.nixos.org/suggestions/by-id/50863) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-107794))

**ExtUtils::Typemaps::STL::List versions before 1.07 for Perl allocate a 32 GiB array on an empty list**
ExtUtils::Typemaps::STL::List versions before 1.07 for Perl allocate a 32 GiB array on an empty list.

The OUTPUT typemaps call av_extend( av, len-1 ). On an empty list, this undeflows, and av_extend will allocate an array with 2^32 slots, leading to memory exhaustion.

Note that a similar issue was fixed in ExtUtils::Typemaps::STL::Vector version 1.05.

### References

- https://metacpan.org/release/SMUELLER/ExtUtils-Typemaps-Default-1.07/changes (`release-notes`)
- https://rt.cpan.org/Public/Bug/Display.html?id=91213 (`issue-tracking`, `related`)
- https://www.cve.org/CVERecord?id=CVE-2013-10076 (`related`)

## [CVE-2026-107373](https://tracker.security.nixos.org/suggestions/by-id/50861) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-107373))

**ExtUtils::Typemaps::STL::String versions before 1.06 for Perl T_STD_STRING typemap may read the SV length before stringifying the argument**
ExtUtils::Typemaps::STL::String versions before 1.06 for Perl T_STD_STRING typemap may read the SV length before stringifying the argument.

The typemap uses

    $var = std::string( SvPV_nolen($arg), SvCUR($arg) )

However, evaluation order for C++ arguments is not specified, and some compilers may produce code that evalutes SvCUR($arg) first.

When $arg is not a string (for example, an interger, number or a reference) then SvCUR will return an invalid value, and the program may abort or segfault.

### References

- https://metacpan.org/release/SMUELLER/ExtUtils-Typemaps-Default-1.06/changes (`release-notes`)
- https://github.com/tsee/extutils-typemap-default/commit/a6b9c298b34ddadc582961403e715d292f82a22d
- https://rt.cpan.org/Public/Bug/Display.html?id=94110 (`issue-tracking`)
- https://www.cve.org/CVERecord?id=CVE-2026-80490 (`related`)

## Affected packages

- `perlPackages.ExtUtilsTypemapsDefault` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perlPackages.ExtUtilsTypemapsDefault+in%3Atitle+-%3E+in%3Atitle))
  - 1.05@master
  - 1.05@release-25.11
  - 1.05@release-26.05
- `perl5Packages.ExtUtilsTypemapsDefault` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perl5Packages.ExtUtilsTypemapsDefault+in%3Atitle+-%3E+in%3Atitle))
  - 1.05@master
  - 1.05@release-26.05

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/572845
