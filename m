From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] font-alias: switch from fetchurl to fetchFromGitLab
Date: Tue, 26 Aug 2025 18:39:58 +0000
Message-ID: <435403.c3225301741@nixpkgs.nixlore.dev>
In-Reply-To: <435403@nixpkgs.nixlore.dev>
References: <435403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435403#issuecomment-3225301741
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 435403`
Commit: `41e0112fdfa44371a75013fe59fd807a57fed309`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- perl538Packages.PDL
- perl538Packages.PDL.devdoc
- perlPackages.PDL (perl540Packages.PDL)
- perlPackages.PDL.devdoc (perl540Packages.PDL.devdoc)
- slic3r

  :white_check_mark: 7 packages built:

- font-alias (xorg.fontalias)
- perl538Packages.OpenGL
- perl538Packages.OpenGL.devdoc
- perlPackages.OpenGL (perl540Packages.OpenGL)
- perlPackages.OpenGL.devdoc (perl540Packages.OpenGL.devdoc)
- xdummy
- xorg.fontmiscmisc

---

Error logs: `x86_64-linux`

perl538Packages.PDL
<pre>make[3]: Entering directory '/build/PDL-2.025/Lib/GSL/DIFF'
"/nix/store/g70q7kz9syjikhav3cjfh8hz8d5s2ck1-perl-5.38.2/bin/perl" "-I../../../blib/arch" "-I../../../blib/lib" "-MPDL::PP qw[PDL::GSL::DIFF PDL::GSL::DIFF DIFF]" gsl_diff.pd
cp DIFF.pm ../../../blib/lib/PDL/GSL/DIFF.pm
Running Mkbootstrap for DIFF ()
chmod 644 "DIFF.bs"
"/nix/store/g70q7kz9syjikhav3cjfh8hz8d5s2ck1-perl-5.38.2/bin/perl" -MExtUtils::Command::MM -e 'cp_nonempty' -- DIFF.bs ../../../blib/arch/auto/PDL/GSL/DIFF/DIFF.bs 644
"/nix/store/g70q7kz9syjikhav3cjfh8hz8d5s2ck1-perl-5.38.2/bin/perl" "/nix/store/g70q7kz9syjikhav3cjfh8hz8d5s2ck1-perl-5.38.2/lib/perl5/5.38.2/ExtUtils/xsubpp"  -typemap '/nix/store/g70q7kz9syjikhav3cjfh8hz8d5s2ck1-perl-5.38.2/lib/perl5/5.38.2/ExtUtils/typemap' -typemap '/build/PDL-2.025/Basic/Core/typemap.pdl'  DIFF.xs > DIFF.xsc
mv DIFF.xsc DIFF.c
gcc -c  "-I/build/PDL-2.025/Basic/Core"   -I/nix/store/hl8v199q51lg3i9fh157i5zkxl929n1y-gsl-2.8-dev/include -D_REENTRANT -D_GNU_SOURCE -fwrapv -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -D_LARGEFILE_SOURCE -D_FILE_OFFSET_BITS=64 -fPIC -O2   -DVERSION=\"2.025\" -DXS_VERSION=\"2.025\" -fPIC "-I/nix/store/g70q7kz9syjikhav3cjfh8hz8d5s2ck1-perl-5.38.2/lib/perl5/5.38.2/x86_64-linux-thread-multi/CORE"   DIFF.c
DIFF.xs: In function 'boot_PDL__GSL__DIFF':
DIFF.xs:3596:7: error: implicit declaration of function 'gsl_set_error_handler_off' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
 3596 |       gsl_set_error_handler_off();
      |       ^~~~~~~~~~~~~~~~~~~~~~~~~
make[3]: *** [Makefile:326: DIFF.o] Error 1
make[3]: Leaving directory '/build/PDL-2.025/Lib/GSL/DIFF'
make[2]: *** [Makefile:468: subdirs] Error 2
make[2]: Leaving directory '/build/PDL-2.025/Lib/GSL'
make[1]: *** [Makefile:504: subdirs] Error 2
make[1]: Leaving directory '/build/PDL-2.025/Lib'
make: *** [Makefile:553: subdirs] Error 2</pre>

perlPackages.PDL
<pre>"/nix/store/qpjyfjb09zcczrs44afly8dh9ks3zacz-perl-5.40.0/bin/perl" "-I../../../blib/arch" "-I../../../blib/lib" "-MPDL::PP qw[PDL::GSL::DIFF PDL::GSL::DIFF DIFF]" gsl_diff.pd
cp DIFF.pm ../../../blib/lib/PDL/GSL/DIFF.pm
Running Mkbootstrap for DIFF ()
chmod 644 "DIFF.bs"
"/nix/store/qpjyfjb09zcczrs44afly8dh9ks3zacz-perl-5.40.0/bin/perl" -MExtUtils::Command::MM -e 'cp_nonempty' -- DIFF.bs ../../../blib/arch/auto/PDL/GSL/DIFF/DIFF.bs 644
touch DIFF.xs
"/nix/store/qpjyfjb09zcczrs44afly8dh9ks3zacz-perl-5.40.0/bin/perl" "/nix/store/qpjyfjb09zcczrs44afly8dh9ks3zacz-perl-5.40.0/lib/perl5/5.40.0/ExtUtils/xsubpp"  -typemap '/nix/store/qpjyfjb09zcczrs44afly8dh9ks3zacz-perl-5.40.0/lib/perl5/5.40.0/ExtUtils/typemap' -typemap '/build/PDL-2.025/Basic/Core/typemap.pdl'  DIFF.xs > DIFF.xsc
mv DIFF.xsc DIFF.c
gcc -c  "-I/build/PDL-2.025/Basic/Core"   -I/nix/store/hl8v199q51lg3i9fh157i5zkxl929n1y-gsl-2.8-dev/include -D_REENTRANT -D_GNU_SOURCE -fwrapv -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -D_LARGEFILE_SOURCE -D_FILE_OFFSET_BITS=64 -fPIC -O2   -DVERSION=\"2.025\" -DXS_VERSION=\"2.025\" -fPIC "-I/nix/store/qpjyfjb09zcczrs44afly8dh9ks3zacz-perl-5.40.0/lib/perl5/5.40.0/x86_64-linux-thread-multi/CORE"   DIFF.c
DIFF.xs: In function 'boot_PDL__GSL__DIFF':
DIFF.xs:3596:7: error: implicit declaration of function 'gsl_set_error_handler_off' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
 3596 |       gsl_set_error_handler_off();
      |       ^~~~~~~~~~~~~~~~~~~~~~~~~
make[3]: *** [Makefile:326: DIFF.o] Error 1
make[3]: Leaving directory '/build/PDL-2.025/Lib/GSL/DIFF'
make[2]: *** [Makefile:468: subdirs] Error 2
make[2]: Leaving directory '/build/PDL-2.025/Lib/GSL'
make[1]: *** [Makefile:504: subdirs] Error 2
make[1]: Leaving directory '/build/PDL-2.025/Lib'
make: *** [Makefile:553: subdirs] Error 2</pre>
