From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ustreamer: add withPython option
Date: Mon, 24 Nov 2025 08:21:35 +0000
Message-ID: <430471.rc2555070038@nixpkgs.nixlore.dev>
In-Reply-To: <430471.rc2553727974@nixpkgs.nixlore.dev>
References: <430471@nixpkgs.nixlore.dev> <430471.rc2553727974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430471#discussion_r2555070038
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/us/ustreamer/package.nix b/pkgs/by-name/us/ustreamer/package.nix
> @@ -36,6 +39,16 @@ stdenv.mkDerivation rec {
> [...]
> +  ++ lib.optionals withPython (
> +    with python3Packages;
> +    [
> +      python3
> +      setuptools
> +      wheel
> +      build
> +      pip

Without pip :

build log
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/j52rfhlkq82rkbmrvwlbkw53l4pmi9yv-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j5 SHELL=/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash PREFIX=/nix/store/aii5ws0xxzr34zh84k2fq050dbix5v0d-ustreamer-6.39 WITH_V4P=1 WITH_PYTHON=1 WITH_SYSTEMD=1 WITH_JANUS=1 CFLAGS=-I/nix/store/pzbf6giz0jallp7rjshqkflfwgzak3mz-janus-gate>
make apps
make[1]: Entering directory '/build/source'
make -C src
make[2]: Entering directory '/build/source/src'
-- CC libs/base64.c
-- CC libs/capture.c
-- CC libs/fpsi.c
-- CC libs/frame.c
-- CC libs/frametext.c
-- CC libs/frametext_font.c
-- CC libs/logging.c
-- CC libs/memsink.c
-- CC libs/memsinksh.c
-- CC libs/options.c
-- CC libs/queue.c
-- CC libs/ring.c
-- CC libs/signal.c
-- CC libs/tc358743.c
-- CC libs/unjpeg.c
-- CC ustreamer/blank.c
-- CC ustreamer/data/favicon_ico.c
-- CC ustreamer/data/index_html.c
-- CC ustreamer/encoder.c
-- CC ustreamer/encoders/cpu/encoder.c
-- CC ustreamer/encoders/hw/encoder.c
-- CC ustreamer/http/mime.c
-- CC ustreamer/http/path.c
-- CC ustreamer/http/server.c
-- CC ustreamer/http/static.c
-- CC ustreamer/http/tools.c
-- CC ustreamer/m2m.c
-- CC ustreamer/main.c
-- CC ustreamer/options.c
-- CC ustreamer/stream.c
-- CC ustreamer/workers.c
-- CC ustreamer/http/systemd/systemd.c
-- CC libs/drm/drm.c
-- CC dump/file.c
-- CC dump/main.c
-- CC v4p/main.c
== LD ustreamer-dump.bin
== LD ustreamer.bin
== LD ustreamer-v4p.bin
make[2]: Leaving directory '/build/source/src'
for i in src/*.bin; do \
        test ! -x $i || ln -sf $i `basename $i .bin`; \
done
make[1]: Leaving directory '/build/source'
make python
make[1]: Entering directory '/build/source'
make -C python
make[2]: Entering directory '/build/source/python'
== PY_BUILD ustreamer-*.so
rm -rf root
* Building sdist...
running sdist
running egg_info
creating ustreamer.egg-info
writing ustreamer.egg-info/PKG-INFO
writing dependency_links to ustreamer.egg-info/dependency_links.txt
writing top-level names to ustreamer.egg-info/top_level.txt
writing manifest file 'ustreamer.egg-info/SOURCES.txt'
reading manifest file 'ustreamer.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
writing manifest file 'ustreamer.egg-info/SOURCES.txt'
warning: sdist: standard file not found: should have one of README, README.rst, README.txt, README.md

running check
creating ustreamer-6.39
creating ustreamer-6.39/src
creating ustreamer-6.39/src/uslibs
creating ustreamer-6.39/ustreamer.egg-info
copying files to ustreamer-6.39...
copying MANIFEST.in -> ustreamer-6.39
copying setup.py -> ustreamer-6.39
copying src/ustreamer.c -> ustreamer-6.39/src
copying src/uslibs/const.h -> ustreamer-6.39/src/uslibs
copying src/uslibs/errors.h -> ustreamer-6.39/src/uslibs
copying src/uslibs/frame.c -> ustreamer-6.39/src/uslibs
copying src/uslibs/frame.h -> ustreamer-6.39/src/uslibs
copying src/uslibs/memsinksh.c -> ustreamer-6.39/src/uslibs
copying src/uslibs/memsinksh.h -> ustreamer-6.39/src/uslibs
copying src/uslibs/tools.h -> ustreamer-6.39/src/uslibs
copying src/uslibs/types.h -> ustreamer-6.39/src/uslibs
copying ustreamer.egg-info/PKG-INFO -> ustreamer-6.39/ustreamer.egg-info
copying ustreamer.egg-info/SOURCES.txt -> ustreamer-6.39/ustreamer.egg-info
copying ustreamer.egg-info/dependency_links.txt -> ustreamer-6.39/ustreamer.egg-info
copying ustreamer.egg-info/top_level.txt -> ustreamer-6.39/ustreamer.egg-info
copying ustreamer.egg-info/SOURCES.txt -> ustreamer-6.39/ustreamer.egg-info
Writing ustreamer-6.39/setup.cfg
Creating tar archive
removing 'ustreamer-6.39' (and everything under it)
* Building wheel from sdist
* Building wheel...
running bdist_wheel
running build
running build_ext
building 'ustreamer' extension
creating build/temp.linux-x86_64-cpython-313/src/uslibs
gcc -I/nix/store/pzbf6giz0jallp7rjshqkflfwgzak3mz-janus-gateway-1.3.2-dev/include/janus -fPIC -UNDEBUG -I/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/include/python3.13 -c src/uslibs/frame.c -o build/temp.linux-x86_64-cpython-313/src/uslibs/frame.o -std=c>
gcc -I/nix/store/pzbf6giz0jallp7rjshqkflfwgzak3mz-janus-gateway-1.3.2-dev/include/janus -fPIC -UNDEBUG -I/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/include/python3.13 -c src/uslibs/memsinksh.c -o build/temp.linux-x86_64-cpython-313/src/uslibs/memsinksh.>
gcc -I/nix/store/pzbf6giz0jallp7rjshqkflfwgzak3mz-janus-gateway-1.3.2-dev/include/janus -fPIC -UNDEBUG -I/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/include/python3.13 -c src/ustreamer.c -o build/temp.linux-x86_64-cpython-313/src/ustreamer.o -std=c17 -D_>
creating build/lib.linux-x86_64-cpython-313
gcc -shared -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.5.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.41-lib/lib -L/nix/store/sdyl0b9k0ijgdfwba9cgp76m81nhm387-libxcryp>
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64/wheel
copying build/lib.linux-x86_64-cpython-313/ustreamer.cpython-313-x86_64-linux-gnu.so -> build/bdist.linux-x86_64/wheel/.
running install_egg_info
running egg_info
writing ustreamer.egg-info/PKG-INFO
writing dependency_links to ustreamer.egg-info/dependency_links.txt
writing top-level names to ustreamer.egg-info/top_level.txt
reading manifest file 'ustreamer.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
writing manifest file 'ustreamer.egg-info/SOURCES.txt'
Copying ustreamer.egg-info to build/bdist.linux-x86_64/wheel/./ustreamer-6.39-py3.13.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/ustreamer-6.39.dist-info/WHEEL
creating '/build/source/python/dist/.tmp-cbiy9i4u/ustreamer-6.39-cp313-cp313-linux_x86_64.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'ustreamer.cpython-313-x86_64-linux-gnu.so'
adding 'ustreamer-6.39.dist-info/METADATA'
adding 'ustreamer-6.39.dist-info/WHEEL'
adding 'ustreamer-6.39.dist-info/top_level.txt'
adding 'ustreamer-6.39.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built ustreamer-6.39.tar.gz and ustreamer-6.39-cp313-cp313-linux_x86_64.whl
/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/bin/python3: No module named pip
make[2]: *** [Makefile:13: root] Error 1
make[2]: Leaving directory '/build/source/python'
make[1]: *** [Makefile:74: python] Error 2
make[1]: Leaving directory '/build/source'
make: *** [Makefile:58: all] Error 2
```
