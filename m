From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: perl5Packages.ModuleExtractUse
Date: Mon, 23 Nov 2026 12:45:15 +0000
Message-ID: <592107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/592107
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

6c9505eac5cf2e511fe562640f2249417c972299

### Introduction

Building **perl5Packages.ModuleExtractUse** multiple times does not yield bit-by-bit identical
results, complicating the detection of Continuous Integration (CI) breaches. For
more information on this issue, visit [reproducible-builds.org](https://reproducible-builds.org/).

Fixing bit-by-bit reproducibility also has additional advantages, such as
avoiding hard-to-reproduce bugs, making content-addressed storage more effective
and reducing rebuilds in such systems.

### Steps to reproduce

### 1. Build the package

This step will build the package. Specific arguments are passed to the command
to keep the build artifacts so we can compare them in case of differences.

Execute the following command:
```
nix-build '<nixpkgs>' -A perl5Packages.ModuleExtractUse && nix-build '<nixpkgs>' -A perl5Packages.ModuleExtractUse --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#perl5Packages.ModuleExtractUse && nix build nixpkgs#perl5Packages.ModuleExtractUse --rebuild --keep-failed
```
### 2. Compare the build artifacts

If the previous command completes successfully, no differences were found and
there's nothing to do, builds are reproducible.
If it terminates with the error message `error: derivation '<X>' may not be
deterministic: output '<Y>' differs from '<Z>'`, use `diffoscope` to investigate
the discrepancies between the two build outputs. You may need to add the
`--exclude-directory-metadata recursive` option to ignore files and directories
metadata (*e.g. timestamp*) differences.
```
nix run nixpkgs#diffoscopeMinimal -- --exclude-directory-metadata recursive <Y> <Z>
```
### 3. Examine the build log

To examine the build log, use:
```
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A perl5Packages.ModuleExtractUse)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#perl5Packages.ModuleExtractUse)
```
### Diffoscope log
```console
--- /nix/store/5wbpbc1qpjqcspfk21agcirfy28wvlrw-perl5.42.3-Module-ExtractUse-0.345
+++ /nix/store/5wbpbc1qpjqcspfk21agcirfy28wvlrw-perl5.42.3-Module-ExtractUse-0.345.check
│   --- /nix/store/5wbpbc1qpjqcspfk21agcirfy28wvlrw-perl5.42.3-Module-ExtractUse-0.345/lib
├── +++ /nix/store/5wbpbc1qpjqcspfk21agcirfy28wvlrw-perl5.42.3-Module-ExtractUse-0.345.check/lib
│ │   --- /nix/store/5wbpbc1qpjqcspfk21agcirfy28wvlrw-perl5.42.3-Module-ExtractUse-0.345/lib/perl5
│ ├── +++ /nix/store/5wbpbc1qpjqcspfk21agcirfy28wvlrw-perl5.42.3-Module-ExtractUse-0.345.check/lib/perl5
│ │ │   --- /nix/store/5wbpbc1qpjqcspfk21agcirfy28wvlrw-perl5.42.3-Module-ExtractUse-0.345/lib/perl5/site_perl
│ │ ├── +++ /nix/store/5wbpbc1qpjqcspfk21agcirfy28wvlrw-perl5.42.3-Module-ExtractUse-0.345.check/lib/perl5/site_perl
│ │ │ │   --- /nix/store/5wbpbc1qpjqcspfk21agcirfy28wvlrw-perl5.42.3-Module-ExtractUse-0.345/lib/perl5/site_perl/5.42.3
│ │ │ ├── +++ /nix/store/5wbpbc1qpjqcspfk21agcirfy28wvlrw-perl5.42.3-Module-ExtractUse-0.345.check/lib/perl5/site_perl/5.42.3
│ │ │ │ │   --- /nix/store/5wbpbc1qpjqcspfk21agcirfy28wvlrw-perl5.42.3-Module-ExtractUse-0.345/lib/perl5/site_perl/5.42.3/Module
│ │ │ │ ├── +++ /nix/store/5wbpbc1qpjqcspfk21agcirfy28wvlrw-perl5.42.3-Module-ExtractUse-0.345.check/lib/perl5/site_perl/5.42.3/Module
│ │ │ │ │ │   --- /nix/store/5wbpbc1qpjqcspfk21agcirfy28wvlrw-perl5.42.3-Module-ExtractUse-0.345/lib/perl5/site_perl/5.42.3/Module/ExtractUse
│ │ │ │ │ ├── +++ /nix/store/5wbpbc1qpjqcspfk21agcirfy28wvlrw-perl5.42.3-Module-ExtractUse-0.345.check/lib/perl5/site_perl/5.42.3/Module/ExtractUse
│ │ │ │ │ │ │   --- /nix/store/5wbpbc1qpjqcspfk21agcirfy28wvlrw-perl5.42.3-Module-ExtractUse-0.345/lib/perl5/site_perl/5.42.3/Module/ExtractUse/Grammar.pm
│ │ │ │ │ │ ├── +++ /nix/store/5wbpbc1qpjqcspfk21agcirfy28wvlrw-perl5.42.3-Module-ExtractUse-0.345.check/lib/perl5/site_perl/5.42.3/Module/ExtractUse/Grammar.pm
│ │ │ │ │ │ │ @@ -1,10 +1,11 @@
│ │ │ │ │ │ │  #
│ │ │ │ │ │ │ +our $VERSION=0.345;
│ │ │ │ │ │ │  # This parser was generated with
│ │ │ │ │ │ │ -# Parse::RecDescent version 1.967013
│ │ │ │ │ │ │ +# Parse::RecDescent version 1.967015
│ │ │ │ │ │ │  #
│ │ │ │ │ │ │  
│ │ │ │ │ │ │  package Module::ExtractUse::Grammar;
│ │ │ │ │ │ │  use Parse::RecDescent;
│ │ │ │ │ │ │  { my $ERRORS;
│ │ │ │ │ │ │  
│ │ │ │ │ │ │  
│ │ │ │ │ │ │ @@ -9620,20 +9621,20 @@
│ │ │ │ │ │ │      return $return;
│ │ │ │ │ │ │  }
│ │ │ │ │ │ │  }
│ │ │ │ │ │ │  package Module::ExtractUse::Grammar; sub new { my $self = bless( {
│ │ │ │ │ │ │                   '_AUTOACTION' => undef,
│ │ │ │ │ │ │                   '_AUTOTREE' => undef,
│ │ │ │ │ │ │                   '_check' => {
│ │ │ │ │ │ │ -                               'itempos' => '',
│ │ │ │ │ │ │ -                               'prevcolumn' => '',
│ │ │ │ │ │ │ -                               'prevline' => '',
│ │ │ │ │ │ │ -                               'prevoffset' => '',
│ │ │ │ │ │ │ -                               'thiscolumn' => '',
│ │ │ │ │ │ │ -                               'thisoffset' => ''
│ │ │ │ │ │ │ +                               'itempos' => !!0,
│ │ │ │ │ │ │ +                               'prevcolumn' => !!0,
│ │ │ │ │ │ │ +                               'prevline' => !!0,
│ │ │ │ │ │ │ +                               'prevoffset' => !!0,
│ │ │ │ │ │ │ +                               'thiscolumn' => !!0,
│ │ │ │ │ │ │ +                               'thisoffset' => !!0
│ │ │ │ │ │ │                               },
│ │ │ │ │ │ │                   'localvars' => '',
│ │ │ │ │ │ │                   'namespace' => 'Parse::RecDescent::Module::ExtractUse::Grammar',
│ │ │ │ │ │ │                   'rules' => {
│ │ │ │ │ │ │                                '_alternation_1_of_production_1_of_rule__alternation_1_of_production_1_of_rule_class_load' => bless( {
│ │ │ │ │ │ │                                                                                                                                       'calls' => [
│ │ │ │ │ │ │                                                                                                                                                    'class_load_functions'
│ │ │ │ │ │ │ @@ -12199,45 +12200,8 @@
│ │ │ │ │ │ │                                                                          }, 'Parse::RecDescent::Production' )
│ │ │ │ │ │ │                                                                 ],
│ │ │ │ │ │ │                                                      'vars' => ''
│ │ │ │ │ │ │                                                    }, 'Parse::RecDescent::Rule' )
│ │ │ │ │ │ │                              },
│ │ │ │ │ │ │                   'startcode' => ''
│ │ │ │ │ │ │                 }, 'Parse::RecDescent' );
│ │ │ │ │ │ │ -}
│ │ │ │ │ │ │ -
│ │ │ │ │ │ │ -__END__
│ │ │ │ │ │ │ -
│ │ │ │ │ │ │ -=pod
│ │ │ │ │ │ │ -
│ │ │ │ │ │ │ -=encoding UTF-8
│ │ │ │ │ │ │ -
│ │ │ │ │ │ │ -=head1 NAME
│ │ │ │ │ │ │ -
│ │ │ │ │ │ │ -Module::ExtractUse::Grammar
│ │ │ │ │ │ │ -
│ │ │ │ │ │ │ -=head1 VERSION
│ │ │ │ │ │ │ -
│ │ │ │ │ │ │ -version 0.345
│ │ │ │ │ │ │ -
│ │ │ │ │ │ │ -=head1 AUTHORS
│ │ │ │ │ │ │ -
│ │ │ │ │ │ │ -=over 4
│ │ │ │ │ │ │ -
│ │ │ │ │ │ │ -=item *
│ │ │ │ │ │ │ -
│ │ │ │ │ │ │ -Thomas Klausner <domm@cpan.org>
│ │ │ │ │ │ │ -
│ │ │ │ │ │ │ -=item *
│ │ │ │ │ │ │ -
│ │ │ │ │ │ │ -Kenichi Ishigaki <kishigaki@gmail.com>
│ │ │ │ │ │ │ -
│ │ │ │ │ │ │ -=back
│ │ │ │ │ │ │ -
│ │ │ │ │ │ │ -=head1 COPYRIGHT AND LICENSE
│ │ │ │ │ │ │ -
│ │ │ │ │ │ │ -This software is copyright (c) 2014 - 2021 by Thomas Klausner.
│ │ │ │ │ │ │ -
│ │ │ │ │ │ │ -This is free software; you can redistribute it and/or modify it under
│ │ │ │ │ │ │ -the same terms as the Perl 5 programming language system itself.
│ │ │ │ │ │ │ -
│ │ │ │ │ │ │ -=cut
│ │ │ │ │ │ │ +}
```
### Notify maintainers

This "fix" works to establish reproducibility, but it's too nasty to use as-is :)
```
     preCheck = ''
+      # Both the ./Build test and install commands re-generate
+      # the grammar file and this breaks reproducibility.
+      # Move it to a safe place and move it back in postInstall
+      mv "$(find lib -name Grammar.pm)" /build
       # Remove tests with hardcoded line numbers.
       rm t/20_parse_self.t
     '';
+    postInstall = ''
+      mv /build/Grammar.pm "$(find $out -name Grammar.pm)"
+    '';
```
@marcusramberg @stigtsp

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%226.topic%3A+reproducible+builds%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/592107
