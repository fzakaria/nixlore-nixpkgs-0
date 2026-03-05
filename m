From: "DaRacci" <DaRacci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pystemd
Date: Thu, 05 Mar 2026 08:14:59 +0000
Message-ID: <496811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496811
X-GitHub-Login: DaRacci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

`nix shell github:nixos/nixpkgs/unstable#python313Packages.pystemd`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/322189428

### Relevant log output

```console
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/53s3dx26ky2fnb5w6bhyjxgcf24p6yq9-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tests/test_version.py"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
[1m* Getting build dependencies for wheel...[0m
[1/5] Cythonizing pystemd/cutils.pyx
warning: pystemd/dbusc.pxd:219:0: The 'IF' statement is deprecated and will be removed in a future Cython version. Consider using runtime conditions or C macros instead. See https://github.com/cython/cython/issues/4310
[2/5] Cythonizing pystemd/daemon.pyx
warning: pystemd/dbusc.pxd:219:0: The 'IF' statement is deprecated and will be removed in a future Cython version. Consider using runtime conditions or C macros instead. See https://github.com/cython/cython/issues/4310
[3/5] Cythonizing pystemd/dbusexc.pyx
[4/5] Cythonizing pystemd/dbuslib.pyx
warning: pystemd/dbuslib.pyx:503:6: The 'IF' statement is deprecated and will be removed in a future Cython version. Consider using runtime conditions or C macros instead. See https://github.com/cython/cython/issues/4310
warning: pystemd/dbusc.pxd:219:0: The 'IF' statement is deprecated and will be removed in a future Cython version. Consider using runtime conditions or C macros instead. See https://github.com/cython/cython/issues/4310
[5/5] Cythonizing pystemd/journal.pyx
warning: pystemd/dbusc.pxd:219:0: The 'IF' statement is deprecated and will be removed in a future Cython version. Consider using runtime conditions or C macros instead. See https://github.com/cython/cython/issues/4310
/nix/store/f3xi0pwk0lsqv918iwzzs6pph9c2s83n-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/config/_apply_pyprojecttoml.py:82: SetuptoolsWarning: `install_requires` overwritten in `pyproject.toml` (dependencies)
  corresp(dist, value, root_dir)
running egg_info
creating pystemd.egg-info
writing pystemd.egg-info/PKG-INFO
writing dependency_links to pystemd.egg-info/dependency_links.txt
writing requirements to pystemd.egg-info/requires.txt
writing top-level names to pystemd.egg-info/top_level.txt
writing manifest file 'pystemd.egg-info/SOURCES.txt'
reading manifest file 'pystemd.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
adding license file 'LICENSE'
writing manifest file 'pystemd.egg-info/SOURCES.txt'
[1m* Building wheel...[0m
/nix/store/f3xi0pwk0lsqv918iwzzs6pph9c2s83n-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/config/_apply_pyprojecttoml.py:82: SetuptoolsWarning: `install_requires` overwritten in `pyproject.toml` (dependencies)
  corresp(dist, value, root_dir)
running bdist_wheel
running build
running build_py
creating build/lib.linux-x86_64-cpython-313/pystemd
copying pystemd/__init__.py -> build/lib.linux-x86_64-cpython-313/pystemd
copying pystemd/__version__.py -> build/lib.linux-x86_64-cpython-313/pystemd
copying pystemd/base.py -> build/lib.linux-x86_64-cpython-313/pystemd
copying pystemd/exceptions.py -> build/lib.linux-x86_64-cpython-313/pystemd
copying pystemd/futures.py -> build/lib.linux-x86_64-cpython-313/pystemd
copying pystemd/run.py -> build/lib.linux-x86_64-cpython-313/pystemd
copying pystemd/utils.py -> build/lib.linux-x86_64-cpython-313/pystemd
creating build/lib.linux-x86_64-cpython-313/pystemd/systemd1
copying pystemd/systemd1/__init__.py -> build/lib.linux-x86_64-cpython-313/pystemd/systemd1
copying pystemd/systemd1/manager.py -> build/lib.linux-x86_64-cpython-313/pystemd/systemd1
copying pystemd/systemd1/unit.py -> build/lib.linux-x86_64-cpython-313/pystemd/systemd1
copying pystemd/systemd1/unit_signatures.py -> build/lib.linux-x86_64-cpython-313/pystemd/systemd1
creating build/lib.linux-x86_64-cpython-313/pystemd/machine1
copying pystemd/machine1/__init__.py -> build/lib.linux-x86_64-cpython-313/pystemd/machine1
copying pystemd/machine1/machine.py -> build/lib.linux-x86_64-cpython-313/pystemd/machine1
copying pystemd/machine1/manager.py -> build/lib.linux-x86_64-cpython-313/pystemd/machine1
creating build/lib.linux-x86_64-cpython-313/pystemd/DBus
copying pystemd/DBus/__init__.py -> build/lib.linux-x86_64-cpython-313/pystemd/DBus
running egg_info
writing pystemd.egg-info/PKG-INFO
writing dependency_links to pystemd.egg-info/dependency_links.txt
writing requirements to pystemd.egg-info/requires.txt
writing top-level names to pystemd.egg-info/top_level.txt
reading manifest file 'pystemd.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
adding license file 'LICENSE'
writing manifest file 'pystemd.egg-info/SOURCES.txt'
copying pystemd/__init__.pyi -> build/lib.linux-x86_64-cpython-313/pystemd
copying pystemd/cutils.c -> build/lib.linux-x86_64-cpython-313/pystemd
copying pystemd/cutils.pyi -> build/lib.linux-x86_64-cpython-313/pystemd
copying pystemd/cutils.pyx -> build/lib.linux-x86_64-cpython-313/pystemd
copying pystemd/daemon.c -> build/lib.linux-x86_64-cpython-313/pystemd
copying pystemd/daemon.pyi -> build/lib.linux-x86_64-cpython-313/pystemd
copying pystemd/daemon.pyx -> build/lib.linux-x86_64-cpython-313/pystemd
copying pystemd/dbusc.pxd -> build/lib.linux-x86_64-cpython-313/pystemd
copying pystemd/dbusc_v237.pxi -> build/lib.linux-x86_64-cpython-313/pystemd
copying pystemd/dbusexc.c -> build/lib.linux-x86_64-cpython-313/pystemd
copying pystemd/dbusexc.pyx -> build/lib.linux-x86_64-cpython-313/pystemd
copying pystemd/dbuslib.c -> build/lib.linux-x86_64-cpython-313/pystemd
copying pystemd/dbuslib.pyi -> build/lib.linux-x86_64-cpython-313/pystemd
copying pystemd/dbuslib.pyx -> build/lib.linux-x86_64-cpython-313/pystemd
copying pystemd/journal.c -> build/lib.linux-x86_64-cpython-313/pystemd
copying pystemd/journal.pyx -> build/lib.linux-x86_64-cpython-313/pystemd
copying pystemd/systemd1/manager.pyi -> build/lib.linux-x86_64-cpython-313/pystemd/systemd1
copying pystemd/systemd1/unit.pyi -> build/lib.linux-x86_64-cpython-313/pystemd/systemd1
running build_ext
building 'pystemd.cutils' extension
creating build/temp.linux-x86_64-cpython-313/pystemd
gcc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -fPIC -I/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/include/python3.13 -c pystemd/cutils.c -o build/temp.linux-x86_64-cpython-313/pystemd/cutils.o
gcc -shared -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.5.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.41.3-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.84/lib -L/nix/store/54wrxi0bgxyvqmyyfcvfm17qlf600yjs-tzdata-2025c/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.5.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.41.3-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.84/lib -L/nix/store/54wrxi0bgxyvqmyyfcvfm17qlf600yjs-tzdata-2025c/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib build/temp.linux-x86_64-cpython-313/pystemd/cutils.o -L/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib -lsystemd -o build/lib.linux-x86_64-cpython-313/pystemd/cutils.cpython-313-x86_64-linux-gnu.so
building 'pystemd.daemon' extension
gcc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -fPIC -I/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/include/python3.13 -c pystemd/daemon.c -o build/temp.linux-x86_64-cpython-313/pystemd/daemon.o
gcc -shared -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.5.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.41.3-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.84/lib -L/nix/store/54wrxi0bgxyvqmyyfcvfm17qlf600yjs-tzdata-2025c/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.5.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.41.3-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.84/lib -L/nix/store/54wrxi0bgxyvqmyyfcvfm17qlf600yjs-tzdata-2025c/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib build/temp.linux-x86_64-cpython-313/pystemd/daemon.o -L/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib -lsystemd -o build/lib.linux-x86_64-cpython-313/pystemd/daemon.cpython-313-x86_64-linux-gnu.so
building 'pystemd.dbusexc' extension
gcc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -fPIC -I/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/include/python3.13 -c pystemd/dbusexc.c -o build/temp.linux-x86_64-cpython-313/pystemd/dbusexc.o
gcc -shared -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.5.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.41.3-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.84/lib -L/nix/store/54wrxi0bgxyvqmyyfcvfm17qlf600yjs-tzdata-2025c/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.5.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.41.3-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.84/lib -L/nix/store/54wrxi0bgxyvqmyyfcvfm17qlf600yjs-tzdata-2025c/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib build/temp.linux-x86_64-cpython-313/pystemd/dbusexc.o -L/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib -lsystemd -o build/lib.linux-x86_64-cpython-313/pystemd/dbusexc.cpython-313-x86_64-linux-gnu.so
building 'pystemd.dbuslib' extension
gcc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -fPIC -I/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/include/python3.13 -c pystemd/dbuslib.c -o build/temp.linux-x86_64-cpython-313/pystemd/dbuslib.o
[01m[Kpystemd/dbuslib.c:[m[K In function ‘[01m[K__pyx_f_7pystemd_7dbuslib_11DbusMessage_get_priority[m[K’:
[01m[Kpystemd/dbuslib.c:7549:3:[m[K [01;35m[Kwarning: [m[K‘[01m[Ksd_bus_message_get_priority[m[K’ is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
 7549 |   [01;35m[K([m[Kvoid)(sd_bus_message_get_priority(__pyx_v_self->_msg, (&__pyx_v_ret)));
      |   [01;35m[K^[m[K
In file included from [01m[Kpystemd/dbuslib.c:1141[m[K:
[01m[K/nix/store/1zkn4iw04z7w2jg7f5v9lfc45wdk62wq-systemd-259-dev/include/systemd/sd-bus.h:191:5:[m[K [01;36m[Knote: [m[Kdeclared here
  191 | int [01;36m[Ksd_bus_message_get_priority[m[K(sd_bus_message *m, int64_t *ret) _sd_deprecated_;
      |     [01;36m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Kpystemd/dbuslib.c:[m[K In function ‘[01m[K__pyx_f_7pystemd_7dbuslib_find_closure.isra[m[K’:
[01m[Kpystemd/dbuslib.c:15601:10:[m[K [01;35m[Kwarning: [m[K‘[01m[K__pyx_v_n[m[K’ may be used uninitialized [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wmaybe-uninitialized-Wmaybe-uninitialized]8;;[m[K]
15601 |   return [01;35m[K__pyx_r[m[K;
      |          [01;35m[K^~~~~~~[m[K
[01m[Kpystemd/dbuslib.c:15426:7:[m[K [01;36m[Knote: [m[K‘[01m[K__pyx_v_n[m[K’ was declared here
15426 |   int [01;36m[K__pyx_v_n[m[K;
      |       [01;36m[K^~~~~~~~~[m[K
[01m[Kpystemd/dbuslib.c:[m[K In function ‘[01m[K__pyx_f_7pystemd_7dbuslib_4DBus__msg_append[m[K’:
[01m[Kpystemd/dbuslib.c:10027:17:[m[K [01;35m[Kwarning: [m[K‘[01m[K__pyx_v_arg_type_c[m[K’ may be used uninitialized [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wmaybe-uninitialized-Wmaybe-uninitialized]8;;[m[K]
10027 |     __pyx_v_r = [01;35m[Ksd_bus_message_append(__pyx_v_msg_call, __pyx_v_arg_type_c, ((uint8_t)__pyx_t_5))[m[K;
      |                 [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Kpystemd/dbuslib.c:9911:9:[m[K [01;36m[Knote: [m[K‘[01m[K__pyx_v_arg_type_c[m[K’ was declared here
 9911 |   char *[01;36m[K__pyx_v_arg_type_c[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
gcc -shared -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.5.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.41.3-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.84/lib -L/nix/store/54wrxi0bgxyvqmyyfcvfm17qlf600yjs-tzdata-2025c/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.5.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.41.3-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.84/lib -L/nix/store/54wrxi0bgxyvqmyyfcvfm17qlf600yjs-tzdata-2025c/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib build/temp.linux-x86_64-cpython-313/pystemd/dbuslib.o -L/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib -lsystemd -o build/lib.linux-x86_64-cpython-313/pystemd/dbuslib.cpython-313-x86_64-linux-gnu.so
building 'pystemd.journal' extension
gcc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -fPIC -I/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/include/python3.13 -c pystemd/journal.c -o build/temp.linux-x86_64-cpython-313/pystemd/journal.o
gcc -shared -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.5.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.41.3-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.84/lib -L/nix/store/54wrxi0bgxyvqmyyfcvfm17qlf600yjs-tzdata-2025c/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.5.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.41.3-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.84/lib -L/nix/store/54wrxi0bgxyvqmyyfcvfm17qlf600yjs-tzdata-2025c/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib build/temp.linux-x86_64-cpython-313/pystemd/journal.o -L/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib -lsystemd -o build/lib.linux-x86_64-cpython-313/pystemd/journal.cpython-313-x86_64-linux-gnu.so
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/pystemd
copying build/lib.linux-x86_64-cpython-313/pystemd/__init__.py -> build/bdist.linux-x86_64/wheel/./pystemd
copying build/lib.linux-x86_64-cpython-313/pystemd/__version__.py -> build/bdist.linux-x86_64/wheel/./pystemd
copying build/lib.linux-x86_64-cpython-313/pystemd/base.py -> build/bdist.linux-x86_64/wheel/./pystemd
copying build/lib.linux-x86_64-cpython-313/pystemd/exceptions.py -> build/bdist.linux-x86_64/wheel/./pystemd
copying build/lib.linux-x86_64-cpython-313/pystemd/futures.py -> build/bdist.linux-x86_64/wheel/./pystemd
copying build/lib.linux-x86_64-cpython-313/pystemd/run.py -> build/bdist.linux-x86_64/wheel/./pystemd
copying build/lib.linux-x86_64-cpython-313/pystemd/utils.py -> build/bdist.linux-x86_64/wheel/./pystemd
creating build/bdist.linux-x86_64/wheel/pystemd/systemd1
copying build/lib.linux-x86_64-cpython-313/pystemd/systemd1/__init__.py -> build/bdist.linux-x86_64/wheel/./pystemd/systemd1
copying build/lib.linux-x86_64-cpython-313/pystemd/systemd1/manager.py -> build/bdist.linux-x86_64/wheel/./pystemd/systemd1
copying build/lib.linux-x86_64-cpython-313/pystemd/systemd1/unit.py -> build/bdist.linux-x86_64/wheel/./pystemd/systemd1
copying build/lib.linux-x86_64-cpython-313/pystemd/systemd1/unit_signatures.py -> build/bdist.linux-x86_64/wheel/./pystemd/systemd1
copying build/lib.linux-x86_64-cpython-313/pystemd/systemd1/manager.pyi -> build/bdist.linux-x86_64/wheel/./pystemd/systemd1
copying build/lib.linux-x86_64-cpython-313/pystemd/systemd1/unit.pyi -> build/bdist.linux-x86_64/wheel/./pystemd/systemd1
creating build/bdist.linux-x86_64/wheel/pystemd/machine1
copying build/lib.linux-x86_64-cpython-313/pystemd/machine1/__init__.py -> build/bdist.linux-x86_64/wheel/./pystemd/machine1
copying build/lib.linux-x86_64-cpython-313/pystemd/machine1/machine.py -> build/bdist.linux-x86_64/wheel/./pystemd/machine1
copying build/lib.linux-x86_64-cpython-313/pystemd/machine1/manager.py -> build/bdist.linux-x86_64/wheel/./pystemd/machine1
creating build/bdist.linux-x86_64/wheel/pystemd/DBus
copying build/lib.linux-x86_64-cpython-313/pystemd/DBus/__init__.py -> build/bdist.linux-x86_64/wheel/./pystemd/DBus
copying build/lib.linux-x86_64-cpython-313/pystemd/__init__.pyi -> build/bdist.linux-x86_64/wheel/./pystemd
copying build/lib.linux-x86_64-cpython-313/pystemd/cutils.c -> build/bdist.linux-x86_64/wheel/./pystemd
copying build/lib.linux-x86_64-cpython-313/pystemd/cutils.pyi -> build/bdist.linux-x86_64/wheel/./pystemd
copying build/lib.linux-x86_64-cpython-313/pystemd/cutils.pyx -> build/bdist.linux-x86_64/wheel/./pystemd
copying build/lib.linux-x86_64-cpython-313/pystemd/daemon.c -> build/bdist.linux-x86_64/wheel/./pystemd
copying build/lib.linux-x86_64-cpython-313/pystemd/daemon.pyi -> build/bdist.linux-x86_64/wheel/./pystemd
copying build/lib.linux-x86_64-cpython-313/pystemd/daemon.pyx -> build/bdist.linux-x86_64/wheel/./pystemd
copying build/lib.linux-x86_64-cpython-313/pystemd/dbusc.pxd -> build/bdist.linux-x86_64/wheel/./pystemd
copying build/lib.linux-x86_64-cpython-313/pystemd/dbusc_v237.pxi -> build/bdist.linux-x86_64/wheel/./pystemd
copying build/lib.linux-x86_64-cpython-313/pystemd/dbusexc.c -> build/bdist.linux-x86_64/wheel/./pystemd
copying build/lib.linux-x86_64-cpython-313/pystemd/dbusexc.pyx -> build/bdist.linux-x86_64/wheel/./pystemd
copying build/lib.linux-x86_64-cpython-313/pystemd/dbuslib.c -> build/bdist.linux-x86_64/wheel/./pystemd
copying build/lib.linux-x86_64-cpython-313/pystemd/dbuslib.pyi -> build/bdist.linux-x86_64/wheel/./pystemd
copying build/lib.linux-x86_64-cpython-313/pystemd/dbuslib.pyx -> build/bdist.linux-x86_64/wheel/./pystemd
copying build/lib.linux-x86_64-cpython-313/pystemd/journal.c -> build/bdist.linux-x86_64/wheel/./pystemd
copying build/lib.linux-x86_64-cpython-313/pystemd/journal.pyx -> build/bdist.linux-x86_64/wheel/./pystemd
copying build/lib.linux-x86_64-cpython-313/pystemd/cutils.cpython-313-x86_64-linux-gnu.so -> build/bdist.linux-x86_64/wheel/./pystemd
copying build/lib.linux-x86_64-cpython-313/pystemd/daemon.cpython-313-x86_64-linux-gnu.so -> build/bdist.linux-x86_64/wheel/./pystemd
copying build/lib.linux-x86_64-cpython-313/pystemd/dbusexc.cpython-313-x86_64-linux-gnu.so -> build/bdist.linux-x86_64/wheel/./pystemd
copying build/lib.linux-x86_64-cpython-313/pystemd/dbuslib.cpython-313-x86_64-linux-gnu.so -> build/bdist.linux-x86_64/wheel/./pystemd
copying build/lib.linux-x86_64-cpython-313/pystemd/journal.cpython-313-x86_64-linux-gnu.so -> build/bdist.linux-x86_64/wheel/./pystemd
running install_egg_info
Copying pystemd.egg-info to build/bdist.linux-x86_64/wheel/./pystemd-0.15.3-py3.13.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/pystemd-0.15.3.dist-info/WHEEL
creating '/build/source/dist/.tmp-5njcdvtb/pystemd-0.15.3-cp313-cp313-linux_x86_64.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'pystemd/__init__.py'
adding 'pystemd/__init__.pyi'
adding 'pystemd/__version__.py'
adding 'pystemd/base.py'
adding 'pystemd/cutils.c'
adding 'pystemd/cutils.cpython-313-x86_64-linux-gnu.so'
adding 'pystemd/cutils.pyi'
adding 'pystemd/cutils.pyx'
adding 'pystemd/daemon.c'
adding 'pystemd/daemon.cpython-313-x86_64-linux-gnu.so'
adding 'pystemd/daemon.pyi'
adding 'pystemd/daemon.pyx'
adding 'pystemd/dbusc.pxd'
adding 'pystemd/dbusc_v237.pxi'
adding 'pystemd/dbusexc.c'
adding 'pystemd/dbusexc.cpython-313-x86_64-linux-gnu.so'
adding 'pystemd/dbusexc.pyx'
adding 'pystemd/dbuslib.c'
adding 'pystemd/dbuslib.cpython-313-x86_64-linux-gnu.so'
adding 'pystemd/dbuslib.pyi'
adding 'pystemd/dbuslib.pyx'
adding 'pystemd/exceptions.py'
adding 'pystemd/futures.py'
adding 'pystemd/journal.c'
adding 'pystemd/journal.cpython-313-x86_64-linux-gnu.so'
adding 'pystemd/journal.pyx'
adding 'pystemd/run.py'
adding 'pystemd/utils.py'
adding 'pystemd/DBus/__init__.py'
adding 'pystemd/machine1/__init__.py'
adding 'pystemd/machine1/machine.py'
adding 'pystemd/machine1/manager.py'
adding 'pystemd/systemd1/__init__.py'
adding 'pystemd/systemd1/manager.py'
adding 'pystemd/systemd1/manager.pyi'
adding 'pystemd/systemd1/unit.py'
adding 'pystemd/systemd1/unit.pyi'
adding 'pystemd/systemd1/unit_signatures.py'
adding 'pystemd-0.15.3.dist-info/licenses/LICENSE'
adding 'pystemd-0.15.3.dist-info/METADATA'
adding 'pystemd-0.15.3.dist-info/WHEEL'
adding 'pystemd-0.15.3.dist-info/top_level.txt'
adding 'pystemd-0.15.3.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
[1m[92mSuccessfully built [4mpystemd-0.15.3-cp313-cp313-linux_x86_64.whl[0m[1m[92m[0m
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pystemd-0.15.3-cp313-cp313-linux_x86_64.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing pypaInstallPhase
Successfully installed pystemd-0.15.3-cp313-cp313-linux_x86_64.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
@nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/bxaz2xwj3lz69l8ql0g3nz8hrqmx8cl1-python3.13-pystemd-0.15.3
shrinking /nix/store/bxaz2xwj3lz69l8ql0g3nz8hrqmx8cl1-python3.13-pystemd-0.15.3/lib/python3.13/site-packages/pystemd/cutils.cpython-313-x86_64-linux-gnu.so
shrinking /nix/store/bxaz2xwj3lz69l8ql0g3nz8hrqmx8cl1-python3.13-pystemd-0.15.3/lib/python3.13/site-packages/pystemd/daemon.cpython-313-x86_64-linux-gnu.so
shrinking /nix/store/bxaz2xwj3lz69l8ql0g3nz8hrqmx8cl1-python3.13-pystemd-0.15.3/lib/python3.13/site-packages/pystemd/dbusexc.cpython-313-x86_64-linux-gnu.so
shrinking /nix/store/bxaz2xwj3lz69l8ql0g3nz8hrqmx8cl1-python3.13-pystemd-0.15.3/lib/python3.13/site-packages/pystemd/dbuslib.cpython-313-x86_64-linux-gnu.so
shrinking /nix/store/bxaz2xwj3lz69l8ql0g3nz8hrqmx8cl1-python3.13-pystemd-0.15.3/lib/python3.13/site-packages/pystemd/journal.cpython-313-x86_64-linux-gnu.so
checking for references to /build/ in /nix/store/bxaz2xwj3lz69l8ql0g3nz8hrqmx8cl1-python3.13-pystemd-0.15.3...
patching script interpreter paths in /nix/store/bxaz2xwj3lz69l8ql0g3nz8hrqmx8cl1-python3.13-pystemd-0.15.3
stripping (with command strip and flags -S -p) in  /nix/store/bxaz2xwj3lz69l8ql0g3nz8hrqmx8cl1-python3.13-pystemd-0.15.3/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/w20kcb8j81dy7z0pdnaxjhd88178sk20-python3.13-pystemd-0.15.3-dist
checking for references to /build/ in /nix/store/w20kcb8j81dy7z0pdnaxjhd88178sk20-python3.13-pystemd-0.15.3-dist...
patching script interpreter paths in /nix/store/w20kcb8j81dy7z0pdnaxjhd88178sk20-python3.13-pystemd-0.15.3-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Running phase: pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
Running phase: pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: pystemd
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
pytest flags: -m pytest --ignore-glob=test_version.py
[1m============================= test session starts ==============================[0m
platform linux -- Python 3.13.12, pytest-9.0.2, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
[1mcollecting ... [0m[1m
collected 41 items                                                             [0m

test_base.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m                                                       [ 12%][0m
test_daemon.py [32m.[0m[32m.[0m[32m.[0m[32m                                                       [ 19%][0m
test_dbus_arg_parsing.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m                                    [ 48%][0m
test_dbuslib.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m                                                   [ 63%][0m
test_futures.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m                                                     [ 73%][0m
test_journal.py [32m.[0m[32m                                                        [ 75%][0m
test_pickle.py [32m.[0m[31mF[0m[31m                                                        [ 80%][0m
test_unit_signatures.py [32m.[0m[31m                                                [ 82%][0m
test_utils.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m                                                    [100%][0m

=================================== FAILURES ===================================
[31m[1m_______________________________ test_loaded_unit _______________________________[0m

    [0m[94mdef[39;49;00m[90m [39;49;00m[92mtest_loaded_unit[39;49;00m():[90m[39;49;00m
        unit = Unit([33m"[39;49;00m[33mfoo.service[39;49;00m[33m"[39;49;00m)[90m[39;49;00m
>       unit.load()[90m[39;49;00m

[1m[31mtest_pickle.py[0m:15: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
[1m[31m/nix/store/bxaz2xwj3lz69l8ql0g3nz8hrqmx8cl1-python3.13-pystemd-0.15.3/lib/python3.13/site-packages/pystemd/base.py[0m:115: in load
    [0munit_xml = [96mself[39;49;00m.get_introspect_xml()[90m[39;49;00m
               ^^^^^^^^^^^^^^^^^^^^^^^^^[90m[39;49;00m
[1m[31m/nix/store/bxaz2xwj3lz69l8ql0g3nz8hrqmx8cl1-python3.13-pystemd-0.15.3/lib/python3.13/site-packages/pystemd/base.py[0m:98: in get_introspect_xml
    [0m[94mwith[39;49;00m [96mself[39;49;00m.bus_context() [94mas[39;49;00m bus:[90m[39;49;00m
         ^^^^^^^^^^^^^^^^^^[90m[39;49;00m
[1m[31m/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/python3.13/contextlib.py[0m:141: in __enter__
    [0m[94mreturn[39;49;00m [96mnext[39;49;00m([96mself[39;49;00m.gen)[90m[39;49;00m
           ^^^^^^^^^^^^^^[90m[39;49;00m
[1m[31m/nix/store/bxaz2xwj3lz69l8ql0g3nz8hrqmx8cl1-python3.13-pystemd-0.15.3/lib/python3.13/site-packages/pystemd/base.py[0m:89: in bus_context
    [0mbus.open()[90m[39;49;00m
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

>   [0m[04m[91m?[39;49;00m[04m[91m?[39;49;00m[04m[91m?[39;49;00m[90m[39;49;00m
[1m[31mE   pystemd.dbusexc.DBusFileNotFoundError: [err -2]: Could not open a bus to DBus[0m

[1m[31mpystemd/dbuslib.pyx[0m:305: DBusFileNotFoundError
[36m[1m=========================== short test summary info ============================[0m
[31mFAILED[0m test_pickle.py::[1mtest_loaded_unit[0m - pystemd.dbusexc.DBusFileNotFoundError: [err -2]: Could not open a bus to DBus
[31m========================= [31m[1m1 failed[0m, [32m40 passed[0m[31m in 0.17s[0m[31m =========================[0m
```

### Additional context

Note that my system metadata won't be too relevant as I have not upgraded my flake input and I've only seen the error in my CI auto updater.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.9-zen1, NixOS, 26.05 (Yarara), 26.05.20260217.0182a36`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/racci/.config/nix/nix.conf:/nix/store/5db3j3q0lrpa6hxhrr15m7bbxbzhwqkj-stylix-kde-config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/racci/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/racci/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/racci/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/lspqxb7i839ipy09kj3w9ayma81kpkk9-lix-2.93.3/share`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/dx2qikyb4dyb6hbdfywbmsyla0z5a1h3-source`

### Notify maintainers

@flokli 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/496811
