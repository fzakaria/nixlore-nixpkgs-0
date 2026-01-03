From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [perl-updates] Fix cross compilations of perl and modules required for nixos-container
Date: Sat, 03 Jan 2026 23:59:32 +0000
Message-ID: <452218.c3707459504@nixpkgs.nixlore.dev>
In-Reply-To: <452218@nixpkgs.nixlore.dev>
References: <452218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452218#issuecomment-3707459504
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR seems to have broken `pkgsCross.*.perlPackages.JSON`, it builds successfully on master with these commits reverted.

```
$ nix-build -A pkgsCross.aarch64-multiplatform.perlPackages.JSON
this derivation will be built:
  /nix/store/pz1aifyky3snb9fkmpknwml7hrxzad48-perl5.42.0-JSON-4.10-aarch64-unknown-linux-gnu.drv
building '/nix/store/pz1aifyky3snb9fkmpknwml7hrxzad48-perl5.42.0-JSON-4.10-aarch64-unknown-linux-gnu.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/jlm2jam7ji6vwaninvzb2ihwip3b1kqa-JSON-4.10.tar.gz
source root is JSON-4.10
setting SOURCE_DATE_EPOCH to timestamp 1665274249 of file "JSON-4.10/META.yml"
Running phase: patchPhase
patching script interpreter paths in .
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
substituteStream() in derivation perl5.42.0-JSON-4.10-aarch64-unknown-linux-gnu: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'Makefile.PL')
Loading lib/JSON.pm failed. No B module?
perl says : Can't load module B, dynamic loading not available in this perl.
  (You may need to build a new perl executable which either supports
  dynamic loading or has the B module statically linked into it.)
 at lib/JSON/backportPP.pm line 1527.
BEGIN failed--compilation aborted at /nix/store/fa8jdph7iffm7fn77zviwj7dg0v69g3d-perl-aarch64-unknown-linux-gnu-5.42.0/lib/perl5/5.42.0/aarch64-linux/B.pm line 33.
Compilation failed in require at lib/JSON/backportPP.pm line 1527.
BEGIN failed--compilation aborted at lib/JSON/backportPP.pm line 1567.
Compilation failed in require at (eval 9) line 1.
BEGIN failed--compilation aborted at (eval 9) line 1.
 at (eval 8) line 1.
Compilation failed in require at (eval 8) line 1.
Setting environmental variable 'PERL_DL_NONLAZY' to 0 may help.
No Makefile created.
Welcome to JSON (v.4.10)
=============================

 ** BACKWARD INCOMPATIBILITY **

Since version 2.90, stringification (and string comparison) for
JSON::true and JSON::false has not been overloaded. It shouldn't
matter as long as you treat them as boolean values, but a code that
expects they are stringified as "true" or "false" doesn't work as
you have expected any more.

    if (JSON::true eq 'true') {  # now fails

    print "The result is  now."; # => The result is 1 now.

And now these boolean values don't inherit JSON::Boolean, either.
When you need to test a value is a JSON boolean value or not, use
JSON::is_bool function, instead of testing the value inherits
a particular boolean class or not.

Checking if your kit is complete...
Looks good
JSON 2.5 is required for $ENV{PERL_JSON_BACKEND} = 'JSON::backportPP'
 at /nix/store/fa8jdph7iffm7fn77zviwj7dg0v69g3d-perl-aarch64-unknown-linux-gnu-5.42.0/lib/perl5/5.42.0/CPAN/Meta.pm line 616.
error: Cannot build '/nix/store/pz1aifyky3snb9fkmpknwml7hrxzad48-perl5.42.0-JSON-4.10-aarch64-unknown-linux-gnu.drv'.
       Reason: builder failed with exit code 255.
       Output paths:
         /nix/store/nn4kw99zns3hcigh9q9z9hhplni1c3j9-perl5.42.0-JSON-4.10-aarch64-unknown-linux-gnu
         /nix/store/scb2b2j1p1f5xk6p3rziy7mp89j7xc4c-perl5.42.0-JSON-4.10-aarch64-unknown-linux-gnu-devdoc
```
