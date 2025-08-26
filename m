From: "korken89" <korken89@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python313Packages.mpi4py
Date: Tue, 26 Aug 2025 17:44:39 +0000
Message-ID: <437206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437206
X-GitHub-Login: korken89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

When building the package it gets stuck in testing at 85%, no error is reported - it just stops. For me it happens during a system update, so I'm not sure how to reproduce it without a system rebuild.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/305916618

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
unpacking source archive /nix/store/mv592hish5l9z2ckd07ix6ryzsy9xn28-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tox.ini"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
running egg_info
creating src/mpi4py.egg-info
writing src/mpi4py.egg-info/PKG-INFO
writing dependency_links to src/mpi4py.egg-info/dependency_links.txt
writing top-level names to src/mpi4py.egg-info/top_level.txt
writing manifest file 'src/mpi4py.egg-info/SOURCES.txt'
reading manifest file 'src/mpi4py.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
adding license file 'LICENSE.rst'
writing manifest file 'src/mpi4py.egg-info/SOURCES.txt'
* Building wheel...
running bdist_wheel
running build
running build_src
using Cython 3.1.2
cythonizing 'src/mpi4py/MPI.pyx' -> 'src/mpi4py/MPI.c'
running build_py
creating build/lib.linux-x86_64-cpython-313/mpi4py
copying src/mpi4py/typing.py -> build/lib.linux-x86_64-cpython-313/mpi4py
copying src/mpi4py/run.py -> build/lib.linux-x86_64-cpython-313/mpi4py
copying src/mpi4py/bench.py -> build/lib.linux-x86_64-cpython-313/mpi4py
copying src/mpi4py/__main__.py -> build/lib.linux-x86_64-cpython-313/mpi4py
copying src/mpi4py/__init__.py -> build/lib.linux-x86_64-cpython-313/mpi4py
creating build/lib.linux-x86_64-cpython-313/mpi4py/futures
copying src/mpi4py/futures/util.py -> build/lib.linux-x86_64-cpython-313/mpi4py/futures
copying src/mpi4py/futures/server.py -> build/lib.linux-x86_64-cpython-313/mpi4py/futures
copying src/mpi4py/futures/pool.py -> build/lib.linux-x86_64-cpython-313/mpi4py/futures
copying src/mpi4py/futures/aplus.py -> build/lib.linux-x86_64-cpython-313/mpi4py/futures
copying src/mpi4py/futures/_core.py -> build/lib.linux-x86_64-cpython-313/mpi4py/futures
copying src/mpi4py/futures/_base.py -> build/lib.linux-x86_64-cpython-313/mpi4py/futures
copying src/mpi4py/futures/__main__.py -> build/lib.linux-x86_64-cpython-313/mpi4py/futures
copying src/mpi4py/futures/__init__.py -> build/lib.linux-x86_64-cpython-313/mpi4py/futures
creating build/lib.linux-x86_64-cpython-313/mpi4py/util
copying src/mpi4py/util/sync.py -> build/lib.linux-x86_64-cpython-313/mpi4py/util
copying src/mpi4py/util/pool.py -> build/lib.linux-x86_64-cpython-313/mpi4py/util
copying src/mpi4py/util/pkl5.py -> build/lib.linux-x86_64-cpython-313/mpi4py/util
copying src/mpi4py/util/dtlib.py -> build/lib.linux-x86_64-cpython-313/mpi4py/util
copying src/mpi4py/util/__init__.py -> build/lib.linux-x86_64-cpython-313/mpi4py/util
copying src/mpi4py/typing.pyi -> build/lib.linux-x86_64-cpython-313/mpi4py
copying src/mpi4py/run.pyi -> build/lib.linux-x86_64-cpython-313/mpi4py
copying src/mpi4py/bench.pyi -> build/lib.linux-x86_64-cpython-313/mpi4py
copying src/mpi4py/__main__.pyi -> build/lib.linux-x86_64-cpython-313/mpi4py
copying src/mpi4py/__init__.pyi -> build/lib.linux-x86_64-cpython-313/mpi4py
copying src/mpi4py/MPI.pyi -> build/lib.linux-x86_64-cpython-313/mpi4py
copying src/mpi4py/py.typed -> build/lib.linux-x86_64-cpython-313/mpi4py
copying src/mpi4py/libmpi.pxd -> build/lib.linux-x86_64-cpython-313/mpi4py
copying src/mpi4py/__init__.pxd -> build/lib.linux-x86_64-cpython-313/mpi4py
copying src/mpi4py/MPI.pxd -> build/lib.linux-x86_64-cpython-313/mpi4py
copying src/mpi4py/MPI_api.h -> build/lib.linux-x86_64-cpython-313/mpi4py
copying src/mpi4py/MPI.h -> build/lib.linux-x86_64-cpython-313/mpi4py
creating build/lib.linux-x86_64-cpython-313/mpi4py/include/mpi4py
copying src/mpi4py/include/mpi4py/pycapi.h -> build/lib.linux-x86_64-cpython-313/mpi4py/include/mpi4py
copying src/mpi4py/include/mpi4py/mpi4py.h -> build/lib.linux-x86_64-cpython-313/mpi4py/include/mpi4py
copying src/mpi4py/include/mpi4py/mpi4py.i -> build/lib.linux-x86_64-cpython-313/mpi4py/include/mpi4py
copying src/mpi4py/include/mpi4py/mpi.pxi -> build/lib.linux-x86_64-cpython-313/mpi4py/include/mpi4py
copying src/mpi4py/util/sync.pyi -> build/lib.linux-x86_64-cpython-313/mpi4py/util
copying src/mpi4py/util/pool.pyi -> build/lib.linux-x86_64-cpython-313/mpi4py/util
copying src/mpi4py/util/pkl5.pyi -> build/lib.linux-x86_64-cpython-313/mpi4py/util
copying src/mpi4py/util/dtlib.pyi -> build/lib.linux-x86_64-cpython-313/mpi4py/util
copying src/mpi4py/util/__init__.pyi -> build/lib.linux-x86_64-cpython-313/mpi4py/util
copying src/mpi4py/futures/util.pyi -> build/lib.linux-x86_64-cpython-313/mpi4py/futures
copying src/mpi4py/futures/server.pyi -> build/lib.linux-x86_64-cpython-313/mpi4py/futures
copying src/mpi4py/futures/pool.pyi -> build/lib.linux-x86_64-cpython-313/mpi4py/futures
copying src/mpi4py/futures/aplus.pyi -> build/lib.linux-x86_64-cpython-313/mpi4py/futures
copying src/mpi4py/futures/_core.pyi -> build/lib.linux-x86_64-cpython-313/mpi4py/futures
copying src/mpi4py/futures/_base.pyi -> build/lib.linux-x86_64-cpython-313/mpi4py/futures
copying src/mpi4py/futures/__main__.pyi -> build/lib.linux-x86_64-cpython-313/mpi4py/futures
copying src/mpi4py/futures/__init__.pyi -> build/lib.linux-x86_64-cpython-313/mpi4py/futures
running build_ext
MPI configuration: [mpi] from 'mpi.cfg'
MPI C compiler:    /nix/store/8mysrjd0hq4zdw0wdxpwarff4764f5v6-openmpi-5.0.6-dev/bin/mpicc
MPI C++ compiler:  /nix/store/8mysrjd0hq4zdw0wdxpwarff4764f5v6-openmpi-5.0.6-dev/bin/mpicxx
checking for MPI compile and link ...
/nix/store/8mysrjd0hq4zdw0wdxpwarff4764f5v6-openmpi-5.0.6-dev/bin/mpicc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -I/nix/store/xgas01ahg3r9g31cindlvi7d136gjvag-libxcrypt-4.4.38/include -fPIC -I/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/include/python3.13 -c _configtest.c -o _configtest.o
success!
removing: _configtest.c _configtest.o
/nix/store/8mysrjd0hq4zdw0wdxpwarff4764f5v6-openmpi-5.0.6-dev/bin/mpicc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -I/nix/store/xgas01ahg3r9g31cindlvi7d136gjvag-libxcrypt-4.4.38/include -fPIC -I/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/include/python3.13 -c _configtest.c -o _configtest.o
/nix/store/8mysrjd0hq4zdw0wdxpwarff4764f5v6-openmpi-5.0.6-dev/bin/mpicc _configtest.o -L/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib -o _configtest
success!
removing: _configtest.c _configtest.o _configtest
checking for MPI ABI support ...
/nix/store/8mysrjd0hq4zdw0wdxpwarff4764f5v6-openmpi-5.0.6-dev/bin/mpicc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -I/nix/store/xgas01ahg3r9g31cindlvi7d136gjvag-libxcrypt-4.4.38/include -fPIC -I/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/include/python3.13 -c _configtest.c -o _configtest.o
failure.
removing: _configtest.c _configtest.o
/nix/store/8mysrjd0hq4zdw0wdxpwarff4764f5v6-openmpi-5.0.6-dev/bin/mpicc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -I/nix/store/xgas01ahg3r9g31cindlvi7d136gjvag-libxcrypt-4.4.38/include -fPIC -I/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/include/python3.13 -c _configtest.c -o _configtest.o
success!
removing: _configtest.c _configtest.o
checking for missing MPI functions/symbols ...
checking for function 'MPI_Type_create_f90_integer' ...
/nix/store/8mysrjd0hq4zdw0wdxpwarff4764f5v6-openmpi-5.0.6-dev/bin/mpicc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -I/nix/store/xgas01ahg3r9g31cindlvi7d136gjvag-libxcrypt-4.4.38/include -fPIC -I/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/include/python3.13 -c _configtest.c -o _configtest.o
/nix/store/8mysrjd0hq4zdw0wdxpwarff4764f5v6-openmpi-5.0.6-dev/bin/mpicc _configtest.o -L/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib -o _configtest
success!
removing: _configtest.c _configtest.o _configtest
checking for function 'MPI_Type_create_f90_real' ...
/nix/store/8mysrjd0hq4zdw0wdxpwarff4764f5v6-openmpi-5.0.6-dev/bin/mpicc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -I/nix/store/xgas01ahg3r9g31cindlvi7d136gjvag-libxcrypt-4.4.38/include -fPIC -I/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/include/python3.13 -c _configtest.c -o _configtest.o
/nix/store/8mysrjd0hq4zdw0wdxpwarff4764f5v6-openmpi-5.0.6-dev/bin/mpicc _configtest.o -L/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib -o _configtest
success!
removing: _configtest.c _configtest.o _configtest
checking for function 'MPI_Type_create_f90_complex' ...
/nix/store/8mysrjd0hq4zdw0wdxpwarff4764f5v6-openmpi-5.0.6-dev/bin/mpicc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -I/nix/store/xgas01ahg3r9g31cindlvi7d136gjvag-libxcrypt-4.4.38/include -fPIC -I/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/include/python3.13 -c _configtest.c -o _configtest.o
/nix/store/8mysrjd0hq4zdw0wdxpwarff4764f5v6-openmpi-5.0.6-dev/bin/mpicc _configtest.o -L/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib -o _configtest
success!
removing: _configtest.c _configtest.o _configtest
checking for function 'MPI_Status_c2f' ...
/nix/store/8mysrjd0hq4zdw0wdxpwarff4764f5v6-openmpi-5.0.6-dev/bin/mpicc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -I/nix/store/xgas01ahg3r9g31cindlvi7d136gjvag-libxcrypt-4.4.38/include -fPIC -I/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/include/python3.13 -c _configtest.c -o _configtest.o
/nix/store/8mysrjd0hq4zdw0wdxpwarff4764f5v6-openmpi-5.0.6-dev/bin/mpicc _configtest.o -L/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib -o _configtest
success!
removing: _configtest.c _configtest.o _configtest
checking for function 'MPI_Status_f2c' ...
/nix/store/8mysrjd0hq4zdw0wdxpwarff4764f5v6-openmpi-5.0.6-dev/bin/mpicc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -I/nix/store/xgas01ahg3r9g31cindlvi7d136gjvag-libxcrypt-4.4.38/include -fPIC -I/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/include/python3.13 -c _configtest.c -o _configtest.o
/nix/store/8mysrjd0hq4zdw0wdxpwarff4764f5v6-openmpi-5.0.6-dev/bin/mpicc _configtest.o -L/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib -o _configtest
success!
removing: _configtest.c _configtest.o _configtest
checking for dlopen() availability ...
checking for header 'dlfcn.h' ...
/nix/store/8mysrjd0hq4zdw0wdxpwarff4764f5v6-openmpi-5.0.6-dev/bin/mpicc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -I/nix/store/xgas01ahg3r9g31cindlvi7d136gjvag-libxcrypt-4.4.38/include -fPIC -I/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/include/python3.13 -c _configtest.c -o _configtest.o
success!
removing: _configtest.c _configtest.o
success!
checking for library 'dl' ...
/nix/store/8mysrjd0hq4zdw0wdxpwarff4764f5v6-openmpi-5.0.6-dev/bin/mpicc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -I/nix/store/xgas01ahg3r9g31cindlvi7d136gjvag-libxcrypt-4.4.38/include -fPIC -I/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/include/python3.13 -c _configtest.c -o _configtest.o
/nix/store/8mysrjd0hq4zdw0wdxpwarff4764f5v6-openmpi-5.0.6-dev/bin/mpicc _configtest.o -L/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib -ldl -o _configtest
success!
removing: _configtest.c _configtest.o _configtest
checking for function 'dlopen' ...
/nix/store/8mysrjd0hq4zdw0wdxpwarff4764f5v6-openmpi-5.0.6-dev/bin/mpicc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -I/nix/store/xgas01ahg3r9g31cindlvi7d136gjvag-libxcrypt-4.4.38/include -fPIC -I/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/include/python3.13 -c _configtest.c -o _configtest.o
/nix/store/8mysrjd0hq4zdw0wdxpwarff4764f5v6-openmpi-5.0.6-dev/bin/mpicc _configtest.o -L/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib -ldl -o _configtest
success!
removing: _configtest.c _configtest.o _configtest
building 'mpi4py.MPI' extension
creating build/temp.linux-x86_64-cpython-313/src/mpi4py
/nix/store/8mysrjd0hq4zdw0wdxpwarff4764f5v6-openmpi-5.0.6-dev/bin/mpicc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -I/nix/store/xgas01ahg3r9g31cindlvi7d136gjvag-libxcrypt-4.4.38/include -fPIC -DHAVE_DLFCN_H=1 -DHAVE_DLOPEN=1 -Isrc -I/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/include/python3.13 -c src/mpi4py/MPI.c -o build/temp.linux-x86_64-cpython-313/src/mpi4py/MPI.o
src/mpi4py/MPI.c: In function ‘__pyx_pymod_exec_MPI’:
src/mpi4py/MPI.c:261992:30: note: variable tracking size limit exceeded with ‘-fvar-tracking-assignments’, retrying without
261992 | static CYTHON_SMALL_CODE int __pyx_pymod_exec_MPI(PyObject *__pyx_pyinit_module)
       |                              ^~~~~~~~~~~~~~~~~~~~
