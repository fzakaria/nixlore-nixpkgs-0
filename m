From: "SohamG" <SohamG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkg/perl540Packages.PDL: Build failure
Date: Thu, 23 Oct 2025 19:30:06 +0000
Message-ID: <455007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455007
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/01f116e4df6a15f4ccdffb1bcd41096869fb385c/pkgs/top-level/perl-packages.nix#L27641

```sh
 > make[2]: Leaving directory '/build/PDL-2.025/Lib/CallExt'
       > make[2]: Entering directory '/build/PDL-2.025/Lib/Slatec'
       > make[2]: Nothing to be done for 'all'.
       > make[2]: Leaving directory '/build/PDL-2.025/Lib/Slatec'
       > make[2]: Entering directory '/build/PDL-2.025/Lib/GSL'
       > make[3]: Entering directory '/build/PDL-2.025/Lib/GSL/DIFF'
       > "/nix/store/al9x8cr5xifp3qd2f5cdzh6z603kb5ps-perl-5.40.0/bin/perl" "-I../../../blib/arch" "-I../../../blib/lib" "-MPDL::PP qw[PDL::GSL::DIFF PDL::GSL::DIFF DIFF]" gsl_diff.pd
       > cp DIFF.pm ../../../blib/lib/PDL/GSL/DIFF.pm
       > Running Mkbootstrap for DIFF ()
       > chmod 644 "DIFF.bs"
       > "/nix/store/al9x8cr5xifp3qd2f5cdzh6z603kb5ps-perl-5.40.0/bin/perl" -MExtUtils::Command::MM -e 'cp_nonempty' -- DIFF.bs ../../../blib/arch/auto/PDL/GSL/DIFF/DIFF.bs 644
       > "/nix/store/al9x8cr5xifp3qd2f5cdzh6z603kb5ps-perl-5.40.0/bin/perl" "/nix/store/al9x8cr5xifp3qd2f5cdzh6z603kb5ps-perl-5.40.0/lib/perl5/5.40.0/ExtUtils/xsubpp"  -typemap '/nix/store/al9x8cr5xifp3qd2f5cdzh6z603kb5ps-perl-5.40.0/lib/perl5/5.40.0/ExtUtils/typemap' -typemap '/build/PDL-2.025/Basic/Core/typemap.pdl'  DIFF.xs > DIFF.xsc
       > mv DIFF.xsc DIFF.c
       > gcc -c  "-I/build/PDL-2.025/Basic/Core"   -I/nix/store/bgllzcp6m45av2qpqjgzi4qyj47z1png-gsl-2.8-dev/include -D_REENTRANT -D_GNU_SOURCE -fwrapv -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -D_LARGEFILE_SOURCE -D_FILE_OFFSET_BITS=64 -fPIC -O2   -DVERSION=\"2.025\" -DXS_VERSION=\"2.025\" -fPIC "-I/nix/store/al9x8cr5xifp3qd2f5cdzh6z603kb5ps-perl-5.40.0/lib/perl5/5.40.0/x86_64-linux-thread-multi/CORE"   DIFF.c
       > DIFF.xs: In function 'boot_PDL__GSL__DIFF':
       > DIFF.xs:3596:7: error: implicit declaration of function 'gsl_set_error_handler_off' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
       >  3596 |       gsl_set_error_handler_off();
       >       |       ^~~~~~~~~~~~~~~~~~~~~~~~~
       > make[3]: *** [Makefile:326: DIFF.o] Error 1
       > make[3]: Leaving directory '/build/PDL-2.025/Lib/GSL/DIFF'
       > make[2]: *** [Makefile:468: subdirs] Error 2
       > make[2]: Leaving directory '/build/PDL-2.025/Lib/GSL'
       > make[1]: *** [Makefile:504: subdirs] Error 2
       > make[1]: Leaving directory '/build/PDL-2.025/Lib'
       > make: *** [Makefile:553: subdirs] Error 2
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/455007
