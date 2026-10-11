From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.uvloop
Date: Sun, 11 Oct 2026 21:37:06 +0000
Message-ID: <572977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/572977
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

use latest 26.11 staging

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
error: Cannot build '/nix/store/64wvw6gjq8lbrvwq5zc4yzlidfb6d7hi-python3.14-uvloop-0.22.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/jmj7w15sb1cfpnzgwfbq4yl1279x2bb5-python3.14-uvloop-0.22.1
         /nix/store/nyl806nmv4rhgh03mal4kgvmfh486fic-python3.14-uvloop-0.22.1-dist
       Last 678 log lines:
       > Sourcing python-remove-tests-dir-hook
       > Sourcing python-catch-conflicts-hook.sh
       > Sourcing python-remove-bin-bytecode-hook.sh
       > Sourcing pypa-build-hook
       > Using pypaBuildPhase
       > Sourcing python-runtime-deps-check-hook
       > Using pythonRuntimeDepsCheckHook
       > Sourcing pypa-install-hook
       > Using pypaInstallPhase
       > Sourcing python-imports-check-hook.sh
       > Using pythonImportsCheckPhase
       > Sourcing python-metadata-check-hook.sh
       > Using pythonMetadataCheckPhase
       > Sourcing python-namespaces-hook
       > Sourcing python-catch-conflicts-hook.sh
       > Sourcing pytest-check-hook
       > Using pytestCheckPhase
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/rgpxxnq6l4zcb4nbq0g0dwaqqblwznmp-source
       > source root is source
       > setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/uvloop/sslproto.pyx"
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Executing pypaBuildPhase
       > Creating a wheel...
       > pypa build flags: --no-isolation --outdir dist/ --wheel
       > * Getting build dependencies for wheel...
       > * Building wheel...
       > /nix/store/n6pdyq1yb4a5vhccgpb0l1armx1bsknc-python3.14-setuptools-80.10.2/lib/python3.14/site-packages/setuptools/config/_apply_pyprojecttoml.py:82: SetuptoolsDeprecationWarning: `project.license` as a TOML table is deprecated
       > !!
       >
       >         ********************************************************************************
       >         Please use a simple string containing a SPDX expression for `project.license`. You can also use `project.license-files`. (Both options available on setuptools>=77.0.0).
       >
       >         By 2027-Feb-18, you need to update your project and remove deprecated calls
       >         or your builds will no longer be supported.
       >
       >         See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
       >         ********************************************************************************
       >
       > !!
       >   corresp(dist, value, root_dir)
       > /nix/store/n6pdyq1yb4a5vhccgpb0l1armx1bsknc-python3.14-setuptools-80.10.2/lib/python3.14/site-packages/setuptools/config/_apply_pyprojecttoml.py:61: SetuptoolsDeprecationWarning: License classifiers are deprecated.
       > !!
       >
       >         ********************************************************************************
       >         Please consider removing the following classifiers in favor of a SPDX license expression:
       >
       >         License :: OSI Approved :: Apache Software License
       >         License :: OSI Approved :: MIT License
       >
       >         See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
       >         ********************************************************************************
       >
       > !!
       >   dist._finalize_license_expression()
       > /nix/store/n6pdyq1yb4a5vhccgpb0l1armx1bsknc-python3.14-setuptools-80.10.2/lib/python3.14/site-packages/setuptools/dist.py:765: SetuptoolsDeprecationWarning: License classifiers are deprecated.
       > !!
       >
       >         ********************************************************************************
       >         Please consider removing the following classifiers in favor of a SPDX license expression:
       >
       >         License :: OSI Approved :: Apache Software License
       >         License :: OSI Approved :: MIT License
       >
       >         See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
       >         ********************************************************************************
       >
       > !!
       >   self._finalize_license_expression()
       > running bdist_wheel
       > running build
       > running build_py
       > creating build/lib.linux-aarch64-cpython-314/uvloop
       > copying uvloop/_testbase.py -> build/lib.linux-aarch64-cpython-314/uvloop
       > copying uvloop/_noop.py -> build/lib.linux-aarch64-cpython-314/uvloop
       > copying uvloop/_version.py -> build/lib.linux-aarch64-cpython-314/uvloop
       > copying uvloop/__init__.py -> build/lib.linux-aarch64-cpython-314/uvloop
       > running egg_info
       > creating uvloop.egg-info
       > writing uvloop.egg-info/PKG-INFO
       > writing dependency_links to uvloop.egg-info/dependency_links.txt
       > writing requirements to uvloop.egg-info/requires.txt
       > writing top-level names to uvloop.egg-info/top_level.txt
       > writing manifest file 'uvloop.egg-info/SOURCES.txt'
       > <string>:111: UserWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html. The pkg_resources package is slated for removal as early as 2025-11-30. Refrain from using this package or pin to Setuptools<81.
       > [1/1] Cythonizing uvloop/loop.pyx
       > reading manifest file 'uvloop.egg-info/SOURCES.txt'
       > reading manifest template 'MANIFEST.in'
       > warning: no files found matching '*' under directory 'vendor/libuv'
       > warning: no previously-included files matching '*' found under directory 'vendor/libuv/.git'
       > warning: no previously-included files matching '*' found under directory 'vendor/libuv/docs'
       > warning: no previously-included files matching '*' found under directory 'vendor/libuv/img'
       > adding license file 'LICENSE-APACHE'
       > adding license file 'LICENSE-MIT'
       > writing manifest file 'uvloop.egg-info/SOURCES.txt'
       > /nix/store/n6pdyq1yb4a5vhccgpb0l1armx1bsknc-python3.14-setuptools-80.10.2/lib/python3.14/site-packages/setuptools/command/build_py.py:215: _Warning: Package 'uvloop.handles' is absent from the `packages` configuration.
       > !!
       >
       >         ********************************************************************************
       >         ############################
       >         # Package would be ignored #
       >         ############################
       >         Python recognizes 'uvloop.handles' as an importable package[^1],
       >         but it is absent from setuptools' `packages` configuration.
       >
       >         This leads to an ambiguous overall configuration. If you want to distribute this
       >         package, please make sure that 'uvloop.handles' is explicitly added
       >         to the `packages` configuration field.
       >
       >         Alternatively, you can also rely on setuptools' discovery methods
       >         (for example by using `find_namespace_packages(...)`/`find_namespace:`
       >         instead of `find_packages(...)`/`find:`).
       >
       >         You can read more about "package discovery" on setuptools documentation page:
       >
       >         - https://setuptools.pypa.io/en/latest/userguide/package_discovery.html
       >
       >         If you don't want 'uvloop.handles' to be distributed and are
       >         already explicitly excluding 'uvloop.handles' via
       >         `find_namespace_packages(...)/find_namespace` or `find_packages(...)/find`,
       >         you can try to use `exclude_package_data`, or `include-package-data=False` in
       >         combination with a more fine grained `package-data` configuration.
       >
       >         You can read more about "package data files" on setuptools documentation page:
       >
       >         - https://setuptools.pypa.io/en/latest/userguide/datafiles.html
       >
       >
       >         [^1]: For Python, any directory (with suitable naming) can be imported,
       >               even if it does not contain any `.py` files.
       >               On the other hand, currently there is no concept of package data
       >               directory, all directories are treated like packages.
       >         ********************************************************************************
       >
       > !!
       >   check.warn(importable)
       > /nix/store/n6pdyq1yb4a5vhccgpb0l1armx1bsknc-python3.14-setuptools-80.10.2/lib/python3.14/site-packages/setuptools/command/build_py.py:215: _Warning: Package 'uvloop.includes' is absent from the `packages` configuration.
       > !!
       >
       >         ********************************************************************************
       >         ############################
       >         # Package would be ignored #
       >         ############################
       >         Python recognizes 'uvloop.includes' as an importable package[^1],
       >         but it is absent from setuptools' `packages` configuration.
       >
       >         This leads to an ambiguous overall configuration. If you want to distribute this
       >         package, please make sure that 'uvloop.includes' is explicitly added
       >         to the `packages` configuration field.
       >
       >         Alternatively, you can also rely on setuptools' discovery methods
       >         (for example by using `find_namespace_packages(...)`/`find_namespace:`
       >         instead of `find_packages(...)`/`find:`).
       >
       >         You can read more about "package discovery" on setuptools documentation page:
       >
       >         - https://setuptools.pypa.io/en/latest/userguide/package_discovery.html
       >
       >         If you don't want 'uvloop.includes' to be distributed and are
       >         already explicitly excluding 'uvloop.includes' via
       >         `find_namespace_packages(...)/find_namespace` or `find_packages(...)/find`,
       >         you can try to use `exclude_package_data`, or `include-package-data=False` in
       >         combination with a more fine grained `package-data` configuration.
       >
       >         You can read more about "package data files" on setuptools documentation page:
       >
       >         - https://setuptools.pypa.io/en/latest/userguide/datafiles.html
       >
       >
       >         [^1]: For Python, any directory (with suitable naming) can be imported,
       >               even if it does not contain any `.py` files.
       >               On the other hand, currently there is no concept of package data
       >               directory, all directories are treated like packages.
       >         ********************************************************************************
       >
       > !!
       >   check.warn(importable)
       > copying uvloop/cbhandles.pxd -> build/lib.linux-aarch64-cpython-314/uvloop
       > copying uvloop/cbhandles.pyx -> build/lib.linux-aarch64-cpython-314/uvloop
       > copying uvloop/dns.pyx -> build/lib.linux-aarch64-cpython-314/uvloop
       > copying uvloop/errors.pyx -> build/lib.linux-aarch64-cpython-314/uvloop
       > copying uvloop/loop.pxd -> build/lib.linux-aarch64-cpython-314/uvloop
       > copying uvloop/loop.pyi -> build/lib.linux-aarch64-cpython-314/uvloop
       > copying uvloop/loop.pyx -> build/lib.linux-aarch64-cpython-314/uvloop
       > copying uvloop/lru.pyx -> build/lib.linux-aarch64-cpython-314/uvloop
       > copying uvloop/pseudosock.pyx -> build/lib.linux-aarch64-cpython-314/uvloop
       > copying uvloop/py.typed -> build/lib.linux-aarch64-cpython-314/uvloop
       > copying uvloop/request.pxd -> build/lib.linux-aarch64-cpython-314/uvloop
       > copying uvloop/request.pyx -> build/lib.linux-aarch64-cpython-314/uvloop
       > copying uvloop/server.pxd -> build/lib.linux-aarch64-cpython-314/uvloop
       > copying uvloop/server.pyx -> build/lib.linux-aarch64-cpython-314/uvloop
       > copying uvloop/sslproto.pxd -> build/lib.linux-aarch64-cpython-314/uvloop
       > copying uvloop/sslproto.pyx -> build/lib.linux-aarch64-cpython-314/uvloop
       > creating build/lib.linux-aarch64-cpython-314/uvloop/handles
       > copying uvloop/handles/async_.pxd -> build/lib.linux-aarch64-cpython-314/uvloop/handles
       > copying uvloop/handles/async_.pyx -> build/lib.linux-aarch64-cpython-314/uvloop/handles
       > copying uvloop/handles/basetransport.pxd -> build/lib.linux-aarch64-cpython-314/uvloop/handles
       > copying uvloop/handles/basetransport.pyx -> build/lib.linux-aarch64-cpython-314/uvloop/handles
       > copying uvloop/handles/check.pxd -> build/lib.linux-aarch64-cpython-314/uvloop/handles
       > copying uvloop/handles/check.pyx -> build/lib.linux-aarch64-cpython-314/uvloop/handles
       > copying uvloop/handles/fsevent.pxd -> build/lib.linux-aarch64-cpython-314/uvloop/handles
       > copying uvloop/handles/fsevent.pyx -> build/lib.linux-aarch64-cpython-314/uvloop/handles
       > copying uvloop/handles/handle.pxd -> build/lib.linux-aarch64-cpython-314/uvloop/handles
       > copying uvloop/handles/handle.pyx -> build/lib.linux-aarch64-cpython-314/uvloop/handles
       > copying uvloop/handles/idle.pxd -> build/lib.linux-aarch64-cpython-314/uvloop/handles
       > copying uvloop/handles/idle.pyx -> build/lib.linux-aarch64-cpython-314/uvloop/handles
       > copying uvloop/handles/pipe.pxd -> build/lib.linux-aarch64-cpython-314/uvloop/handles
       > copying uvloop/handles/pipe.pyx -> build/lib.linux-aarch64-cpython-314/uvloop/handles
       > copying uvloop/handles/poll.pxd -> build/lib.linux-aarch64-cpython-314/uvloop/handles
       > copying uvloop/handles/poll.pyx -> build/lib.linux-aarch64-cpython-314/uvloop/handles
       > copying uvloop/handles/process.pxd -> build/lib.linux-aarch64-cpython-314/uvloop/handles
       > copying uvloop/handles/process.pyx -> build/lib.linux-aarch64-cpython-314/uvloop/handles
       > copying uvloop/handles/stream.pxd -> build/lib.linux-aarch64-cpython-314/uvloop/handles
       > copying uvloop/handles/stream.pyx -> build/lib.linux-aarch64-cpython-314/uvloop/handles
       > copying uvloop/handles/streamserver.pxd -> build/lib.linux-aarch64-cpython-314/uvloop/handles
       > copying uvloop/handles/streamserver.pyx -> build/lib.linux-aarch64-cpython-314/uvloop/handles
       > copying uvloop/handles/tcp.pxd -> build/lib.linux-aarch64-cpython-314/uvloop/handles
       > copying uvloop/handles/tcp.pyx -> build/lib.linux-aarch64-cpython-314/uvloop/handles
       > copying uvloop/handles/timer.pxd -> build/lib.linux-aarch64-cpython-314/uvloop/handles
       > copying uvloop/handles/timer.pyx -> build/lib.linux-aarch64-cpython-314/uvloop/handles
       > copying uvloop/handles/udp.pxd -> build/lib.linux-aarch64-cpython-314/uvloop/handles
       > copying uvloop/handles/udp.pyx -> build/lib.linux-aarch64-cpython-314/uvloop/handles
       > creating build/lib.linux-aarch64-cpython-314/uvloop/includes
       > copying uvloop/includes/__init__.py -> build/lib.linux-aarch64-cpython-314/uvloop/includes
       > copying uvloop/includes/consts.pxi -> build/lib.linux-aarch64-cpython-314/uvloop/includes
       > copying uvloop/includes/debug.pxd -> build/lib.linux-aarch64-cpython-314/uvloop/includes
       > copying uvloop/includes/flowcontrol.pxd -> build/lib.linux-aarch64-cpython-314/uvloop/includes
       > copying uvloop/includes/python.pxd -> build/lib.linux-aarch64-cpython-314/uvloop/includes
       > copying uvloop/includes/stdlib.pxi -> build/lib.linux-aarch64-cpython-314/uvloop/includes
       > copying uvloop/includes/system.pxd -> build/lib.linux-aarch64-cpython-314/uvloop/includes
       > copying uvloop/includes/uv.pxd -> build/lib.linux-aarch64-cpython-314/uvloop/includes
       > running build_ext
       > building 'uvloop.loop' extension
       > creating build/temp.linux-aarch64-cpython-314/uvloop
       > gcc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -fPIC -I/nix/store/hski6gvnz560dlfqkn3amjyc2i6s6cg9-python3-3.14.8/include/python3.14 -c uvloop/loop.c -o build/temp.linux-aarch64-cpython-314/uvloop/loop.o -O2
       > gcc -shared -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.8.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.42.4-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.5.9/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.53.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.9.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zstd-1.5.7/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.87/lib -L/nix/store/ijhs8615bis1zlkp6s15lx5g469hc6vf-tzdata-2026e/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.8.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.42.4-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.5.9/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.53.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.9.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zstd-1.5.7/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.87/lib -L/nix/store/ijhs8615bis1zlkp6s15lx5g469hc6vf-tzdata-2026e/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib build/temp.linux-aarch64-cpython-314/uvloop/loop.o -L/nix/store/hski6gvnz560dlfqkn3amjyc2i6s6cg9-python3-3.14.8/lib -luv -lrt -lpthread -o build/lib.linux-aarch64-cpython-314/uvloop/loop.cpython-314-aarch64-linux-gnu.so
       > installing to build/bdist.linux-aarch64/wheel
       > running install
       > running install_lib
       > creating build/bdist.linux-aarch64/wheel
       > creating build/bdist.linux-aarch64/wheel/uvloop
       > copying build/lib.linux-aarch64-cpython-314/uvloop/_testbase.py -> build/bdist.linux-aarch64/wheel/./uvloop
       > copying build/lib.linux-aarch64-cpython-314/uvloop/cbhandles.pyx -> build/bdist.linux-aarch64/wheel/./uvloop
       > copying build/lib.linux-aarch64-cpython-314/uvloop/cbhandles.pxd -> build/bdist.linux-aarch64/wheel/./uvloop
       > copying build/lib.linux-aarch64-cpython-314/uvloop/dns.pyx -> build/bdist.linux-aarch64/wheel/./uvloop
       > copying build/lib.linux-aarch64-cpython-314/uvloop/request.pyx -> build/bdist.linux-aarch64/wheel/./uvloop
       > copying build/lib.linux-aarch64-cpython-314/uvloop/loop.pxd -> build/bdist.linux-aarch64/wheel/./uvloop
       > creating build/bdist.linux-aarch64/wheel/uvloop/handles
       > copying build/lib.linux-aarch64-cpython-314/uvloop/handles/tcp.pxd -> build/bdist.linux-aarch64/wheel/./uvloop/handles
       > copying build/lib.linux-aarch64-cpython-314/uvloop/handles/pipe.pyx -> build/bdist.linux-aarch64/wheel/./uvloop/handles
       > copying build/lib.linux-aarch64-cpython-314/uvloop/handles/process.pyx -> build/bdist.linux-aarch64/wheel/./uvloop/handles
       > copying build/lib.linux-aarch64-cpython-314/uvloop/handles/timer.pxd -> build/bdist.linux-aarch64/wheel/./uvloop/handles
       > copying build/lib.linux-aarch64-cpython-314/uvloop/handles/streamserver.pxd -> build/bdist.linux-aarch64/wheel/./uvloop/handles
       > copying build/lib.linux-aarch64-cpython-314/uvloop/handles/poll.pxd -> build/bdist.linux-aarch64/wheel/./uvloop/handles
       > copying build/lib.linux-aarch64-cpython-314/uvloop/handles/pipe.pxd -> build/bdist.linux-aarch64/wheel/./uvloop/handles
       > copying build/lib.linux-aarch64-cpython-314/uvloop/handles/fsevent.pxd -> build/bdist.linux-aarch64/wheel/./uvloop/handles
       > copying build/lib.linux-aarch64-cpython-314/uvloop/handles/idle.pyx -> build/bdist.linux-aarch64/wheel/./uvloop/handles
       > copying build/lib.linux-aarch64-cpython-314/uvloop/handles/poll.pyx -> build/bdist.linux-aarch64/wheel/./uvloop/handles
       > copying build/lib.linux-aarch64-cpython-314/uvloop/handles/timer.pyx -> build/bdist.linux-aarch64/wheel/./uvloop/handles
       > copying build/lib.linux-aarch64-cpython-314/uvloop/handles/basetransport.pxd -> build/bdist.linux-aarch64/wheel/./uvloop/handles
       > copying build/lib.linux-aarch64-cpython-314/uvloop/handles/udp.pxd -> build/bdist.linux-aarch64/wheel/./uvloop/handles
       > copying build/lib.linux-aarch64-cpython-314/uvloop/handles/stream.pxd -> build/bdist.linux-aarch64/wheel/./uvloop/handles
       > copying build/lib.linux-aarch64-cpython-314/uvloop/handles/streamserver.pyx -> build/bdist.linux-aarch64/wheel/./uvloop/handles
       > copying build/lib.linux-aarch64-cpython-314/uvloop/handles/tcp.pyx -> build/bdist.linux-aarch64/wheel/./uvloop/handles
       > copying build/lib.linux-aarch64-cpython-314/uvloop/handles/basetransport.pyx -> build/bdist.linux-aarch64/wheel/./uvloop/handles
       > copying build/lib.linux-aarch64-cpython-314/uvloop/handles/check.pyx -> build/bdist.linux-aarch64/wheel/./uvloop/handles
       > copying build/lib.linux-aarch64-cpython-314/uvloop/handles/idle.pxd -> build/bdist.linux-aarch64/wheel/./uvloop/handles
       > copying build/lib.linux-aarch64-cpython-314/uvloop/handles/async_.pyx -> build/bdist.linux-aarch64/wheel/./uvloop/handles
       > copying build/lib.linux-aarch64-cpython-314/uvloop/handles/udp.pyx -> build/bdist.linux-aarch64/wheel/./uvloop/handles
       > copying build/lib.linux-aarch64-cpython-314/uvloop/handles/async_.pxd -> build/bdist.linux-aarch64/wheel/./uvloop/handles
       > copying build/lib.linux-aarch64-cpython-314/uvloop/handles/process.pxd -> build/bdist.linux-aarch64/wheel/./uvloop/handles
       > copying build/lib.linux-aarch64-cpython-314/uvloop/handles/stream.pyx -> build/bdist.linux-aarch64/wheel/./uvloop/handles
       > copying build/lib.linux-aarch64-cpython-314/uvloop/handles/fsevent.pyx -> build/bdist.linux-aarch64/wheel/./uvloop/handles
       > copying build/lib.linux-aarch64-cpython-314/uvloop/handles/handle.pxd -> build/bdist.linux-aarch64/wheel/./uvloop/handles
       > copying build/lib.linux-aarch64-cpython-314/uvloop/handles/check.pxd -> build/bdist.linux-aarch64/wheel/./uvloop/handles
       > copying build/lib.linux-aarch64-cpython-314/uvloop/handles/handle.pyx -> build/bdist.linux-aarch64/wheel/./uvloop/handles
       > copying build/lib.linux-aarch64-cpython-314/uvloop/loop.pyx -> build/bdist.linux-aarch64/wheel/./uvloop
       > copying build/lib.linux-aarch64-cpython-314/uvloop/lru.pyx -> build/bdist.linux-aarch64/wheel/./uvloop
       > copying build/lib.linux-aarch64-cpython-314/uvloop/errors.pyx -> build/bdist.linux-aarch64/wheel/./uvloop
       > copying build/lib.linux-aarch64-cpython-314/uvloop/sslproto.pxd -> build/bdist.linux-aarch64/wheel/./uvloop
       > copying build/lib.linux-aarch64-cpython-314/uvloop/_noop.py -> build/bdist.linux-aarch64/wheel/./uvloop
       > copying build/lib.linux-aarch64-cpython-314/uvloop/pseudosock.pyx -> build/bdist.linux-aarch64/wheel/./uvloop
       > creating build/bdist.linux-aarch64/wheel/uvloop/includes
       > copying build/lib.linux-aarch64-cpython-314/uvloop/includes/debug.pxd -> build/bdist.linux-aarch64/wheel/./uvloop/includes
       > copying build/lib.linux-aarch64-cpython-314/uvloop/includes/stdlib.pxi -> build/bdist.linux-aarch64/wheel/./uvloop/includes
       > copying build/lib.linux-aarch64-cpython-314/uvloop/includes/consts.pxi -> build/bdist.linux-aarch64/wheel/./uvloop/includes
       > copying build/lib.linux-aarch64-cpython-314/uvloop/includes/python.pxd -> build/bdist.linux-aarch64/wheel/./uvloop/includes
       > copying build/lib.linux-aarch64-cpython-314/uvloop/includes/uv.pxd -> build/bdist.linux-aarch64/wheel/./uvloop/includes
       > copying build/lib.linux-aarch64-cpython-314/uvloop/includes/system.pxd -> build/bdist.linux-aarch64/wheel/./uvloop/includes
       > copying build/lib.linux-aarch64-cpython-314/uvloop/includes/__init__.py -> build/bdist.linux-aarch64/wheel/./uvloop/includes
       > copying build/lib.linux-aarch64-cpython-314/uvloop/includes/flowcontrol.pxd -> build/bdist.linux-aarch64/wheel/./uvloop/includes
       > copying build/lib.linux-aarch64-cpython-314/uvloop/_version.py -> build/bdist.linux-aarch64/wheel/./uvloop
       > copying build/lib.linux-aarch64-cpython-314/uvloop/loop.pyi -> build/bdist.linux-aarch64/wheel/./uvloop
       > copying build/lib.linux-aarch64-cpython-314/uvloop/sslproto.pyx -> build/bdist.linux-aarch64/wheel/./uvloop
       > copying build/lib.linux-aarch64-cpython-314/uvloop/request.pxd -> build/bdist.linux-aarch64/wheel/./uvloop
       > copying build/lib.linux-aarch64-cpython-314/uvloop/__init__.py -> build/bdist.linux-aarch64/wheel/./uvloop
       > copying build/lib.linux-aarch64-cpython-314/uvloop/server.pxd -> build/bdist.linux-aarch64/wheel/./uvloop
       > copying build/lib.linux-aarch64-cpython-314/uvloop/server.pyx -> build/bdist.linux-aarch64/wheel/./uvloop
       > copying build/lib.linux-aarch64-cpython-314/uvloop/py.typed -> build/bdist.linux-aarch64/wheel/./uvloop
       > copying build/lib.linux-aarch64-cpython-314/uvloop/loop.cpython-314-aarch64-linux-gnu.so -> build/bdist.linux-aarch64/wheel/./uvloop
       > running install_egg_info
       > Copying uvloop.egg-info to build/bdist.linux-aarch64/wheel/./uvloop-0.22.1-py3.14.egg-info
       > running install_scripts
       > creating build/bdist.linux-aarch64/wheel/uvloop-0.22.1.dist-info/WHEEL
       > creating '/build/source/dist/.tmp-ngfk3050/uvloop-0.22.1-cp314-cp314-linux_aarch64.whl' and adding 'build/bdist.linux-aarch64/wheel' to it
       > adding 'uvloop/__init__.py'
       > adding 'uvloop/_noop.py'
       > adding 'uvloop/_testbase.py'
       > adding 'uvloop/_version.py'
       > adding 'uvloop/cbhandles.pxd'
       > adding 'uvloop/cbhandles.pyx'
       > adding 'uvloop/dns.pyx'
       > adding 'uvloop/errors.pyx'
       > adding 'uvloop/loop.cpython-314-aarch64-linux-gnu.so'
       > adding 'uvloop/loop.pxd'
       > adding 'uvloop/loop.pyi'
       > adding 'uvloop/loop.pyx'
       > adding 'uvloop/lru.pyx'
       > adding 'uvloop/pseudosock.pyx'
       > adding 'uvloop/py.typed'
       > adding 'uvloop/request.pxd'
       > adding 'uvloop/request.pyx'
       > adding 'uvloop/server.pxd'
       > adding 'uvloop/server.pyx'
       > adding 'uvloop/sslproto.pxd'
       > adding 'uvloop/sslproto.pyx'
       > adding 'uvloop/handles/async_.pxd'
       > adding 'uvloop/handles/async_.pyx'
       > adding 'uvloop/handles/basetransport.pxd'
       > adding 'uvloop/handles/basetransport.pyx'
       > adding 'uvloop/handles/check.pxd'
       > adding 'uvloop/handles/check.pyx'
       > adding 'uvloop/handles/fsevent.pxd'
       > adding 'uvloop/handles/fsevent.pyx'
       > adding 'uvloop/handles/handle.pxd'
       > adding 'uvloop/handles/handle.pyx'
       > adding 'uvloop/handles/idle.pxd'
       > adding 'uvloop/handles/idle.pyx'
       > adding 'uvloop/handles/pipe.pxd'
       > adding 'uvloop/handles/pipe.pyx'
       > adding 'uvloop/handles/poll.pxd'
       > adding 'uvloop/handles/poll.pyx'
       > adding 'uvloop/handles/process.pxd'
       > adding 'uvloop/handles/process.pyx'
       > adding 'uvloop/handles/stream.pxd'
       > adding 'uvloop/handles/stream.pyx'
       > adding 'uvloop/handles/streamserver.pxd'
       > adding 'uvloop/handles/streamserver.pyx'
       > adding 'uvloop/handles/tcp.pxd'
       > adding 'uvloop/handles/tcp.pyx'
       > adding 'uvloop/handles/timer.pxd'
       > adding 'uvloop/handles/timer.pyx'
       > adding 'uvloop/handles/udp.pxd'
       > adding 'uvloop/handles/udp.pyx'
       > adding 'uvloop/includes/__init__.py'
       > adding 'uvloop/includes/consts.pxi'
       > adding 'uvloop/includes/debug.pxd'
       > adding 'uvloop/includes/flowcontrol.pxd'
       > adding 'uvloop/includes/python.pxd'
       > adding 'uvloop/includes/stdlib.pxi'
       > adding 'uvloop/includes/system.pxd'
       > adding 'uvloop/includes/uv.pxd'
       > adding 'uvloop-0.22.1.dist-info/licenses/LICENSE-APACHE'
       > adding 'uvloop-0.22.1.dist-info/licenses/LICENSE-MIT'
       > adding 'uvloop-0.22.1.dist-info/METADATA'
       > adding 'uvloop-0.22.1.dist-info/WHEEL'
       > adding 'uvloop-0.22.1.dist-info/top_level.txt'
       > adding 'uvloop-0.22.1.dist-info/RECORD'
       > removing build/bdist.linux-aarch64/wheel
       > Successfully built uvloop-0.22.1-cp314-cp314-linux_aarch64.whl
       > Finished creating a wheel...
       > Finished executing pypaBuildPhase
       > buildPhase completed in 52 seconds
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for uvloop-0.22.1-cp314-cp314-linux_aarch64.whl
       > Finished executing pythonRuntimeDepsCheck
       > Running phase: installPhase
       > Executing pypaInstallPhase
       > Successfully installed uvloop-0.22.1-cp314-cp314-linux_aarch64.whl
       > Finished executing pypaInstallPhase
       > Running phase: pythonOutputDistPhase
       > Executing pythonOutputDistPhase
       > Finished executing pythonOutputDistPhase
       > Running phase: fixupPhase
       > shrinking RPATHs of ELF executables and libraries in /nix/store/nyl806nmv4rhgh03mal4kgvmfh486fic-python3.14-uvloop-0.22.1-dist
       > checking for references to /build/ in /nix/store/nyl806nmv4rhgh03mal4kgvmfh486fic-python3.14-uvloop-0.22.1-dist...
       > patching script interpreter paths in /nix/store/nyl806nmv4rhgh03mal4kgvmfh486fic-python3.14-uvloop-0.22.1-dist
       > shrinking RPATHs of ELF executables and libraries in /nix/store/jmj7w15sb1cfpnzgwfbq4yl1279x2bb5-python3.14-uvloop-0.22.1
       > shrinking /nix/store/jmj7w15sb1cfpnzgwfbq4yl1279x2bb5-python3.14-uvloop-0.22.1/lib/python3.14/site-packages/uvloop/loop.cpython-314-aarch64-linux-gnu.so
       > checking for references to /build/ in /nix/store/jmj7w15sb1cfpnzgwfbq4yl1279x2bb5-python3.14-uvloop-0.22.1...
       > patching script interpreter paths in /nix/store/jmj7w15sb1cfpnzgwfbq4yl1279x2bb5-python3.14-uvloop-0.22.1
       > stripping (with command strip and flags -S -p) in /nix/store/jmj7w15sb1cfpnzgwfbq4yl1279x2bb5-python3.14-uvloop-0.22.1/lib
       > Executing pythonRemoveTestsDir
       > Finished executing pythonRemoveTestsDir
       > Running phase: installCheckPhase
       > no Makefile or custom installCheckPhase, doing nothing
       > Running phase: pythonCatchConflictsPhase
       > Running phase: pythonRemoveBinBytecodePhase
       > Running phase: pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > Check whether the following modules can be imported: uvloop uvloop.loop
       > Running phase: pythonMetadataCheckPhase
       > Executing pythonMetadataCheckPhase
       > Running phase: pytestCheckPhase
       > Executing pytestCheckPhase
       > pytest flags: -m pytest --ignore-glob=tests/test_sourcecode.py --deselect=tests/test_process.py::Test_UV_Process::test_process_env_2 --deselect=tests/test_process.py::Test_AIO_Process::test_process_env_2 --deselect=tests/test_process.py::Test_UV_Process::test_process_streams_redirect --deselect=tests/test_process.py::Test_AIO_Process::test_process_streams_redirect --deselect=tests/test_process.py::Test_UV_Process::test_process_preexec_fn_1 --deselect=tests/test_process.py::Test_UV_Process::test_process_preexec_fn_2 --deselect=tests/test_base.py::TestBaseUV.test_call_at --ignore-glob=tests/test_dns.py --deselect=tests/test_tcp.py::Test_AIO_TCP::test_create_connection_open_con_addr --deselect=tests/test_tcp.py::Test_AIO_TCPSSL::test_create_connection_ssl_1 --deselect=tests/test_process.py::TestAsyncio_AIO_Process::test_cancel_post_init
       > ============================= test session starts ==============================
       > platform linux -- Python 3.14.8, pytest-9.1.1, pluggy-1.6.0
       > rootdir: /build/source
       > configfile: pyproject.toml
       > testpaths: tests
       > collected 453 items / 9 deselected / 444 selected                              
       >
       > tests/test_aiohttp.py ssss
       > tests/test_base.py .....................s............................................s......................
       > tests/test_context.py ..................s..s.s......
       > tests/test_cython.py .
       > tests/test_dealloc.py .
       > tests/test_executors.py ....
       > tests/test_fs_event.py ..
       > tests/test_libuv_api.py ..
       > tests/test_pipes.py ............
       > tests/test_process.py ........................................................................F..
       > tests/test_process_spawning.py .
       > tests/test_regr1.py .
       > tests/test_runner.py ..
       > tests/test_signals.py .....................
       > tests/test_sockets.py .................................
       > tests/test_tcp.py ...............................................................................s.sss.ssss.sss.ss..ssssssss
       > tests/test_testbase.py ...
       > tests/test_udp.py ..................ss...
       > tests/test_unix.py ..................................
       >
       > =================================== FAILURES ===================================
       > ___ Test_UV_Process_Delayed.test_process_delayed_stdio__not_paused__no_stdin ___
       > Traceback (most recent call last):
       >   File "/nix/store/hski6gvnz560dlfqkn3amjyc2i6s6cg9-python3-3.14.8/lib/python3.14/unittest/case.py", line 58, in testPartExecutor
       >     yield
       >   File "/nix/store/hski6gvnz560dlfqkn3amjyc2i6s6cg9-python3-3.14.8/lib/python3.14/unittest/case.py", line 669, in run
       >     self._callTestMethod(testMethod)
       >     ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^
       >   File "/nix/store/hski6gvnz560dlfqkn3amjyc2i6s6cg9-python3-3.14.8/lib/python3.14/unittest/case.py", line 615, in _callTestMethod
       >     result = method()
       >   File "/build/source/tests/test_process.py", line 962, in test_process_delayed_stdio__not_paused__no_stdin
       >     self.assertEqual(
       >     ~~~~~~~~~~~~~~~~^
       >         set(proto.stages),
       >         ^^^^^^^^^^^^^^^^^^
       >     ...<5 lines>...
       >             ('CL', 0, None)
       >             ^^^^^^^^^^^^^^^
       >         })
       >         ^^
       >   File "/nix/store/hski6gvnz560dlfqkn3amjyc2i6s6cg9-python3-3.14.8/lib/python3.14/unittest/case.py", line 925, in assertEqual
       >     assertion_func(first, second, msg=msg)
       >     ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/hski6gvnz560dlfqkn3amjyc2i6s6cg9-python3-3.14.8/lib/python3.14/unittest/case.py", line 1185, in assertSetEqual
       >     self.fail(self._formatMessage(msg, standardMsg))
       >     ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/hski6gvnz560dlfqkn3amjyc2i6s6cg9-python3-3.14.8/lib/python3.14/unittest/case.py", line 750, in fail
       >     raise self.failureException(msg)
       > AssertionError: Items in the second set but not the first:
       > ('CL', 0, None)
       > ('STDOUT', 'LOST')
       > =============================== warnings summary ===============================
       > tests/test_base.py::TestBaseUV::test_big_call_later_timeout
       >   /nix/store/jmj7w15sb1cfpnzgwfbq4yl1279x2bb5-python3.14-uvloop-0.22.1/lib/python3.14/site-packages/uvloop/__init__.py:164: DeprecationWarning: 'asyncio.AbstractEventLoopPolicy' is deprecated and slated for removal in Python 3.16
       >     getattr(__asyncio, 'AbstractEventLoopPolicy')  # type: ignore[misc]
       >
       > tests/test_base.py: 86 warnings
       > tests/test_context.py: 30 warnings
       > tests/test_cython.py: 1 warning
       > tests/test_dealloc.py: 1 warning
       > tests/test_executors.py: 4 warnings
       > tests/test_fs_event.py: 2 warnings
       > tests/test_libuv_api.py: 2 warnings
       > tests/test_pipes.py: 12 warnings
       > tests/test_process.py: 75 warnings
       > tests/test_regr1.py: 1 warning
       > tests/test_signals.py: 21 warnings
       > tests/test_sockets.py: 33 warnings
       > tests/test_tcp.py: 106 warnings
       > tests/test_udp.py: 23 warnings
       > tests/test_unix.py: 34 warnings
       >   /nix/store/jmj7w15sb1cfpnzgwfbq4yl1279x2bb5-python3.14-uvloop-0.22.1/lib/python3.14/site-packages/uvloop/_testbase.py:93: DeprecationWarning: 'asyncio.set_event_loop_policy' is deprecated and slated for removal in Python 3.16
       >     asyncio.set_event_loop_policy(self.new_policy())
       >
       > tests/test_base.py: 86 warnings
       > tests/test_context.py: 30 warnings
       > tests/test_cython.py: 1 warning
       > tests/test_dealloc.py: 1 warning
       > tests/test_executors.py: 4 warnings
       > tests/test_fs_event.py: 2 warnings
       > tests/test_libuv_api.py: 2 warnings
       > tests/test_pipes.py: 12 warnings
       > tests/test_process.py: 75 warnings
       > tests/test_regr1.py: 1 warning
       > tests/test_signals.py: 21 warnings
       > tests/test_sockets.py: 33 warnings
       > tests/test_tcp.py: 106 warnings
       > tests/test_udp.py: 23 warnings
       > tests/test_unix.py: 34 warnings
       >   /nix/store/jmj7w15sb1cfpnzgwfbq4yl1279x2bb5-python3.14-uvloop-0.22.1/lib/python3.14/site-packages/uvloop/_testbase.py:154: DeprecationWarning: 'asyncio.set_event_loop_policy' is deprecated and slated for removal in Python 3.16
       >     asyncio.set_event_loop_policy(None)
       >
       > tests/test_base.py::TestBaseUV::test_run_once_in_executor_plain
       >   /build/source/tests/test_base.py:320: DeprecationWarning: 'asyncio.iscoroutinefunction' is deprecated and slated for removal in Python 3.16; use inspect.iscoroutinefunction() instead
       >     await self.loop.run_in_executor(None, cb, 'a')
       >
       > tests/test_base.py::TestBaseUV::test_shutdown_default_executor
       >   /build/source/tests/test_base.py:706: DeprecationWarning: 'asyncio.iscoroutinefunction' is deprecated and slated for removal in Python 3.16; use inspect.iscoroutinefunction() instead
       >     await self.loop.run_in_executor(None, time.sleep, .1)
       >
       > tests/test_base.py: 39 warnings
       > tests/test_context.py: 15 warnings
       > tests/test_executors.py: 2 warnings
       > tests/test_pipes.py: 6 warnings
       > tests/test_process.py: 36 warnings
       > tests/test_signals.py: 10 warnings
       > tests/test_sockets.py: 9 warnings
       > tests/test_tcp.py: 46 warnings
       > tests/test_udp.py: 10 warnings
       > tests/test_unix.py: 14 warnings
       >   /nix/store/jmj7w15sb1cfpnzgwfbq4yl1279x2bb5-python3.14-uvloop-0.22.1/lib/python3.14/site-packages/uvloop/_testbase.py:333: DeprecationWarning: 'asyncio.DefaultEventLoopPolicy' is deprecated and slated for removal in Python 3.16
       >     return asyncio.DefaultEventLoopPolicy()
       >
       > tests/test_base.py::TestPolicy::test_get_event_loop_returns_running_loop
       >   /build/source/tests/test_base.py:985: DeprecationWarning: 'asyncio.DefaultEventLoopPolicy' is deprecated and slated for removal in Python 3.16
       >     class Policy(asyncio.DefaultEventLoopPolicy):
       >
       > tests/test_base.py::TestPolicy::test_get_event_loop_returns_running_loop
       >   /build/source/tests/test_base.py:991: DeprecationWarning: 'asyncio.get_event_loop_policy' is deprecated and slated for removal in Python 3.16
       >     old_policy = asyncio.get_event_loop_policy()
       >
       > tests/test_base.py::TestPolicy::test_get_event_loop_returns_running_loop
       >   /build/source/tests/test_base.py:993: DeprecationWarning: 'asyncio.set_event_loop_policy' is deprecated and slated for removal in Python 3.16
       >     asyncio.set_event_loop_policy(Policy())
       >
       > tests/test_base.py::TestPolicy::test_get_event_loop_returns_running_loop
       >   /build/source/tests/test_base.py:1003: DeprecationWarning: 'asyncio.set_event_loop_policy' is deprecated and slated for removal in Python 3.16
       >     asyncio.set_event_loop_policy(old_policy)
       >
       > tests/test_base.py::TestPolicy::test_running_loop_within_a_loop
       >   /build/source/tests/test_base.py:966: DeprecationWarning: 'asyncio.set_event_loop_policy' is deprecated and slated for removal in Python 3.16
       >     asyncio.set_event_loop_policy(uvloop.EventLoopPolicy())
       >
       > tests/test_base.py::TestPolicy::test_running_loop_within_a_loop
       >   /build/source/tests/test_base.py:980: DeprecationWarning: 'asyncio.set_event_loop_policy' is deprecated and slated for removal in Python 3.16
       >     asyncio.set_event_loop_policy(None)
       >
       > tests/test_base.py::TestPolicy::test_uvloop_policy
       >   /build/source/tests/test_base.py:950: DeprecationWarning: 'asyncio.set_event_loop_policy' is deprecated and slated for removal in Python 3.16
       >     asyncio.set_event_loop_policy(uvloop.EventLoopPolicy())
       >
       > tests/test_base.py::TestPolicy::test_uvloop_policy
       >   /build/source/tests/test_base.py:957: DeprecationWarning: 'asyncio.set_event_loop_policy' is deprecated and slated for removal in Python 3.16
       >     asyncio.set_event_loop_policy(None)
       >
       > tests/test_context.py::Test_UV_Context::test_connect_accepted_socket
       >   /build/source/tests/test_context.py:645: DeprecationWarning: 'asyncio.iscoroutinefunction' is deprecated and slated for removal in Python 3.16; use inspect.iscoroutinefunction() instead
       >     s = self.loop.run_in_executor(None, ss.accept)
       >
       > tests/test_context.py::Test_UV_Context::test_connect_accepted_socket
       >   /build/source/tests/test_context.py:652: DeprecationWarning: 'asyncio.iscoroutinefunction' is deprecated and slated for removal in Python 3.16; use inspect.iscoroutinefunction() instead
       >     cs = self.loop.run_in_executor(
       >
       > tests/test_context.py::Test_UV_Context::test_connect_accepted_socket
       >   /build/source/tests/test_context.py:663: DeprecationWarning: 'asyncio.iscoroutinefunction' is deprecated and slated for removal in Python 3.16; use inspect.iscoroutinefunction() instead
       >     await self.loop.run_in_executor(None, cs.send, b'data')
       >
       > tests/test_context.py::Test_UV_Context::test_connect_accepted_socket
       >   /build/source/tests/test_context.py:668: DeprecationWarning: 'asyncio.iscoroutinefunction' is deprecated and slated for removal in Python 3.16; use inspect.iscoroutinefunction() instead
       >     await self.loop.run_in_executor(None, cs.unwrap)
       >
       > tests/test_context.py::Test_UV_Context::test_create_connection_protocol
       >   /build/source/tests/test_context.py:520: DeprecationWarning: 'asyncio.iscoroutinefunction' is deprecated and slated for removal in Python 3.16; use inspect.iscoroutinefunction() instead
       >     s = self.loop.run_in_executor(None, accept)
       >
       > tests/test_context.py::Test_UV_Context::test_create_connection_protocol
       >   /build/source/tests/test_context.py:547: DeprecationWarning: 'asyncio.iscoroutinefunction' is deprecated and slated for removal in Python 3.16; use inspect.iscoroutinefunction() instead
       >     await self.loop.run_in_executor(None, s.send, b'data')
       >
       > tests/test_context.py::Test_UV_Context::test_create_connection_protocol
       >   /build/source/tests/test_context.py:558: DeprecationWarning: 'asyncio.iscoroutinefunction' is deprecated and slated for removal in Python 3.16; use inspect.iscoroutinefunction() instead
       >     await self.loop.run_in_executor(None, s.recv, 16384)
       >
       > tests/test_context.py::Test_UV_Context::test_create_connection_protocol
       >   /build/source/tests/test_context.py:563: DeprecationWarning: 'asyncio.iscoroutinefunction' is deprecated and slated for removal in Python 3.16; use inspect.iscoroutinefunction() instead
       >     await self.loop.run_in_executor(None, s.unwrap)
       >
       > tests/test_context.py::Test_UV_Context::test_create_ssl_server_connection_protocol
       > tests/test_context.py::Test_UV_Context::test_create_ssl_server_manual_connection_lost
       >   /build/source/tests/test_context.py:328: DeprecationWarning: 'asyncio.iscoroutinefunction' is deprecated and slated for removal in Python 3.16; use inspect.iscoroutinefunction() instead
       >     await self.loop.run_in_executor(
       >
       > tests/test_context.py::Test_UV_Context::test_create_ssl_server_connection_protocol
       > tests/test_context.py::Test_UV_Context::test_create_ssl_server_manual_connection_lost
       >   /build/source/tests/test_context.py:331: DeprecationWarning: 'asyncio.iscoroutinefunction' is deprecated and slated for removal in Python 3.16; use inspect.iscoroutinefunction() instead
       >     values['ssl_sock'] = await self.loop.run_in_executor(
       >
       > tests/test_context.py::Test_UV_Context::test_create_ssl_server_connection_protocol
       >   /build/source/tests/test_context.py:405: DeprecationWarning: 'asyncio.iscoroutinefunction' is deprecated and slated for removal in Python 3.16; use inspect.iscoroutinefunction() instead
       >     await self.loop.run_in_executor(None, ssl_sock.send, b'data')
       >
       > tests/test_context.py::Test_UV_Context::test_create_ssl_server_connection_protocol
       >   /build/source/tests/test_context.py:413: DeprecationWarning: 'asyncio.iscoroutinefunction' is deprecated and slated for removal in Python 3.16; use inspect.iscoroutinefunction() instead
       >     await self.loop.run_in_executor(None,
       >
       > tests/test_context.py::Test_UV_Context::test_create_ssl_server_connection_protocol
       >   /build/source/tests/test_context.py:419: DeprecationWarning: 'asyncio.iscoroutinefunction' is deprecated and slated for removal in Python 3.16; use inspect.iscoroutinefunction() instead
       >     await self.loop.run_in_executor(None, ssl_sock.unwrap)
       >
       > tests/test_context.py::Test_UV_Context::test_create_ssl_server_connection_protocol
       >   /build/source/tests/test_context.py:425: DeprecationWarning: 'asyncio.iscoroutinefunction' is deprecated and slated for removal in Python 3.16; use inspect.iscoroutinefunction() instead
       >     await self.loop.run_in_executor(None, ssl_sock.close)
       >
       > tests/test_context.py::Test_UV_Context::test_create_ssl_server_manual_connection_lost
       >   /build/source/tests/test_context.py:475: DeprecationWarning: 'asyncio.iscoroutinefunction' is deprecated and slated for removal in Python 3.16; use inspect.iscoroutinefunction() instead
       >     await self.loop.run_in_executor(None,
       >
       > tests/test_context.py::Test_UV_Context::test_create_ssl_server_manual_connection_lost
       >   /build/source/tests/test_context.py:486: DeprecationWarning: 'asyncio.iscoroutinefunction' is deprecated and slated for removal in Python 3.16; use inspect.iscoroutinefunction() instead
       >     await self.loop.run_in_executor(None, ssl_sock.unwrap)
       >
       > tests/test_context.py::Test_UV_Context::test_start_tls
       >   /build/source/tests/test_context.py:595: DeprecationWarning: 'asyncio.iscoroutinefunction' is deprecated and slated for removal in Python 3.16; use inspect.iscoroutinefunction() instead
       >     s = self.loop.run_in_executor(None, accept)
       >
       > tests/test_context.py::Test_UV_Context::test_start_tls
       >   /build/source/tests/test_context.py:621: DeprecationWarning: 'asyncio.iscoroutinefunction' is deprecated and slated for removal in Python 3.16; use inspect.iscoroutinefunction() instead
       >     await self.loop.run_in_executor(None, s.send, b'data')
       >
       > tests/test_context.py::Test_UV_Context::test_start_tls
       >   /build/source/tests/test_context.py:625: DeprecationWarning: 'asyncio.iscoroutinefunction' is deprecated and slated for removal in Python 3.16; use inspect.iscoroutinefunction() instead
       >     await self.loop.run_in_executor(None, s.unwrap)
       >
       > tests/test_executors.py::TestUVExecutors::test_executors_process_pool_01
       > tests/test_executors.py::TestUVExecutors::test_executors_process_pool_02
       >   /build/source/tests/test_executors.py:23: DeprecationWarning: 'asyncio.iscoroutinefunction' is deprecated and slated for removal in Python 3.16; use inspect.iscoroutinefunction() instead
       >     coros.append(self.loop.run_in_executor(pool, fib, i))
       >
       > tests/test_process_spawning.py::ProcessSpawningTestCollection::test_spawning_external_process
       >   /build/source/tests/test_process_spawning.py:48: DeprecationWarning: 'asyncio.iscoroutinefunction' is deprecated and slated for removal in Python 3.16; use inspect.iscoroutinefunction() instead
       >     call = loop.run_in_executor(executor, spawn_process)
       >
       > tests/test_runner.py::TestSourceCode::test_uvloop_run_2
       >   /build/source/tests/test_runner.py:36: DeprecationWarning: 'asyncio.DefaultEventLoopPolicy' is deprecated and slated for removal in Python 3.16
       >     loop_factory=asyncio.DefaultEventLoopPolicy().new_event_loop,
       >
       > tests/test_signals.py::Test_UV_Signals::test_signals_coro_callback
       >   /build/source/tests/test_signals.py:309: DeprecationWarning: 'asyncio.iscoroutinefunction' is deprecated and slated for removal in Python 3.16; use inspect.iscoroutinefunction() instead
       >     self.loop.add_signal_handler(signal.SIGHUP, coro)
       >
       > tests/test_signals.py::Test_UV_Signals::test_signals_invalid_signal
       >   /build/source/tests/test_signals.py:303: DeprecationWarning: 'asyncio.iscoroutinefunction' is deprecated and slated for removal in Python 3.16; use inspect.iscoroutinefunction() instead
       >     self.loop.add_signal_handler(signal.SIGKILL, lambda *a: None)
       >
       > tests/test_signals.py::Test_UV_Signals::test_signals_no_SIGCHLD
       >   /build/source/tests/test_signals.py:394: DeprecationWarning: 'asyncio.iscoroutinefunction' is deprecated and slated for removal in Python 3.16; use inspect.iscoroutinefunction() instead
       >     self.loop.add_signal_handler(signal.SIGCHLD, lambda *a: None)
       >
       > tests/test_sockets.py::TestUVSockets::test_socket_accept_recv_send
       >   /build/source/tests/test_sockets.py:32: DeprecationWarning: 'asyncio.iscoroutinefunction' is deprecated and slated for removal in Python 3.16; use inspect.iscoroutinefunction() instead
       >     fut = self.loop.run_in_executor(None, client,
       >
       > tests/test_udp.py::Test_UV_UDP::test_socketpair
       >   /build/source/tests/test_udp.py:309: DeprecationWarning: 'asyncio.iscoroutinefunction' is deprecated and slated for removal in Python 3.16; use inspect.iscoroutinefunction() instead
       >     self.loop.run_in_executor(None, s2.recv, 1024),
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/test_process.py::Test_UV_Process_Delayed::test_process_delayed_stdio__not_paused__no_stdin - AssertionError: Items in the second set but not the first:
       > = 1 failed, 411 passed, 32 skipped, 9 deselected, 1090 warnings in 75.56s (0:01:15) =
       For full logs, run:
         nix log /nix/store/64wvw6gjq8lbrvwq5zc4yzlidfb6d7hi-python3.14-uvloop-0.22.1.drv
```
### Additional context

_No response_

### System metadata

nix (Nix) 2.34.8

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/572977
