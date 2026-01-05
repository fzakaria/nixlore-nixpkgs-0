From: "rajil" <rajil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: frigate: crash with semantic_search enabled
Date: Mon, 05 Jan 2026 00:21:08 +0000
Message-ID: <476181.c3708573119@nixpkgs.nixlore.dev>
In-Reply-To: <476181@nixpkgs.nixlore.dev>
References: <476181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476181#issuecomment-3708573119
X-GitHub-Login: rajil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dont see any models being downloaded,
```
Jan 05 05:47:43 nas systemd[1]: Started frigate.service.
Jan 05 05:47:44 nas frigate[4115892]: 2026-01-05 05:47:44.979506: I tensorflow/core/platform/cpu_feature_guard.cc:210] This TensorFlow binary is optimized to use available CPU instructions in performance-critical operations.
Jan 05 05:47:44 nas frigate[4115892]: To enable the following instructions: AVX2 FMA, in other operations, rebuild TensorFlow with the appropriate compiler flags.
Jan 05 05:47:53 nas frigate[4115892]: [2026-01-05 05:47:53] frigate.util.config            INFO    : Checking if frigate config needs migration...
Jan 05 05:47:53 nas frigate[4115892]: [2026-01-05 05:47:53] frigate.util.config            INFO    : copying config as backup...
Jan 05 05:47:53 nas frigate[4115892]: [2026-01-05 05:47:53] frigate.util.config            INFO    : Migrating frigate config from 0.13 to 0.14...
Jan 05 05:47:53 nas frigate[4115892]: [2026-01-05 05:47:53] frigate.util.config            INFO    : Migrating export file names...
Jan 05 05:47:53 nas frigate[4115892]: [2026-01-05 05:47:53] frigate.util.config            INFO    : Migrating frigate config from 0.14 to 0.15-0...
Jan 05 05:47:53 nas frigate[4115892]: [2026-01-05 05:47:53] frigate.util.config            INFO    : Migrating frigate config from 0.15-0 to 0.15-1...
Jan 05 05:47:53 nas frigate[4115892]: [2026-01-05 05:47:53] frigate.util.config            INFO    : Migrating frigate config from 0.15-1 to 0.16-0...
Jan 05 05:47:53 nas frigate[4115892]: [2026-01-05 05:47:53] frigate.util.config            INFO    : Finished frigate config migration...
Jan 05 05:48:54 nas frigate[4115892]: [2026-01-05 05:48:54] frigate.app                    INFO    : Starting Frigate (0.16.3)
Jan 05 05:48:54 nas frigate[4115892]: [2026-01-05 05:48:54] peewee_migrate.logs            INFO    : Starting migrations
Jan 05 05:48:54 nas frigate[4115892]: [2026-01-05 05:48:54] peewee_migrate.logs            INFO    : There is nothing to migrate
Jan 05 05:48:54 nas frigate[4115892]: [2026-01-05 05:48:54] frigate.app                    INFO    : Recording process started: 4121762
Jan 05 05:48:54 nas frigate[4115892]: [2026-01-05 05:48:54] frigate.app                    INFO    : Review process started: 4121770
Jan 05 05:48:54 nas frigate[4115892]: [2026-01-05 05:48:54] frigate.app                    INFO    : go2rtc process pid: 3291005
Jan 05 05:48:54 nas frigate[4115892]: [2026-01-05 05:48:54] frigate.app                    INFO    : go2rtc process pid: 4037471
Jan 05 05:48:54 nas frigate[4115892]: [2026-01-05 05:48:54] detector.coral                 INFO    : Starting detection process: 4121806
Jan 05 05:48:54 nas frigate[4115892]: [2026-01-05 05:48:54] frigate.detectors.plugins.edgetpu_tfl INFO    : Attempting to load TPU as usb
Jan 05 05:48:54 nas frigate[4115892]: [2026-01-05 05:48:54] frigate.app                    INFO    : Embedding process started: 4121809
Jan 05 05:48:54 nas frigate[4115892]: [2026-01-05 05:48:54] frigate.app                    INFO    : Output process started: 4121834
Jan 05 05:48:54 nas frigate[4115892]: [2026-01-05 05:48:54] frigate.app                    INFO    : Camera processor started for bedroomback: 4121856
Jan 05 05:48:56 nas frigate[4121809]: Fatal Python error: Segmentation fault
Jan 05 05:48:56 nas frigate[4121809]: Thread 0x00007f3287b576c0 (most recent call first):
Jan 05 05:48:56 nas frigate[4121809]:   File "/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/lib/python3.13/threading.py", line 359 in wait
Jan 05 05:48:56 nas frigate[4121809]:   File "/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/lib/python3.13/queue.py", line 199 in get
Jan 05 05:48:56 nas frigate[4121809]:   File "/nix/store/qw3fl646cs15qd11bf5k44jc3fh6xbwk-python3.13-peewee-3.18.3/lib/python3.13/site-packages/playhouse/sqliteq.py", line 162 in loop
Jan 05 05:48:56 nas frigate[4121809]:   File "/nix/store/qw3fl646cs15qd11bf5k44jc3fh6xbwk-python3.13-peewee-3.18.3/lib/python3.13/site-packages/playhouse/sqliteq.py", line 137 in run
Jan 05 05:48:56 nas frigate[4121809]:   File "/nix/store/qw3fl646cs15qd11bf5k44jc3fh6xbwk-python3.13-peewee-3.18.3/lib/python3.13/site-packages/playhouse/sqliteq.py", line 272 in run
Jan 05 05:48:56 nas frigate[4121809]:   File "/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/lib/python3.13/threading.py", line 994 in run
Jan 05 05:48:56 nas frigate[4121809]:   File "/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/lib/python3.13/threading.py", line 1043 in _bootstrap_inner
Jan 05 05:48:56 nas frigate[4121809]:   File "/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/lib/python3.13/threading.py", line 1014 in _bootstrap
Jan 05 05:48:56 nas frigate[4121809]: Current thread 0x00007f38eaf97740 (most recent call first):
Jan 05 05:48:56 nas frigate[4121809]:   File "/nix/store/ax3adrvrc4cvbzsbh7djh0n54z0f0mag-python3.13-onnxruntime-1.22.2/lib/python3.13/site-packages/onnxruntime/capi/onnxruntime_inference_collection.py", line 550 in _create_inference_session
Jan 05 05:48:56 nas frigate[4121809]:   File "/nix/store/ax3adrvrc4cvbzsbh7djh0n54z0f0mag-python3.13-onnxruntime-1.22.2/lib/python3.13/site-packages/onnxruntime/capi/onnxruntime_inference_collection.py", line 472 in __init__
Jan 05 05:48:56 nas frigate[4121809]:   File "/nix/store/n5vr4gj2qj67gfvkzgyz4n722hdrvxqk-frigate-0.16.3/lib/python3.13/site-packages/frigate/embeddings/onnx/runner.py", line 51 in __init__
Jan 05 05:48:56 nas frigate[4121809]:   File "/nix/store/n5vr4gj2qj67gfvkzgyz4n722hdrvxqk-frigate-0.16.3/lib/python3.13/site-packages/frigate/embeddings/onnx/jina_v1_embedding.py", line 128 in _load_model_and_utils
Jan 05 05:48:56 nas frigate[4121809]:   File "/nix/store/n5vr4gj2qj67gfvkzgyz4n722hdrvxqk-frigate-0.16.3/lib/python3.13/site-packages/frigate/embeddings/onnx/jina_v1_embedding.py", line 76 in __init__
Jan 05 05:48:56 nas frigate[4121809]:   File "/nix/store/n5vr4gj2qj67gfvkzgyz4n722hdrvxqk-frigate-0.16.3/lib/python3.13/site-packages/frigate/embeddings/embeddings.py", line 121 in __init__
Jan 05 05:48:56 nas frigate[4121809]:   File "/nix/store/n5vr4gj2qj67gfvkzgyz4n722hdrvxqk-frigate-0.16.3/lib/python3.13/site-packages/frigate/embeddings/maintainer.py", line 85 in __init__
Jan 05 05:48:56 nas frigate[4121809]:   File "/nix/store/n5vr4gj2qj67gfvkzgyz4n722hdrvxqk-frigate-0.16.3/lib/python3.13/site-packages/frigate/embeddings/__init__.py", line 60 in manage_embeddings
Jan 05 05:48:56 nas frigate[4121809]:   File "/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/lib/python3.13/multiprocessing/process.py", line 108 in run
Jan 05 05:48:56 nas frigate[4121809]:   File "/nix/store/n5vr4gj2qj67gfvkzgyz4n722hdrvxqk-frigate-0.16.3/lib/python3.13/site-packages/frigate/util/process.py", line 41 in run_wrapper
Jan 05 05:48:56 nas frigate[4121809]:   File "/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/lib/python3.13/multiprocessing/process.py", line 313 in _bootstrap
Jan 05 05:48:56 nas frigate[4121809]:   File "/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/lib/python3.13/multiprocessing/popen_fork.py", line 74 in _launch
Jan 05 05:48:56 nas frigate[4121809]:   File "/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/lib/python3.13/multiprocessing/popen_fork.py", line 20 in __init__
Jan 05 05:48:56 nas frigate[4121809]:   File "__init__", line ??? in __init__
Jan 05 05:48:56 nas frigate[4121809]:   File "/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/lib/python3.13/multiprocessing/context.py", line 282 in _Popen
Jan 05 05:48:56 nas frigate[4121809]:   File "/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/lib/python3.13/multiprocessing/context.py", line 224 in _Popen
Jan 05 05:48:56 nas frigate[4121809]:   File "/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/lib/python3.13/multiprocessing/process.py", line 121 in start
Jan 05 05:48:56 nas frigate[4121809]:   File "/nix/store/n5vr4gj2qj67gfvkzgyz4n722hdrvxqk-frigate-0.16.3/lib/python3.13/site-packages/frigate/util/process.py", line 30 in start
Jan 05 05:48:56 nas frigate[4121809]:   File "/nix/store/n5vr4gj2qj67gfvkzgyz4n722hdrvxqk-frigate-0.16.3/lib/python3.13/site-packages/frigate/app.py", line 267 in init_embeddings_manager
Jan 05 05:48:56 nas frigate[4121809]:   File "/nix/store/n5vr4gj2qj67gfvkzgyz4n722hdrvxqk-frigate-0.16.3/lib/python3.13/site-packages/frigate/app.py", line 649 in start
Jan 05 05:48:56 nas frigate[4121809]:   File "/nix/store/n5vr4gj2qj67gfvkzgyz4n722hdrvxqk-frigate-0.16.3/lib/python3.13/site-packages/frigate/__main__.py", line 104 in main
Jan 05 05:48:56 nas frigate[4121809]:   File "/nix/store/n5vr4gj2qj67gfvkzgyz4n722hdrvxqk-frigate-0.16.3/lib/python3.13/site-packages/frigate/__main__.py", line 108 in <module>
Jan 05 05:48:56 nas frigate[4121809]:   File "<frozen runpy>", line 88 in _run_code
Jan 05 05:48:56 nas frigate[4121809]:   File "<frozen runpy>", line 198 in _run_module_as_main
Jan 05 05:48:56 nas frigate[4121809]: Extension modules: _ruamel_yaml, psutil._psutil_linux, playhouse._sqlite_ext, numpy._core._multiarray_umath, numpy.linalg._umath_linalg, _cffi_backend, _brotli, charset_normalizer.md, requests.packages.charset_normalizer.md, requests.packages.chardet.md, google._upb._message, h5py._errors, h5py.defs, h5py._objects, h5py.h5, h5py.utils, h5py.h5t, h5py.h5s, h5py.h5ac, h5py.h5p, h5py.h5r, h5py._npystrings, h5py._proxy, h5py._conv, h5py.h5z, h5py.h5a, h5py.h5d, h5py.h5ds, h5py.h5g, h5py.h5i, h5py.h5o, h5py.h5f, h5py.h5fd, h5py.h5pl, h5py.h5l, h5py._selector, scipy._lib._ccallback_c, numpy.random._common, numpy.random.bit_generator, numpy.random._bounded_integers, numpy.random._pcg64, numpy.random._mt19937, numpy.random._generator, numpy.random._philox, numpy.random._sfc64, numpy.random.mtrand, scipy.sparse._sparsetools, _csparsetools, _cyutility, scipy._cyutility, scipy.sparse._csparsetools, PIL._imaging, greenlet._greenlet, zope.interface._zope_interface_coptimizations, gevent.libev.corecext, gevent._gevent_c_greenlet_primitives, gevent._gevent_c_hub_local, gevent._gevent_c_waiter, gevent._gevent_c_hub_primitives, gevent._gevent_c_ident, gevent._gevent_cgreenlet, gevent._gevent_c_abstract_linkable, gevent._gevent_cevent, gevent._gevent_clocal, gevent._gevent_cqueue, markupsafe._speedups, regex._regex, setproctitle._setproctitle, zmq.backend.cython._zmq, rapidfuzz._feature_detector_cpp, rapidfuzz.distance._initialize_cpp, rapidfuzz.distance.metrics_cpp_avx2, rapidfuzz.fuzz_cpp_avx2, rapidfuzz.process_cpp_impl, rapidfuzz.utils_cpp, Levenshtein.levenshtein_cpp, pyclipper._pyclipper, shapely.lib, shapely._geos, shapely._geometry_helpers, scipy.spatial._ckdtree, scipy._lib.messagestream, scipy.linalg._fblas, scipy.linalg._flapack, scipy.linalg.cython_lapack, scipy.linalg._cythonized_array_utils, scipy.linalg._solve_toeplitz, scipy.linalg._decomp_lu_cython, scipy.linalg._matfuncs_schur_sqrtm, scipy.linalg._matfuncs_expm, scipy.linalg._linalg_pythran, scipy.linalg.cython_blas, scipy.linalg._decomp_update, scipy.spatial._qhull, scipy.spatial._voronoi, scipy.special._ufuncs_cxx, scipy.special._ellip_harm_2, scipy.special._special_ufuncs, scipy.special._gufuncs, scipy.special._ufuncs, scipy.special._specfun, scipy.special._comb, scipy.spatial._hausdorff, scipy.spatial._distance_wrap, scipy.spatial.transform._rotation, scipy.spatial.transform._rigid_transform, scipy.sparse.linalg._dsolve._superlu, scipy.sparse.linalg._eigen.arpack._arpack, scipy.sparse.linalg._propack._spropack, scipy.sparse.linalg._propack._dpropack, scipy.sparse.linalg._propack._cpropack, scipy.sparse.linalg._propack._zpropack, scipy.optimize._group_columns, scipy.optimize._trlib._trlib, scipy.optimize._lbfgsb, _moduleTNC, scipy.optimize._moduleTNC, scipy.optimize._slsqplib, scipy.optimize._minpack, scipy.optimize._lsq.givens_elimination, scipy.optimize._zeros, scipy._lib._uarray._uarray, scipy.linalg._decomp_interpolative, scipy.optimize._bglu_dense, scipy.optimize._lsap, scipy.optimize._direct, scipy.integrate._odepack, scipy.integrate._quadpack, scipy.integrate._vode, scipy.integrate._dop, scipy.integrate._lsoda, scipy.interpolate._fitpack, scipy.interpolate._dfitpack, scipy.interpolate._dierckx, scipy.interpolate._ppoly, scipy.interpolate._interpnd, scipy.interpolate._rbfinterp_pythran, scipy.interpolate._rgi_cython, scipy.special.cython_special, scipy.stats._stats, scipy.stats._biasedurn, scipy.stats._stats_pythran, scipy.stats._levy_stable.levyst, scipy.stats._ansari_swilk_statistics, scipy.sparse.csgraph._tools, scipy.sparse.csgraph._shortest_path, scipy.sparse.csgraph._traversal, scipy.sparse.csgraph._min_spanning_tree, scipy.sparse.csgraph._flow, scipy.sparse.csgraph._matching, scipy.sparse.csgraph._reordering, scipy.stats._sobol, scipy.stats._qmc_cy, scipy.stats._rcont.rcont, scipy.stats._qmvnt_cy, scipy.ndimage._nd_image, scipy.ndimage._rank_filter_1d, _ni_label, scipy.ndimage._ni_label, yaml._yaml, multidict._multidict, yarl._quoting_c, propcache._helpers_c, backports.zstd._zstd, aiohttp._http_writer, aiohttp._http_parser, aiohttp._websocket.mask, aiohttp._websocket.reader_c, frozenlist._frozenlist, lxml._elementpath, lxml.etree, lxml.builder, ciso8601, pandas._libs.tslibs.ccalendar, pandas._libs.tslibs.np_datetime, pandas._libs.tslibs.dtypes, pandas._libs.tslibs.base, pandas._libs.tslibs.nattype, pandas._libs.tslibs.timezones, pandas._libs.tslibs.fields, pandas._libs.tslibs.timedeltas, pandas._libs.tslibs.tzconversion, pandas._libs.tslibs.timestamps, pandas._libs.properties, pandas._libs.tslibs.offsets, pandas._libs.tslibs.strptime, pandas._libs.tslibs.parsing, pandas._libs.tslibs.conversion, pandas._libs.tslibs.period, pandas._libs.tslibs.vectorized, pandas._libs.ops_dispatch, pandas._libs.missing, pandas._libs.hashtable, pandas._libs.algos, pandas._libs.interval, pandas._libs.lib, pandas._libs.ops, pandas._libs.hashing, pandas._libs.arrays, pandas._libs.tslib, pandas._libs.sparse, pandas._libs.internals, pandas._libs.indexing, pandas._libs.index, pandas._libs.writers, pandas._libs.join, pandas._libs.window.aggregations, pandas._libs.window.indexers, pandas._libs.reshape, pandas._libs.groupby, pandas._libs.json, pandas._libs.parsers, pandas._libs.testing (total: 213)
Jan 05 05:48:56 nas frigate[4115892]: [2026-01-05 05:48:56] frigate.api.fastapi_app        INFO    : Starting FastAPI app
Jan 05 05:48:56 nas frigate[4115892]: [2026-01-05 05:48:56] frigate.api.fastapi_app        INFO    : FastAPI started
Jan 05 05:48:57 nas frigate[4115892]: [2026-01-05 05:48:57] frigate.detectors.plugins.edgetpu_tfl INFO    : TPU found
Jan 05 05:48:57 nas frigate[4121806]: INFO: Created TensorFlow Lite XNNPACK delegate for CPU.
Jan 05 05:49:01 nas systemd-coredump[4122416]: [🡕] Process 4121809 (frigate.embeddi) of user 985 dumped core.
```
