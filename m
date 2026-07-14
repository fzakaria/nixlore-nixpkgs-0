From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tclPackages.expect: 5.45.4 -> 6.0a1
Date: Tue, 14 Jul 2026 19:15:05 +0000
Message-ID: <514653.c4973020396@nixpkgs.nixlore.dev>
In-Reply-To: <514653@nixpkgs.nixlore.dev>
References: <514653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514653#issuecomment-4973020396
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks dejagnu hard. Why are we upgrading to an alpha 1 release?

```
Running phase: unpackPhase
unpacking source archive /nix/store/lhfgbqdaizrv41549mm458r900qqya8r-dejagnu-1.6.3.tar.gz
source root is dejagnu-1.6.3
setting SOURCE_DATE_EPOCH to timestamp 1623898533 of file "dejagnu-1.6.3/doc/stamp-vti"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config.guess
Running phase: updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config.guess
Running phase: configurePhase
patching script interpreter paths in ../configure
../configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/lknj40dx3gc913jlf6njjrsi8haw5gkx-bash-5.3p15/bin/sh"
configure flags: --disable-dependency-tracking --prefix=/nix/store/zqwa10m8mi8ldrigvz3ag92an7pdk9hn-dejagnu-1.6.3
checking for a BSD-compatible install... /nix/store/qv3acff22i5zc5zvlrs5swdxc1dxlpz3-coreutils-9.11/bin/install -c
checking whether build environment is sane... yes
checking for a thread-safe mkdir -p... /nix/store/qv3acff22i5zc5zvlrs5swdxc1dxlpz3-coreutils-9.11/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking whether to enable maintainer-specific portions of Makefiles... no
checking whether make sets $(MAKE)... (cached) yes
checking for gawk... (cached) gawk
checking for gcc... gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether gcc accepts -g... yes
checking for gcc option to accept ISO C89... none needed
checking whether gcc understands -c and -o together... yes
checking for style of include used by make... GNU
checking dependency style of gcc... none
checking whether we are using the GNU C++ compiler... yes
checking whether g++ accepts -g... yes
checking dependency style of g++... none
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating Makefile
config.status: executing depfiles commands
Running phase: buildPhase
build flags: SHELL=/nix/store/lknj40dx3gc913jlf6njjrsi8haw5gkx-bash-5.3p15/bin/bash
Done. Now run 'make install'.
Running phase: checkPhase
Done. Now run 'make install'.
make  unit
make[1]: Entering directory '/build/dejagnu-1.6.3/build'
g++ -DPACKAGE_NAME=\"GNU\ DejaGnu\" -DPACKAGE_TARNAME=\"dejagnu\" -DPACKAGE_VERSION=\"1.6.3\" -DPACKAGE_STRING=\"GNU\ DejaGnu\ 1.6.3\" -DPACKAGE_BUGREPORT=\"bug-dejagnu@gnu.org\" -DPACKAGE_URL=\"http://www.gnu.org/software/dejagnu/\" -DPACKAGE=\"dejagnu\" -DVERSION=\"1.6.3\" -I. -I..    -I.. -g -g -O2 -c -o testsuite/libdejagnu/unit.o ../testsuite/libdejagnu/unit.cc
g++ -I.. -g -g -O2   -o unit testsuite/libdejagnu/unit.o  
make[1]: Leaving directory '/build/dejagnu-1.6.3/build'
make  check-DEJAGNU
make[1]: Entering directory '/build/dejagnu-1.6.3/build'
Making a new site.exp file ...
srcdir='..'; export srcdir; \
EXPECT=expect; export EXPECT; \
if /nix/store/lknj40dx3gc913jlf6njjrsi8haw5gkx-bash-5.3p15/bin/bash -c "../runtest --version" > /dev/null 2>&1; then \
  exit_status=0; l='launcher libdejagnu report-card runtest'; for tool in $l; do \
    if ../runtest  --tool $tool --srcdir $srcdir ; \
    then :; else exit_status=1; fi; \
  done; \
else echo "WARNING: could not find '../runtest'" 1>&2; :;\
fi; \
exit $exit_status
Using ../testsuite/lib/launcher.exp as tool init file.
Test run by nix-build-daemon on Tue Jul 14 19:11:43 2026
Native configuration is x86_64-pc-linux-gnu

		=== launcher tests ===

Schedule of variations:
    unix

Running target unix
Using ../baseboards/unix.exp as board description file for target.
Using ../config/unix.exp as generic interface file for target.
Using ../testsuite/../config/unix.exp as tool-and-target-specific interface file.
Running ../testsuite/launcher.all/command.exp ...
Running ../testsuite/launcher.all/help.exp ...
Running ../testsuite/launcher.all/interp.exp ...
Running ../testsuite/launcher.all/verbose.exp ...

		=== launcher Summary ===

# of expected passes		54
Using ../testsuite/lib/libdejagnu.exp as tool init file.
Test run by nix-build-daemon on Tue Jul 14 19:11:47 2026
Native configuration is x86_64-pc-linux-gnu

		=== libdejagnu tests ===

Schedule of variations:
    unix

Running target unix
Using ../baseboards/unix.exp as board description file for target.
Using ../config/unix.exp as generic interface file for target.
Using ../testsuite/../config/unix.exp as tool-and-target-specific interface file.
Running ../testsuite/libdejagnu/tunit.exp ...
/nix/store/lknj40dx3gc913jlf6njjrsi8haw5gkx-bash-5.3p15/bin/bash: line 4:  2345 Segmentation fault         (core dumped) ../runtest --tool $tool --srcdir $srcdir
Using ../testsuite/lib/report-card.exp as tool init file.
Test run by nix-build-daemon on Tue Jul 14 19:11:47 2026
Native configuration is x86_64-pc-linux-gnu

		=== report-card tests ===

Schedule of variations:
    unix

Running target unix
Using ../baseboards/unix.exp as board description file for target.
Using ../config/unix.exp as generic interface file for target.
Using ../testsuite/../config/unix.exp as tool-and-target-specific interface file.
Running ../testsuite/report-card.all/onetest.exp ...
/nix/store/lknj40dx3gc913jlf6njjrsi8haw5gkx-bash-5.3p15/bin/bash: line 4:  2394 Segmentation fault         (core dumped) ../runtest --tool $tool --srcdir $srcdir
Using ../testsuite/lib/runtest.exp as tool init file.
Test run by nix-build-daemon on Tue Jul 14 19:11:47 2026
Native configuration is x86_64-pc-linux-gnu

		=== runtest tests ===

Schedule of variations:
    unix

Running target unix
Using ../baseboards/unix.exp as board description file for target.
Using ../config/unix.exp as generic interface file for target.
Using ../testsuite/../config/unix.exp as tool-and-target-specific interface file.
Running ../testsuite/runtest.libs/libs.exp ...
/nix/store/lknj40dx3gc913jlf6njjrsi8haw5gkx-bash-5.3p15/bin/bash: line 4:  2471 Segmentation fault         (core dumped) ../runtest --tool $tool --srcdir $srcdir
make[1]: *** [Makefile:1097: check-DEJAGNU] Error 1
make[1]: Leaving directory '/build/dejagnu-1.6.3/build'
make: *** [Makefile:1307: check-am] Error 2
```


Backed out on staging-next.
