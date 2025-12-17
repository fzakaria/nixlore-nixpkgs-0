From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {gsoap,voms}: enable on darwin
Date: Wed, 17 Dec 2025 02:46:08 +0000
Message-ID: <471093.c3663391816@nixpkgs.nixlore.dev>
In-Reply-To: <471093@nixpkgs.nixlore.dev>
References: <471093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471093#issuecomment-3663391816
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 471093`
Commit: [`a634d9ca111b9930a23677949ec4c27410148ab8`](https://github.com/NixOS/nixpkgs/commit/a634d9ca111b9930a23677949ec4c27410148ab8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a634d9ca111b9930a23677949ec4c27410148ab8..pull/471093/head))
Merge: [`cb45c0d3a2334c6674f16d6643d555029e4821b1`](https://github.com/NixOS/nixpkgs/commit/cb45c0d3a2334c6674f16d6643d555029e4821b1)

Logs: https://github.com/ShamrockLee/nixpkgs-review-gha/actions/runs/20283495286

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 14 packages failed to build:

- davix-copy
- gfal2
- gfal2-util (python313Packages.gfal2-util)
- gfal2-util.dist (python313Packages.gfal2-util.dist)
- python312Packages.gfal2-python
- python312Packages.gfal2-python.dist
- python312Packages.gfal2-util
- python312Packages.gfal2-util.dist
- python312Packages.root
- rucio (python312Packages.rucio)
- rucio.dist (python312Packages.rucio.dist)
- python313Packages.gfal2-python
- python313Packages.gfal2-python.dist
- python313Packages.root

  :white_check_mark: 34 packages built:

- apfelgrid
- applgrid
- gsoap
- hepmc3
- ns-3
- python312Packages.fsspec-xrootd
- python312Packages.fsspec-xrootd.dist
- python312Packages.hepmc3
- python312Packages.rivet
- python312Packages.snakemake-storage-plugin-xrootd
- python312Packages.snakemake-storage-plugin-xrootd.dist
- python312Packages.xrootd
- python312Packages.xrootd.dist
- python313Packages.fsspec-xrootd
- python313Packages.fsspec-xrootd.dist
- python313Packages.hepmc3
- rivet (python313Packages.rivet)
- python313Packages.snakemake-storage-plugin-xrootd
- python313Packages.snakemake-storage-plugin-xrootd.dist
- python313Packages.xrootd
- python313Packages.xrootd.dist
- root
- voms
- voms.bin
- voms.dev
- voms.etc
- voms.man
- xfitter
- xrootd
- xrootd.bin
- xrootd.dev
- xrootd.etc
- xrootd.man
- yoda-with-root

---

Error logs: `x86_64-darwin`

davix-copy
<pre>      soap_init_send(soap*) in libgsoapssl++.a(libgsoapssl___a-stdsoap2_ssl_cpp.o)
  &quot;_deflateSetDictionary&quot;, referenced from:
      soap_init_send(soap*) in libgsoapssl++.a(libgsoapssl___a-stdsoap2_ssl_cpp.o)
  &quot;_inflate&quot;, referenced from:
      _soap_recv_raw in libgsoapssl++.a(libgsoapssl___a-stdsoap2_ssl_cpp.o)
  &quot;_inflateEnd&quot;, referenced from:
      _soap_closesock in libgsoapssl++.a(libgsoapssl___a-stdsoap2_ssl_cpp.o)
      _soap_end_recv in libgsoapssl++.a(libgsoapssl___a-stdsoap2_ssl_cpp.o)
  &quot;_inflateInit2_&quot;, referenced from:
      _soap_begin_recv in libgsoapssl++.a(libgsoapssl___a-stdsoap2_ssl_cpp.o)
  &quot;_inflateInit_&quot;, referenced from:
      _soap_begin_recv in libgsoapssl++.a(libgsoapssl___a-stdsoap2_ssl_cpp.o)
  &quot;_inflateSetDictionary&quot;, referenced from:
      _soap_recv_raw in libgsoapssl++.a(libgsoapssl___a-stdsoap2_ssl_cpp.o)
      _soap_begin_recv in libgsoapssl++.a(libgsoapssl___a-stdsoap2_ssl_cpp.o)
ld: symbol(s) not found for architecture x86_64
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [src/modules/copy/CMakeFiles/davix_copy.dir/build.make:297: src/modules/copy/libdavix_copy.0.8.10.dylib] Error 1
make[1]: *** [CMakeFiles/Makefile2:362: src/modules/copy/CMakeFiles/davix_copy.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

python312Packages.root
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
  File &quot;/nix/store/978h7w9sbz3f6qi6ra4pp6prqflgqyqq-python3-3.12.12/lib/python3.12/importlib/__init__.py&quot;, line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 999, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/qfs03vlbj4hvd44b8hxl13kfqyi0ljzs-python3.12-root-6.38.00/lib/python3.12/site-packages/ROOT/__init__.py&quot;, line 20, in &lt;module&gt;
    import cppyy
  File &quot;/nix/store/qfs03vlbj4hvd44b8hxl13kfqyi0ljzs-python3.12-root-6.38.00/lib/python3.12/site-packages/cppyy/__init__.py&quot;, line 74, in &lt;module&gt;
    from ._cpython_cppyy import *
  File &quot;/nix/store/qfs03vlbj4hvd44b8hxl13kfqyi0ljzs-python3.12-root-6.38.00/lib/python3.12/site-packages/cppyy/_cpython_cppyy.py&quot;, line 35, in &lt;module&gt;
    import cppyy.libcppyy as _backend
ImportError: dlopen(/nix/store/qfs03vlbj4hvd44b8hxl13kfqyi0ljzs-python3.12-root-6.38.00/lib/python3.12/site-packages/cppyy/libcppyy.so, 0x0002): Library not loaded: @rpath/libCPyCppyy.so
  Referenced from: &lt;62726F86-0787-3825-82F1-E2103491E971&gt; /nix/store/zas2zdyi9830gan1in4b1xpsilik8j1y-root-6.38.00/lib/cppyy/libcppyy.so
  Reason: tried: &#x27;/nix/build/nix-8282-13117686/root-6.38.00/build/lib/libCPyCppyy.so&#x27; (no such file), &#x27;/nix/build/nix-8282-13117686/root-6.38.00/build/lib/libCPyCppyy.so&#x27; (no such file)</pre>

python313Packages.root
<pre>    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/84s01mzl74vh69aphpl3rf07pp49pkz0-python3-3.13.9/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1027, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/yc8j2jx1zdq91k4il5fl5ln3fkgriwyz-python3.13-root-6.38.00/lib/python3.13/site-packages/ROOT/__init__.py&quot;, line 20, in &lt;module&gt;
    import cppyy
  File &quot;/nix/store/yc8j2jx1zdq91k4il5fl5ln3fkgriwyz-python3.13-root-6.38.00/lib/python3.13/site-packages/cppyy/__init__.py&quot;, line 74, in &lt;module&gt;
    from ._cpython_cppyy import *
  File &quot;/nix/store/yc8j2jx1zdq91k4il5fl5ln3fkgriwyz-python3.13-root-6.38.00/lib/python3.13/site-packages/cppyy/_cpython_cppyy.py&quot;, line 35, in &lt;module&gt;
    import cppyy.libcppyy as _backend
ImportError: dlopen(/nix/store/yc8j2jx1zdq91k4il5fl5ln3fkgriwyz-python3.13-root-6.38.00/lib/python3.13/site-packages/cppyy/libcppyy.so, 0x0002): Library not loaded: @rpath/libCPyCppyy.so
  Referenced from: &lt;3A0BB789-CD11-3B5B-8784-FCD6BDEA15EF&gt; /nix/store/mxzi5nx9k1fq6kzw9ma636rrq7q21kvj-root-6.38.00/lib/cppyy/libcppyy.so
  Reason: tried: &#x27;/nix/build/nix-8282-13117687/root-6.38.00/build/lib/libCPyCppyy.so&#x27; (no such file), &#x27;/nix/build/nix-8282-13117687/root-6.38.00/build/lib/libCPyCppyy.so&#x27; (no such file)</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 14 packages failed to build:

- davix-copy
- gfal2
- gfal2-util (python313Packages.gfal2-util)
- gfal2-util.dist (python313Packages.gfal2-util.dist)
- python312Packages.gfal2-python
- python312Packages.gfal2-python.dist
- python312Packages.gfal2-util
- python312Packages.gfal2-util.dist
- python312Packages.root
- rucio (python312Packages.rucio)
- rucio.dist (python312Packages.rucio.dist)
- python313Packages.gfal2-python
- python313Packages.gfal2-python.dist
- python313Packages.root

  :white_check_mark: 33 packages built:

- apfelgrid
- applgrid
- gsoap
- hepmc3
- python312Packages.fsspec-xrootd
- python312Packages.fsspec-xrootd.dist
- python312Packages.hepmc3
- python312Packages.rivet
- python312Packages.snakemake-storage-plugin-xrootd
- python312Packages.snakemake-storage-plugin-xrootd.dist
- python312Packages.xrootd
- python312Packages.xrootd.dist
- python313Packages.fsspec-xrootd
- python313Packages.fsspec-xrootd.dist
- python313Packages.hepmc3
- rivet (python313Packages.rivet)
- python313Packages.snakemake-storage-plugin-xrootd
- python313Packages.snakemake-storage-plugin-xrootd.dist
- python313Packages.xrootd
- python313Packages.xrootd.dist
- root
- voms
- voms.bin
- voms.dev
- voms.etc
- voms.man
- xfitter
- xrootd
- xrootd.bin
- xrootd.dev
- xrootd.etc
- xrootd.man
- yoda-with-root

---

Error logs: `aarch64-darwin`

davix-copy
<pre>      soap_init_send(soap*) in libgsoapssl++.a(libgsoapssl___a-stdsoap2_ssl_cpp.o)
  &quot;_deflateSetDictionary&quot;, referenced from:
      soap_init_send(soap*) in libgsoapssl++.a(libgsoapssl___a-stdsoap2_ssl_cpp.o)
  &quot;_inflate&quot;, referenced from:
      _soap_recv_raw in libgsoapssl++.a(libgsoapssl___a-stdsoap2_ssl_cpp.o)
  &quot;_inflateEnd&quot;, referenced from:
      _soap_closesock in libgsoapssl++.a(libgsoapssl___a-stdsoap2_ssl_cpp.o)
      _soap_end_recv in libgsoapssl++.a(libgsoapssl___a-stdsoap2_ssl_cpp.o)
  &quot;_inflateInit2_&quot;, referenced from:
      _soap_begin_recv in libgsoapssl++.a(libgsoapssl___a-stdsoap2_ssl_cpp.o)
  &quot;_inflateInit_&quot;, referenced from:
      _soap_begin_recv in libgsoapssl++.a(libgsoapssl___a-stdsoap2_ssl_cpp.o)
  &quot;_inflateSetDictionary&quot;, referenced from:
      _soap_recv_raw in libgsoapssl++.a(libgsoapssl___a-stdsoap2_ssl_cpp.o)
      _soap_begin_recv in libgsoapssl++.a(libgsoapssl___a-stdsoap2_ssl_cpp.o)
ld: symbol(s) not found for architecture arm64
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [src/modules/copy/CMakeFiles/davix_copy.dir/build.make:297: src/modules/copy/libdavix_copy.0.8.10.dylib] Error 1
make[1]: *** [CMakeFiles/Makefile2:362: src/modules/copy/CMakeFiles/davix_copy.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

python312Packages.root
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
  File &quot;/nix/store/nrk1773m026hlgkk7vlpvc2s6zlwf1rh-python3-3.12.12/lib/python3.12/importlib/__init__.py&quot;, line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 999, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/l9hf7q87widz3m6czzddjz3lcrfdaadg-python3.12-root-6.38.00/lib/python3.12/site-packages/ROOT/__init__.py&quot;, line 20, in &lt;module&gt;
    import cppyy
  File &quot;/nix/store/l9hf7q87widz3m6czzddjz3lcrfdaadg-python3.12-root-6.38.00/lib/python3.12/site-packages/cppyy/__init__.py&quot;, line 74, in &lt;module&gt;
    from ._cpython_cppyy import *
  File &quot;/nix/store/l9hf7q87widz3m6czzddjz3lcrfdaadg-python3.12-root-6.38.00/lib/python3.12/site-packages/cppyy/_cpython_cppyy.py&quot;, line 35, in &lt;module&gt;
    import cppyy.libcppyy as _backend
ImportError: dlopen(/nix/store/l9hf7q87widz3m6czzddjz3lcrfdaadg-python3.12-root-6.38.00/lib/python3.12/site-packages/cppyy/libcppyy.so, 0x0002): Library not loaded: @rpath/libCPyCppyy.so
  Referenced from: &lt;0D8D337B-CE67-3009-A204-78841B55D549&gt; /nix/store/c4709f818cga3kn342b3n391aq3fqvg5-root-6.38.00/lib/cppyy/libcppyy.so
  Reason: tried: &#x27;/nix/build/nix-8003-2411993516/root-6.38.00/build/lib/libCPyCppyy.so&#x27; (no such file), &#x27;/nix/build/nix-8003-2411993516/root-6.38.00/build/lib/libCPyCppyy.so&#x27; (no such file)</pre>

python313Packages.root
<pre>    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/xcjk9ill54kjk8mzgq6yydnx9015lidg-python3-3.13.9/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1027, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/c1w4hzqz19yf1k6ggnk4xn7mkki531sc-python3.13-root-6.38.00/lib/python3.13/site-packages/ROOT/__init__.py&quot;, line 20, in &lt;module&gt;
    import cppyy
  File &quot;/nix/store/c1w4hzqz19yf1k6ggnk4xn7mkki531sc-python3.13-root-6.38.00/lib/python3.13/site-packages/cppyy/__init__.py&quot;, line 74, in &lt;module&gt;
    from ._cpython_cppyy import *
  File &quot;/nix/store/c1w4hzqz19yf1k6ggnk4xn7mkki531sc-python3.13-root-6.38.00/lib/python3.13/site-packages/cppyy/_cpython_cppyy.py&quot;, line 35, in &lt;module&gt;
    import cppyy.libcppyy as _backend
ImportError: dlopen(/nix/store/c1w4hzqz19yf1k6ggnk4xn7mkki531sc-python3.13-root-6.38.00/lib/python3.13/site-packages/cppyy/libcppyy.so, 0x0002): Library not loaded: @rpath/libCPyCppyy.so
  Referenced from: &lt;BD3ABC52-6809-3482-B409-4B1CD41144F7&gt; /nix/store/h21zk3g0p6c94armd653jzqsaq0vbb62-root-6.38.00/lib/cppyy/libcppyy.so
  Reason: tried: &#x27;/nix/build/nix-8003-2411993520/root-6.38.00/build/lib/libCPyCppyy.so&#x27; (no such file), &#x27;/nix/build/nix-8003-2411993520/root-6.38.00/build/lib/libCPyCppyy.so&#x27; (no such file)</pre>
