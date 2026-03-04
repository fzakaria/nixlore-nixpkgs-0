From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] octavePackages: Run autoreconf hook on compiled sources
Date: Wed, 04 Mar 2026 16:56:46 +0000
Message-ID: <496611.c3998835439@nixpkgs.nixlore.dev>
In-Reply-To: <496611@nixpkgs.nixlore.dev>
References: <496611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496611#issuecomment-3998835439
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have a Windows box around to test `octavePackages.windows`, but this is what I get now (before the `meta.platforms` commit).

```
$ NIXPKGS_ALLOW_BROKEN=1 nix-shell -I "nixpkgs=$(pwd)" -p strace glibcLocales mesa gnuplot fontconfig "octave.withPackages (os: with os; [ windows ])" --command "octave-cli --eval 'pkg test windows'"
these 2 derivations will be built:
  /nix/store/xl8rh95fxnycfqahrfdc8qhgsxhc7zrz-octave-11.1.0-windows-1.7.0.drv
  /nix/store/7m7dzcgpgdnymfc5bsjchv1i7il1hycc-octave-11.1.0-env.drv
building '/nix/store/xl8rh95fxnycfqahrfdc8qhgsxhc7zrz-octave-11.1.0-windows-1.7.0.drv'...
Sourcing write-required-octave-packages-hook.sh
Using writeRequiredOctavePackagesPhase
Running phase: unpackPhase
unpacking source archive /nix/store/747zg32hj4yf7fhh1z2hqbrhq1m58sa3-source
source root is source
Running phase: patchPhase
Running phase: autoreconfPhase
/build/source/src /build/source
autoreconf: export WARNINGS=
autoreconf: Entering directory '.'
autoreconf: configure.ac: not using Gettext
autoreconf: running: aclocal --force
autoreconf: configure.ac: tracing
autoreconf: configure.ac: not using Libtool
autoreconf: configure.ac: not using Intltool
autoreconf: configure.ac: not using Gtkdoc
autoreconf: running: /nix/store/a2yh1crilf3p3vm6485nzr2xg5c9pfzc-autoconf-2.72/bin/autoconf --force
autoreconf: running: /nix/store/a2yh1crilf3p3vm6485nzr2xg5c9pfzc-autoconf-2.72/bin/autoheader --force
autoreconf: configure.ac: not using Automake
autoreconf: './config.sub' is created
autoreconf: './config.guess' is created
autoreconf: Leaving directory '.'
/build/source
Running phase: updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./src/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./src/config.guess
Running phase: buildPhase
In file included from win32api_win32part.cc:25:
/nix/store/x4bkzbjc8m4pxq1rlizcmsm1065bsv8i-octave-11.1.0/include/octave-11.1.0/octave/../octave/lo-sysdep.h:29:2: warning: #warning 'header file "lo-sysdep.h" is deprecated, use "oct-sysdep.h" instead' []
   29 | #warning 'header file "lo-sysdep.h" is deprecated, use "oct-sysdep.h" instead'
      |  ^~~~~~~
In file included from __COM__.cc:29:
/nix/store/x4bkzbjc8m4pxq1rlizcmsm1065bsv8i-octave-11.1.0/include/octave-11.1.0/octave/../octave/lo-sysdep.h:29:2: warning: #warning 'header file "lo-sysdep.h" is deprecated, use "oct-sysdep.h" instead' []
   29 | #warning 'header file "lo-sysdep.h" is deprecated, use "oct-sysdep.h" instead'
      |  ^~~~~~~
buildPhase completed in 33 seconds
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/jg9hh63hkwrj58nabhmqmrcnrgiaz6rk-octave-11.1.0-windows-1.7.0
checking for references to /build/ in /nix/store/jg9hh63hkwrj58nabhmqmrcnrgiaz6rk-octave-11.1.0-windows-1.7.0...
patching script interpreter paths in /nix/store/jg9hh63hkwrj58nabhmqmrcnrgiaz6rk-octave-11.1.0-windows-1.7.0
Running phase: writeRequiredOctavePackagesPhase
Executing writeRequiredOctavePackagesPhase
building '/nix/store/7m7dzcgpgdnymfc5bsjchv1i7il1hycc-octave-11.1.0-env.drv'...
created 6 symlinks in user environment
error: __COM__: Your system doesn't support the COM interface
error: called from
    /nix/store/ppf4qlnqif4p5mv1fbzxqzwa2vy9ln99-octave-11.1.0-env/share/octave/octave_packages/windows-1.7.0/x86_64-pc-linux-gnu-api-v61/PKG_DEL at line 2 column 1
    doc_cache_create>gen_doc_cache_in_dir at line 158 column 5
    doc_cache_create at line 62 column 6
    install>generate_lookfor_cache at line 846 column 5
    install at line 241 column 7
    pkg at line 692 column 9
error: ignoring const execution_exception& while preparing to exit
error: builder for '/nix/store/7m7dzcgpgdnymfc5bsjchv1i7il1hycc-octave-11.1.0-env.drv' failed with exit code 1;
       last 10 log lines:
       > created 6 symlinks in user environment
       > error: __COM__: Your system doesn't support the COM interface
       > error: called from
       >     /nix/store/ppf4qlnqif4p5mv1fbzxqzwa2vy9ln99-octave-11.1.0-env/share/octave/octave_packages/windows-1.7.0/x86_64-pc-linux-gnu-api-v61/PKG_DEL at line 2 column 1
       >     doc_cache_create>gen_doc_cache_in_dir at line 158 column 5
       >     doc_cache_create at line 62 column 6
       >     install>generate_lookfor_cache at line 846 column 5
       >     install at line 241 column 7
       >     pkg at line 692 column 9
       > error: ignoring const execution_exception& while preparing to exit
       For full logs, run 'nix log /nix/store/7m7dzcgpgdnymfc5bsjchv1i7il1hycc-octave-11.1.0-env.drv'.
```
