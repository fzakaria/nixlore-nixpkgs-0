From: "rosscarter154" <rosscarter154@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] perlPackages.TextCSV: fix cross-compilation
Date: Mon, 26 Oct 2026 17:13:35 +0000
Message-ID: <579303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579303
X-GitHub-Login: rosscarter154
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Text-CSV's `Makefile.PL` does `require Text::CSV` to read the version. That
loads `Text::CSV_PP`, which pulls in `Scalar::Util` (XS) or `B`. In cross
builds, `buildPerlPackage` runs `Makefile.PL` with `perl.mini`, which cannot
load XS modules, so `Makefile.PL` prints `Loading lib/Text/CSV.pm failed. No B
module?` and exits 0 without writing a Makefile — the build silently produces
an empty output.

Pre-setting `$Text::CSV::Worker` under cross stops `Text::CSV` from trying to
load a backend during configure. The installed module is unchanged; runtime
backend selection still works as before. The native derivation is byte-for-byte
identical to pre-patch (`preConfigure` is merged in via `lib.optionalAttrs`
only when `!stdenv.buildPlatform.canExecute stdenv.hostPlatform`, matching the
same predicate the generic Perl builder uses to switch to `perl.mini`).

## Testing

Native build still works:

    $ nix build .#perlPackages.TextCSV
    /nix/store/rldqqdw4lw76a2jv7g348li60z2zc7as-perl5.42.3-Text-CSV-2.03.drv

Cross build to aarch64-linux now produces a populated output (previously
empty):

    $ nix build .#pkgsCross.aarch64-multiplatform.perlPackages.TextCSV
    $ ls result/lib/perl5/site_perl/*/Text/
    CSV.pm  CSV_PP.pm

Dependent `arp-scan` (which wraps `get-oui`/`get-iab` with a `PERL5LIB`
including `TextCSV`) cross-builds; under aarch64 binfmt the aarch64
`get-oui --help` runs end-to-end, loading `Text::CSV` successfully (previously
it would have errored with `Can't locate Text/CSV.pm in @INC`):

    $ nix build .#pkgsCross.aarch64-multiplatform.arp-scan
    $ ./result/bin/get-oui --help
    .get-oui-wrapped version [unknown] calling Getopt::Std::getopts ...

A direct `Text::CSV` round-trip under aarch64 Perl via binfmt also passes:

    $ PERL5LIB=<textcsv>/lib/perl5/site_perl/5.42.3 \
        <perl>/bin/perl -MText::CSV -e '
          my $csv = Text::CSV->new({binary=>1});
          $csv->combine("a","b,c","d"); print $csv->string, "\n";
          $csv->parse(q{foo,"bar,baz",qux}); print join("|",$csv->fields),"\n";
        '
    a,"b,c",d
    foo|bar,baz|qux

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/579303
base-commit: 8c098ca6d736f4cc71ee447ab032690f8869ba59