/nix/store/8mysrjd0hq4zdw0wdxpwarff4764f5v6-openmpi-5.0.6-dev/bin/mpicc -shared -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.5.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.41.1-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/xgas01ahg3r9g31cindlvi7d136gjvag-libxcrypt-4.4.38/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.5.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.50.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.1/lib -L/nix/store/mknxn79qjdcn3mw3vbpimqqhiqyyksgm-tzdata-2025b/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.25-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.5.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.41.1-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/xgas01ahg3r9g31cindlvi7d136gjvag-libxcrypt-4.4.38/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.5.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.50.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.1/lib -L/nix/store/mknxn79qjdcn3mw3vbpimqqhiqyyksgm-tzdata-2025b/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.25-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p1/lib build/temp.linux-x86_64-cpython-313/src/mpi4py/MPI.o -L/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib -o build/lib.linux-x86_64-cpython-313/mpi4py/MPI.cpython-313-x86_64-linux-gnu.so
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/mpi4py
copying build/lib.linux-x86_64-cpython-313/mpi4py/MPI.cpython-313-x86_64-linux-gnu.so -> build/bdist.linux-x86_64/wheel/./mpi4py
creating build/bdist.linux-x86_64/wheel/mpi4py/include
creating build/bdist.linux-x86_64/wheel/mpi4py/include/mpi4py
copying build/lib.linux-x86_64-cpython-313/mpi4py/include/mpi4py/mpi.pxi -> build/bdist.linux-x86_64/wheel/./mpi4py/include/mpi4py
copying build/lib.linux-x86_64-cpython-313/mpi4py/include/mpi4py/mpi4py.i -> build/bdist.linux-x86_64/wheel/./mpi4py/include/mpi4py
copying build/lib.linux-x86_64-cpython-313/mpi4py/include/mpi4py/mpi4py.h -> build/bdist.linux-x86_64/wheel/./mpi4py/include/mpi4py
copying build/lib.linux-x86_64-cpython-313/mpi4py/include/mpi4py/pycapi.h -> build/bdist.linux-x86_64/wheel/./mpi4py/include/mpi4py
copying build/lib.linux-x86_64-cpython-313/mpi4py/MPI.h -> build/bdist.linux-x86_64/wheel/./mpi4py
copying build/lib.linux-x86_64-cpython-313/mpi4py/MPI_api.h -> build/bdist.linux-x86_64/wheel/./mpi4py
copying build/lib.linux-x86_64-cpython-313/mpi4py/MPI.pxd -> build/bdist.linux-x86_64/wheel/./mpi4py
copying build/lib.linux-x86_64-cpython-313/mpi4py/__init__.pxd -> build/bdist.linux-x86_64/wheel/./mpi4py
copying build/lib.linux-x86_64-cpython-313/mpi4py/libmpi.pxd -> build/bdist.linux-x86_64/wheel/./mpi4py
copying build/lib.linux-x86_64-cpython-313/mpi4py/py.typed -> build/bdist.linux-x86_64/wheel/./mpi4py
copying build/lib.linux-x86_64-cpython-313/mpi4py/MPI.pyi -> build/bdist.linux-x86_64/wheel/./mpi4py
copying build/lib.linux-x86_64-cpython-313/mpi4py/__init__.pyi -> build/bdist.linux-x86_64/wheel/./mpi4py
copying build/lib.linux-x86_64-cpython-313/mpi4py/__main__.pyi -> build/bdist.linux-x86_64/wheel/./mpi4py
copying build/lib.linux-x86_64-cpython-313/mpi4py/bench.pyi -> build/bdist.linux-x86_64/wheel/./mpi4py
copying build/lib.linux-x86_64-cpython-313/mpi4py/run.pyi -> build/bdist.linux-x86_64/wheel/./mpi4py
copying build/lib.linux-x86_64-cpython-313/mpi4py/typing.pyi -> build/bdist.linux-x86_64/wheel/./mpi4py
creating build/bdist.linux-x86_64/wheel/mpi4py/util
copying build/lib.linux-x86_64-cpython-313/mpi4py/util/__init__.pyi -> build/bdist.linux-x86_64/wheel/./mpi4py/util
copying build/lib.linux-x86_64-cpython-313/mpi4py/util/dtlib.pyi -> build/bdist.linux-x86_64/wheel/./mpi4py/util
copying build/lib.linux-x86_64-cpython-313/mpi4py/util/pkl5.pyi -> build/bdist.linux-x86_64/wheel/./mpi4py/util
copying build/lib.linux-x86_64-cpython-313/mpi4py/util/pool.pyi -> build/bdist.linux-x86_64/wheel/./mpi4py/util
copying build/lib.linux-x86_64-cpython-313/mpi4py/util/sync.pyi -> build/bdist.linux-x86_64/wheel/./mpi4py/util
copying build/lib.linux-x86_64-cpython-313/mpi4py/util/__init__.py -> build/bdist.linux-x86_64/wheel/./mpi4py/util
copying build/lib.linux-x86_64-cpython-313/mpi4py/util/dtlib.py -> build/bdist.linux-x86_64/wheel/./mpi4py/util
copying build/lib.linux-x86_64-cpython-313/mpi4py/util/pkl5.py -> build/bdist.linux-x86_64/wheel/./mpi4py/util
copying build/lib.linux-x86_64-cpython-313/mpi4py/util/pool.py -> build/bdist.linux-x86_64/wheel/./mpi4py/util
copying build/lib.linux-x86_64-cpython-313/mpi4py/util/sync.py -> build/bdist.linux-x86_64/wheel/./mpi4py/util
creating build/bdist.linux-x86_64/wheel/mpi4py/futures
copying build/lib.linux-x86_64-cpython-313/mpi4py/futures/__init__.pyi -> build/bdist.linux-x86_64/wheel/./mpi4py/futures
copying build/lib.linux-x86_64-cpython-313/mpi4py/futures/__main__.pyi -> build/bdist.linux-x86_64/wheel/./mpi4py/futures
copying build/lib.linux-x86_64-cpython-313/mpi4py/futures/_base.pyi -> build/bdist.linux-x86_64/wheel/./mpi4py/futures
copying build/lib.linux-x86_64-cpython-313/mpi4py/futures/_core.pyi -> build/bdist.linux-x86_64/wheel/./mpi4py/futures
copying build/lib.linux-x86_64-cpython-313/mpi4py/futures/aplus.pyi -> build/bdist.linux-x86_64/wheel/./mpi4py/futures
copying build/lib.linux-x86_64-cpython-313/mpi4py/futures/pool.pyi -> build/bdist.linux-x86_64/wheel/./mpi4py/futures
copying build/lib.linux-x86_64-cpython-313/mpi4py/futures/server.pyi -> build/bdist.linux-x86_64/wheel/./mpi4py/futures
copying build/lib.linux-x86_64-cpython-313/mpi4py/futures/util.pyi -> build/bdist.linux-x86_64/wheel/./mpi4py/futures
copying build/lib.linux-x86_64-cpython-313/mpi4py/futures/__init__.py -> build/bdist.linux-x86_64/wheel/./mpi4py/futures
copying build/lib.linux-x86_64-cpython-313/mpi4py/futures/__main__.py -> build/bdist.linux-x86_64/wheel/./mpi4py/futures
copying build/lib.linux-x86_64-cpython-313/mpi4py/futures/_base.py -> build/bdist.linux-x86_64/wheel/./mpi4py/futures
copying build/lib.linux-x86_64-cpython-313/mpi4py/futures/_core.py -> build/bdist.linux-x86_64/wheel/./mpi4py/futures
copying build/lib.linux-x86_64-cpython-313/mpi4py/futures/aplus.py -> build/bdist.linux-x86_64/wheel/./mpi4py/futures
copying build/lib.linux-x86_64-cpython-313/mpi4py/futures/pool.py -> build/bdist.linux-x86_64/wheel/./mpi4py/futures
copying build/lib.linux-x86_64-cpython-313/mpi4py/futures/server.py -> build/bdist.linux-x86_64/wheel/./mpi4py/futures
copying build/lib.linux-x86_64-cpython-313/mpi4py/futures/util.py -> build/bdist.linux-x86_64/wheel/./mpi4py/futures
copying build/lib.linux-x86_64-cpython-313/mpi4py/__init__.py -> build/bdist.linux-x86_64/wheel/./mpi4py
copying build/lib.linux-x86_64-cpython-313/mpi4py/__main__.py -> build/bdist.linux-x86_64/wheel/./mpi4py
copying build/lib.linux-x86_64-cpython-313/mpi4py/bench.py -> build/bdist.linux-x86_64/wheel/./mpi4py
copying build/lib.linux-x86_64-cpython-313/mpi4py/run.py -> build/bdist.linux-x86_64/wheel/./mpi4py
copying build/lib.linux-x86_64-cpython-313/mpi4py/typing.py -> build/bdist.linux-x86_64/wheel/./mpi4py
running install_egg_info
running egg_info
writing src/mpi4py.egg-info/PKG-INFO
writing dependency_links to src/mpi4py.egg-info/dependency_links.txt
writing top-level names to src/mpi4py.egg-info/top_level.txt
reading manifest file 'src/mpi4py.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
adding license file 'LICENSE.rst'
writing manifest file 'src/mpi4py.egg-info/SOURCES.txt'
Copying src/mpi4py.egg-info to build/bdist.linux-x86_64/wheel/./mpi4py-4.1.0-py3.13.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/mpi4py-4.1.0.dist-info/WHEEL
creating '/build/source/dist/.tmp-gs8qtnl7/mpi4py-4.1.0-cp313-cp313-linux_x86_64.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'mpi4py/MPI.cpython-313-x86_64-linux-gnu.so'
adding 'mpi4py/MPI.h'
adding 'mpi4py/MPI.pxd'
adding 'mpi4py/MPI.pyi'
adding 'mpi4py/MPI_api.h'
adding 'mpi4py/__init__.pxd'
adding 'mpi4py/__init__.py'
adding 'mpi4py/__init__.pyi'
adding 'mpi4py/__main__.py'
adding 'mpi4py/__main__.pyi'
adding 'mpi4py/bench.py'
adding 'mpi4py/bench.pyi'
adding 'mpi4py/libmpi.pxd'
adding 'mpi4py/py.typed'
adding 'mpi4py/run.py'
adding 'mpi4py/run.pyi'
adding 'mpi4py/typing.py'
adding 'mpi4py/typing.pyi'
adding 'mpi4py/futures/__init__.py'
adding 'mpi4py/futures/__init__.pyi'
adding 'mpi4py/futures/__main__.py'
adding 'mpi4py/futures/__main__.pyi'
adding 'mpi4py/futures/_base.py'
adding 'mpi4py/futures/_base.pyi'
adding 'mpi4py/futures/_core.py'
adding 'mpi4py/futures/_core.pyi'
adding 'mpi4py/futures/aplus.py'
adding 'mpi4py/futures/aplus.pyi'
adding 'mpi4py/futures/pool.py'
adding 'mpi4py/futures/pool.pyi'
adding 'mpi4py/futures/server.py'
adding 'mpi4py/futures/server.pyi'
adding 'mpi4py/futures/util.py'
adding 'mpi4py/futures/util.pyi'
adding 'mpi4py/include/mpi4py/mpi.pxi'
adding 'mpi4py/include/mpi4py/mpi4py.h'
adding 'mpi4py/include/mpi4py/mpi4py.i'
adding 'mpi4py/include/mpi4py/pycapi.h'
adding 'mpi4py/util/__init__.py'
adding 'mpi4py/util/__init__.pyi'
adding 'mpi4py/util/dtlib.py'
adding 'mpi4py/util/dtlib.pyi'
adding 'mpi4py/util/pkl5.py'
adding 'mpi4py/util/pkl5.pyi'
adding 'mpi4py/util/pool.py'
adding 'mpi4py/util/pool.pyi'
adding 'mpi4py/util/sync.py'
adding 'mpi4py/util/sync.pyi'
adding 'mpi4py-4.1.0.dist-info/licenses/LICENSE.rst'
adding 'mpi4py-4.1.0.dist-info/METADATA'
adding 'mpi4py-4.1.0.dist-info/WHEEL'
adding 'mpi4py-4.1.0.dist-info/top_level.txt'
adding 'mpi4py-4.1.0.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built mpi4py-4.1.0-cp313-cp313-linux_x86_64.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
buildPhase completed in 2 minutes 11 seconds
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for mpi4py-4.1.0-cp313-cp313-linux_x86_64.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed mpi4py-4.1.0-cp313-cp313-linux_x86_64.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/b6fhsm5bkklwrj2iadalxp46bacvn8lj-python3.13-mpi4py-4.1.0
shrinking /nix/store/b6fhsm5bkklwrj2iadalxp46bacvn8lj-python3.13-mpi4py-4.1.0/lib/python3.13/site-packages/mpi4py/MPI.cpython-313-x86_64-linux-gnu.so
checking for references to /build/ in /nix/store/b6fhsm5bkklwrj2iadalxp46bacvn8lj-python3.13-mpi4py-4.1.0...
patching script interpreter paths in /nix/store/b6fhsm5bkklwrj2iadalxp46bacvn8lj-python3.13-mpi4py-4.1.0
stripping (with command strip and flags -S -p) in  /nix/store/b6fhsm5bkklwrj2iadalxp46bacvn8lj-python3.13-mpi4py-4.1.0/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/zlqbhvjg6vnvinf1m5xja8m1hfkkch0q-python3.13-mpi4py-4.1.0-dist
checking for references to /build/ in /nix/store/zlqbhvjg6vnvinf1m5xja8m1hfkkch0q-python3.13-mpi4py-4.1.0-dist...
patching script interpreter paths in /nix/store/zlqbhvjg6vnvinf1m5xja8m1hfkkch0q-python3.13-mpi4py-4.1.0-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
Found MPI implementation: openmpi
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: mpi4py
Running phase: pytestCheckPhase
Executing pytestCheckPhase
Found MPI implementation: openmpi
pytest flags: -m pytest
============================= test session starts ==============================
platform linux -- Python 3.13.6, pytest-8.4.1, pluggy-1.6.0
rootdir: /build/source
configfile: .pytest.ini
testpaths: test, demo/futures
collected 2233 items                                                           

