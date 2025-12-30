From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evtest: source from gitlab instead of anongit
Date: Tue, 30 Dec 2025 12:30:23 +0000
Message-ID: <475261.c3699210860@nixpkgs.nixlore.dev>
In-Reply-To: <475261@nixpkgs.nixlore.dev>
References: <475261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475261#issuecomment-3699210860
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #475261
- Attribute: `evtest`
- System: `x86_64-linux`

### Step 1: Build `.src`

- **Command**: `nix-build --no-out-link --substituters '' --expr 'with import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }; evtest.src'`
- **Status**: Exit Code: 0

src Build Logs
```
this derivation will be built:
  /nix/store/rxai2r9ikshv5m0hmi8jqblbgnfvzggy-source.drv
building '/nix/store/rxai2r9ikshv5m0hmi8jqblbgnfvzggy-source.drv'...
structuredAttrs is enabled

trying https://gitlab.freedesktop.org/api/v4/projects/libevdev%2Fevtest/repository/archive.tar.gz?sha=refs%2Ftags%2Fevtest-1.36
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 21418   0 21418   0     0 21701     0  --:--:-- --:--:-- --:--:-- 21700
unpacking source archive /build/archive.tar.gz?sha=refs%2Ftags%2Fevtest-1.36
/nix/store/c7hrb2qy45rck5yvcblfjd57zfzp5gld-source

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).evtest'`
- **Status**: Exit Code: 0

Package Build Logs
```
this derivation will be built:
  /nix/store/cls63dcj5i97k2rzjfvwkdjzj7zsrkyl-evtest-1.36.drv
building '/nix/store/cls63dcj5i97k2rzjfvwkdjzj7zsrkyl-evtest-1.36.drv'...
evtest> Running phase: unpackPhase
evtest> unpacking source archive /nix/store/c7hrb2qy45rck5yvcblfjd57zfzp5gld-source
evtest> source root is source
evtest> Running phase: patchPhase
evtest> Running phase: autoreconfPhase
evtest> autoreconf: export WARNINGS=
evtest> autoreconf: Entering directory '.'
evtest> autoreconf: configure.ac: not using Gettext
evtest> autoreconf: running: aclocal --force
evtest> autoreconf: configure.ac: tracing
evtest> autoreconf: configure.ac: not using Libtool
evtest> autoreconf: configure.ac: not using Intltool
evtest> autoreconf: configure.ac: not using Gtkdoc
evtest> autoreconf: running: /nix/store/0a184ki65w8ra3qmn2qc8clamfjmxdfz-autoconf-2.72/bin/autoconf --force
evtest> configure.ac:18: warning: AC_OUTPUT should be used without arguments.
evtest> configure.ac:18: You should run autoupdate.
evtest> autoreconf: running: /nix/store/0a184ki65w8ra3qmn2qc8clamfjmxdfz-autoconf-2.72/bin/autoheader --force
evtest> autoreconf: running: automake --add-missing --copy --force-missing
evtest> configure.ac:6: installing './compile'
evtest> configure.ac:3: installing './install-sh'
evtest> configure.ac:3: installing './missing'
evtest> Makefile.am: installing './depcomp'
evtest> autoreconf: Leaving directory '.'
evtest> Running phase: updateAutotoolsGnuConfigScriptsPhase
evtest> Running phase: configurePhase
evtest> patching script interpreter paths in ./configure
evtest> ./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
evtest> configure flags: --disable-dependency-tracking --prefix=/nix/store/r556wvrlml8ah6l48fk5pd3577r094fl-evtest-1.36
evtest> checking for a BSD-compatible install... /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/install -c
evtest> checking whether sleep supports fractional seconds... yes
evtest> checking filesystem timestamp resolution... 0.01
evtest> checking whether build environment is sane... yes
evtest> checking for a race-free mkdir -p... /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/mkdir -p
evtest> checking for gawk... gawk
evtest> checking whether make sets $(MAKE)... yes
evtest> checking whether make supports nested variables... yes
evtest> checking xargs -n works... yes
evtest> checking whether UID '1000' is supported by ustar format... yes
evtest> checking whether GID '100' is supported by ustar format... yes
evtest> checking how to create a ustar tar archive... gnutar
evtest> checking for gcc... gcc
evtest> checking whether the C compiler works... yes
evtest> checking for C compiler default output file name... a.out
evtest> checking for suffix of executables...
evtest> checking whether we are cross compiling... no
evtest> checking for suffix of object files... o
evtest> checking whether the compiler supports GNU C... yes
evtest> checking whether gcc accepts -g... yes
evtest> checking for gcc option to enable C11 features... none needed
evtest> checking whether gcc understands -c and -o together... yes
evtest> checking whether make supports the include directive... yes (GNU style)
evtest> checking dependency style of gcc... none
evtest> checking for xmlto... no
evtest> checking for asciidoc... no
evtest> configure: WARNING: xmlto or asciidoc not found - cannot create man pages without it
evtest> checking that generated files are newer than configure... done
evtest> configure: creating ./config.status
evtest> config.status: creating Makefile
evtest> config.status: creating config.h
evtest> config.status: executing depfiles commands
evtest> Running phase: buildPhase
evtest> build flags: SHELL=/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash
evtest> make  all-am
evtest> make[1]: Entering directory '/build/source'
evtest> gcc -DHAVE_CONFIG_H -I.     -g -O2 -c -o evtest.o evtest.c
evtest> gcc  -g -O2   -o evtest evtest.o
evtest> make[1]: Leaving directory '/build/source'
evtest> Running phase: installPhase
evtest> install flags: SHELL=/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash install
evtest> make[1]: Entering directory '/build/source'
evtest>  /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/mkdir -p '/nix/store/r556wvrlml8ah6l48fk5pd3577r094fl-evtest-1.36/bin'
evtest>   /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/install -c evtest '/nix/store/r556wvrlml8ah6l48fk5pd3577r094fl-evtest-1.36/bin'
evtest> make[1]: Leaving directory '/build/source'
evtest> Running phase: fixupPhase
evtest> shrinking RPATHs of ELF executables and libraries in /nix/store/r556wvrlml8ah6l48fk5pd3577r094fl-evtest-1.36
evtest> shrinking /nix/store/r556wvrlml8ah6l48fk5pd3577r094fl-evtest-1.36/bin/evtest
evtest> checking for references to /build/ in /nix/store/r556wvrlml8ah6l48fk5pd3577r094fl-evtest-1.36...
evtest> patching script interpreter paths in /nix/store/r556wvrlml8ah6l48fk5pd3577r094fl-evtest-1.36
evtest> stripping (with command strip and flags -S -p) in  /nix/store/r556wvrlml8ah6l48fk5pd3577r094fl-evtest-1.36/bin

```
