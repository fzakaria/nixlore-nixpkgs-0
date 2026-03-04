From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logstalgia: 1.1.4 -> 1.1.5
Date: Wed, 04 Mar 2026 14:59:02 +0000
Message-ID: <496576.rc2884281381@nixpkgs.nixlore.dev>
In-Reply-To: <496576.rc2884231000@nixpkgs.nixlore.dev>
References: <496576@nixpkgs.nixlore.dev> <496576.rc2884231000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496576#discussion_r2884281381
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/logstalgia/package.nix b/pkgs/by-name/lo/logstalgia/package.nix
> @@ -21,20 +21,13 @@
> [...]
> -    # Fix build with boost 1.89
> -    rm m4/ax_boost_system.m4
> -    substituteInPlace configure.ac \
> -      --replace-fail "AX_BOOST_SYSTEM" ""
> -  '';
> -
>    nativeBuildInputs = [
>      autoreconfHook

Weird. It actually fails for me without these two lines:
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/6crdhy38vi19m4yczi0ccdn1hq81qjz7-logstalgia-1.1.5.tar.gz
source root is logstalgia-1.1.5
setting SOURCE_DATE_EPOCH to timestamp 1772589354 of file "logstalgia-1.1.5/src/textarea.cpp"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Updating Autotools / GNU config script to a newer upstream version: ./build-aux/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./build-aux/config.guess
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/3zrx6av2d1141igkcn8477cvbfqpcmcf-bash-5.3p9/bin/sh"
configure flags: --disable-dependency-tracking --prefix=/nix/store/6kqz0xj2jvihyph36h75igk3fy8zifzr-logstalgia-1.1.5 --with-boost-system=boost_system --with-boost-filesystem=boost_filesystem
configure: WARNING: unrecognized options: --with-boost-system
checking for a BSD-compatible install... /nix/store/chdj76m79c3lbwdn6bflwlqa2n2igx02-coreutils-9.10/bin/install -c
checking whether build environment is sane... yes
checking for a race-free mkdir -p... /nix/store/chdj76m79c3lbwdn6bflwlqa2n2igx02-coreutils-9.10/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking build system type... aarch64-apple-darwin25.3.0
checking host system type... aarch64-apple-darwin25.3.0
checking for a sed that does not truncate output... /nix/store/xzsihjm86aqgqarrzifrzr4sfchw4225-gnused-4.9/bin/sed
checking whether the C++ compiler works... yes
checking for C++ compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether the compiler supports GNU C++... yes
checking whether clang++ accepts -g... yes
checking for clang++ option to enable C++11 features... none needed
checking whether make supports the include directive... yes (GNU style)
checking dependency style of clang++... none
checking pkg-config is at least version 0.9.0... yes
checking for gcc... clang
checking whether the compiler supports GNU C... yes
checking whether clang accepts -g... yes
checking for clang option to enable C11 features... none needed
checking whether clang understands -c and -o together... yes
checking dependency style of clang... none
checking for stdio.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for strings.h... yes
checking for sys/stat.h... yes
checking for sys/types.h... yes
checking for unistd.h... yes
checking for GL/gl.h... no
checking for OpenGL/gl.h... yes
checking for compiling a minimal OpenGL program... yes
checking for linking a minimal OpenGL program... yes
checking for OpenGL/glu.h... yes
checking for compiling a minimal OpenGL Utility (GLU) program... yes
checking for linking a minimal GLU program... yes
checking if GLU varargs tesselator is using non-standard form... no
checking for FT2... yes
checking for PCRE2... yes
checking for GLEW... yes
checking for SDL2... yes
checking for PNG... yes
checking for IMG_LoadPNG_RW... yes
checking for IMG_LoadJPG_RW... yes
checking for boostlib >= 1.69 (106900)... yes
checking whether the Boost::Filesystem library is available... yes
checking for exit in -lboost_filesystem... yes
checking for glm/glm.hpp... yes
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating Makefile
config.status: executing depfiles commands
configure: WARNING: unrecognized options: --with-boost-system
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/3zrx6av2d1141igkcn8477cvbfqpcmcf-bash-5.3p9/bin/bash
 cd . && /nix/store/3zrx6av2d1141igkcn8477cvbfqpcmcf-bash-5.3p9/bin/bash /nix/var/nix/builds/nix-78562-1918800817/logstalgia-1.1.5/build-aux/missing automake-1.16 --foreign
/nix/var/nix/builds/nix-78562-1918800817/logstalgia-1.1.5/build-aux/missing: line 81: automake-1.16: command not found
WARNING: 'automake-1.16' is missing on your system.
         You should only need it if you modified 'Makefile.am' or
         'configure.ac' or m4 files included by 'configure.ac'.
         The 'automake' program is part of the GNU Automake package:
         <https://www.gnu.org/software/automake>
         It also requires GNU Autoconf, GNU m4 and Perl in order to run:
         <https://www.gnu.org/software/autoconf>
         <https://www.gnu.org/software/m4/>
         <https://www.perl.org/>
make: *** [Makefile:473: Makefile.in] Error 1
```