test/test_address.py ....s.                                              [  0%]
test/test_attributes.py ................................................ [  2%]
............                                                             [  2%]
test/test_buffer.py ................                                     [  3%]
test/test_cco_buf.py ................................................... [  5%]
.....................                                                    [  6%]
test/test_cco_buf_inter.py ssssssssssssssss                              [  7%]
test/test_cco_nb_buf.py ................................................ [  9%]
......................                                                   [ 10%]
test/test_cco_nb_vec.py ................................................ [ 12%]
..............                                                           [ 13%]
test/test_cco_ngh_buf.py ................                                [ 14%]
test/test_cco_ngh_obj.py ........                                        [ 14%]
test/test_cco_obj.py ........................................            [ 16%]
test/test_cco_obj_inter.py ssssssssssssssssssssssss                      [ 17%]
test/test_cco_pr_buf.py ................................................ [ 19%]
......................                                                   [ 20%]
test/test_cco_pr_ngh_buf.py ............                                 [ 21%]
test/test_cco_pr_vec.py ................................................ [ 23%]
..............                                                           [ 23%]
test/test_cco_vec.py ................................................... [ 26%]
...........                                                              [ 26%]
test/test_cco_vec_inter.py ssssssssssss                                  [ 27%]
test/test_cffi.py ss                                                     [ 27%]
test/test_comm.py .........................sss.....................sss.. [ 29%]
...................sss.....................sss.                          [ 31%]
test/test_comm_inter.py sssssssssssssssssssssssssssss                    [ 33%]
test/test_comm_topo.py ................................                  [ 34%]
test/test_ctypes.py ..                                                   [ 34%]
test/test_datatype.py .................................................. [ 36%]
                                                                         [ 36%]
test/test_doc.py .                                                       [ 36%]
test/test_dynproc.py ssss                                                [ 37%]
test/test_environ.py ..............                                      [ 37%]
test/test_errhandler.py ..........................                       [ 38%]
test/test_errorcode.py ......                                            [ 39%]
test/test_exceptions.py ................................................ [ 41%]
.......                                                                  [ 41%]
test/test_file.py ..................................                     [ 43%]
test/test_grequest.py ....s..                                            [ 43%]
test/test_group.py ....................................................  [ 45%]
test/test_handle.py .....................................                [ 47%]
test/test_info.py .................                                      [ 48%]
test/test_io.py ......................................................s  [ 50%]
test/test_mpiabi.py ...                                                  [ 50%]
test/test_mpiapi.py ss                                                   [ 50%]
test/test_mpimem.py ..                                                   [ 51%]
test/test_msgspec.py ......s.......sssssssssssss........................ [ 53%]
...........ssssssssssssssssssss......................................... [ 56%]
.......sssssssss......ssssssssssss......sss........s.ss                  [ 58%]
test/test_msgzero.py ...s...s                                            [ 59%]
test/test_objmodel.py .................                                  [ 60%]
test/test_op.py ...........                                              [ 60%]
test/test_p2p_buf.py ................................................... [ 62%]
.                                                                        [ 62%]
test/test_p2p_buf_matched.py ...........                                 [ 63%]
test/test_p2p_buf_part.py ............                                   [ 63%]
test/test_p2p_obj.py ................................................... [ 66%]
.........................................                                [ 68%]
test/test_p2p_obj_matched.py ..........                                  [ 68%]
test/test_pack.py ......                                                 [ 68%]
test/test_package.py .........                                           [ 69%]
test/test_pickle.py .s...s                                               [ 69%]
test/test_request.py ............                                        [ 69%]
test/test_rma.py ....................................                    [ 71%]
test/test_rma_nb.py ..............                                       [ 72%]
test/test_session.py .........                                           [ 72%]
test/test_spawn.py FFFFFFFFFFFFFFFF.FFFFFF.FFFFFF.FFFFFF.FFFFFF          [ 74%]
test/test_status.py ...........                                          [ 75%]
test/test_subclass.py .......................................            [ 76%]
test/test_threads.py ...                                                 [ 76%]
test/test_toplevel.py .......                                            [ 77%]
test/test_ulfm.py ................ssssssss                               [ 78%]
test/test_util_dtlib.py .........s.........ss...                         [ 79%]
test/test_util_pkl5.py s.s..s.ss................s.....s.s..s.ss......... [ 81%]
.......s.....s.s..s.ss...........s.....s.....s.s..s.ss...........s.....s [ 84%]
.....                                                                    [ 85%]
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.40, NixOS, 25.11 (Xantusia), 25.11.20250731.94def63`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/9x1a429wj6sy54bfr028820n5mgyvdri-source`

### Notify maintainers

@doronbehar 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/437206
