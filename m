From: "ilovelinux" <ilovelinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python315Packages.mypy
Date: Fri, 25 Sep 2026 11:41:12 +0000
Message-ID: <566822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/566822
X-GitHub-Login: ilovelinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

> [!NOTE]
> The command is pinned to the branch revision I'm using, which is the latest available.

```
$ nix shell -L github:NixOs/nixpkgs/4975466d324710c576dc11ad614684e6bd8cad8e#python315Packages.mypy
```

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
python3.15-mypy> ../source/mypyc/test/librt_cache.py:202: in get_librt_path
python3.15-mypy>     raise RuntimeError(f"librt build failed:\n{result.stdout}\n{result.stderr}")
python3.15-mypy> E   RuntimeError: librt build failed:
python3.15-mypy> E   running build_ext
python3.15-mypy> E   building 'librt.internal' extension
python3.15-mypy> E   creating build/temp.linux-x86_64-cpython-315/build/source/build/librt-cache/librt-c259a1c5e815b359
python3.15-mypy> E   creating build/temp.linux-x86_64-cpython-315/build/source/build/librt-cache/librt-c259a1c5e815b359/internal
python3.15-mypy> E   gcc -fno-omit-frame-pointer -mno-omit-leaf-frame-pointer -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -fPIC -I/build/source/mypyc/lib-rt -I/build/source/mypyc/lib-rt/internal -I/nix/store/jy3hwrx1src4vzlcl2gbilaa7pfz91yz-python3-3.15.0rc2/include/python3.15 -c /build/source/build/librt-cache/librt-c259a1c5e815b359/bytes_ops.c -o build/temp.linux-x86_64-cpython-315/build/source/build/librt-cache/librt-c259a1c5e815b359/bytes_ops.o -O1 -g1 -Werror -Wno-unused-function -Wno-unused-label -Wno-unreachable-code -Wno-unused-variable -Wno-unused-command-line-argument -Wno-unknown-warning-option -Wno-unused-but-set-variable -Wno-ignored-optimization-argument -Wno-array-bounds -Wno-stringop-overread -Wno-stringop-overflow -Wno-cpp -Wno-array-bounds -Wno-stringop-overread -Wno-stringop-overflow -DMYPYC_EXPERIMENTAL
python3.15-mypy> E   gcc -fno-omit-frame-pointer -mno-omit-leaf-frame-pointer -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -fPIC -I/build/source/mypyc/lib-rt -I/build/source/mypyc/lib-rt/internal -I/nix/store/jy3hwrx1src4vzlcl2gbilaa7pfz91yz-python3-3.15.0rc2/include/python3.15 -c /build/source/build/librt-cache/librt-c259a1c5e815b359/dict_ops.c -o build/temp.linux-x86_64-cpython-315/build/source/build/librt-cache/librt-c259a1c5e815b359/dict_ops.o -O1 -g1 -Werror -Wno-unused-function -Wno-unused-label -Wno-unreachable-code -Wno-unused-variable -Wno-unused-command-line-argument -Wno-unknown-warning-option -Wno-unused-but-set-variable -Wno-ignored-optimization-argument -Wno-array-bounds -Wno-stringop-overread -Wno-stringop-overflow -Wno-cpp -Wno-array-bounds -Wno-stringop-overread -Wno-stringop-overflow -DMYPYC_EXPERIMENTAL
python3.15-mypy> E   gcc -fno-omit-frame-pointer -mno-omit-leaf-frame-pointer -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -fPIC -I/build/source/mypyc/lib-rt -I/build/source/mypyc/lib-rt/internal -I/nix/store/jy3hwrx1src4vzlcl2gbilaa7pfz91yz-python3-3.15.0rc2/include/python3.15 -c /build/source/build/librt-cache/librt-c259a1c5e815b359/exc_ops.c -o build/temp.linux-x86_64-cpython-315/build/source/build/librt-cache/librt-c259a1c5e815b359/exc_ops.o -O1 -g1 -Werror -Wno-unused-function -Wno-unused-label -Wno-unreachable-code -Wno-unused-variable -Wno-unused-command-line-argument -Wno-unknown-warning-option -Wno-unused-but-set-variable -Wno-ignored-optimization-argument -Wno-array-bounds -Wno-stringop-overread -Wno-stringop-overflow -Wno-cpp -Wno-array-bounds -Wno-stringop-overread -Wno-stringop-overflow -DMYPYC_EXPERIMENTAL
python3.15-mypy> E   gcc -fno-omit-frame-pointer -mno-omit-leaf-frame-pointer -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -fPIC -I/build/source/mypyc/lib-rt -I/build/source/mypyc/lib-rt/internal -I/nix/store/jy3hwrx1src4vzlcl2gbilaa7pfz91yz-python3-3.15.0rc2/include/python3.15 -c /build/source/build/librt-cache/librt-c259a1c5e815b359/float_ops.c -o build/temp.linux-x86_64-cpython-315/build/source/build/librt-cache/librt-c259a1c5e815b359/float_ops.o -O1 -g1 -Werror -Wno-unused-function -Wno-unused-label -Wno-unreachable-code -Wno-unused-variable -Wno-unused-command-line-argument -Wno-unknown-warning-option -Wno-unused-but-set-variable -Wno-ignored-optimization-argument -Wno-array-bounds -Wno-stringop-overread -Wno-stringop-overflow -Wno-cpp -Wno-array-bounds -Wno-stringop-overread -Wno-stringop-overflow -DMYPYC_EXPERIMENTAL
python3.15-mypy> E   gcc -fno-omit-frame-pointer -mno-omit-leaf-frame-pointer -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -fPIC -I/build/source/mypyc/lib-rt -I/build/source/mypyc/lib-rt/internal -I/nix/store/jy3hwrx1src4vzlcl2gbilaa7pfz91yz-python3-3.15.0rc2/include/python3.15 -c /build/source/build/librt-cache/librt-c259a1c5e815b359/function_wrapper.c -o build/temp.linux-x86_64-cpython-315/build/source/build/librt-cache/librt-c259a1c5e815b359/function_wrapper.o -O1 -g1 -Werror -Wno-unused-function -Wno-unused-label -Wno-unreachable-code -Wno-unused-variable -Wno-unused-command-line-argument -Wno-unknown-warning-option -Wno-unused-but-set-variable -Wno-ignored-optimization-argument -Wno-array-bounds -Wno-stringop-overread -Wno-stringop-overflow -Wno-cpp -Wno-array-bounds -Wno-stringop-overread -Wno-stringop-overflow -DMYPYC_EXPERIMENTAL
python3.15-mypy> E
python3.15-mypy> E   In file included from /nix/store/jy3hwrx1src4vzlcl2gbilaa7pfz91yz-python3-3.15.0rc2/include/python3.15/Python.h:14,
python3.15-mypy> E                    from /build/source/mypyc/lib-rt/CPy.h:7,
python3.15-mypy> E                    from /build/source/build/librt-cache/librt-c259a1c5e815b359/function_wrapper.c:3:
python3.15-mypy> E   /nix/store/jy3hwrx1src4vzlcl2gbilaa7pfz91yz-python3-3.15.0rc2/include/python3.15/pyconfig.h:2071:9: error: ‘_POSIX_C_SOURCE’ redefined [-Werror]
python3.15-mypy> E    2071 | #define _POSIX_C_SOURCE 202405L
python3.15-mypy> E         |         ^~~~~~~~~~~~~~~
python3.15-mypy> E   In file included from /nix/store/lbjwxax9n0457lgd83rqwpd1l9lgfl7r-glibc-2.42-84-dev/include/bits/libc-header-start.h:33,
python3.15-mypy> E                    from /nix/store/lbjwxax9n0457lgd83rqwpd1l9lgfl7r-glibc-2.42-84-dev/include/stdint.h:26,
python3.15-mypy> E                    from /nix/store/8sjgd7q3mdks1rb7rbcv0sallhvrhai5-gcc-15.3.0/lib/gcc/x86_64-unknown-linux-gnu/15.3.0/include/stdint.h:11,
python3.15-mypy> E                    from /build/source/build/librt-cache/librt-c259a1c5e815b359/function_wrapper.c:2:
python3.15-mypy> E   /nix/store/lbjwxax9n0457lgd83rqwpd1l9lgfl7r-glibc-2.42-84-dev/include/features.h:313:10: note: this is the location of the previous definition
python3.15-mypy> E     313 | # define _POSIX_C_SOURCE        200809L
python3.15-mypy> E         |          ^~~~~~~~~~~~~~~
python3.15-mypy> E   cc1: note: unrecognized command-line option ‘-Wno-ignored-optimization-argument’ may have been intended to silence earlier diagnostics
python3.15-mypy> E   cc1: note: unrecognized command-line option ‘-Wno-unknown-warning-option’ may have been intended to silence earlier diagnostics
python3.15-mypy> E   cc1: note: unrecognized command-line option ‘-Wno-unused-command-line-argument’ may have been intended to silence earlier diagnostics
python3.15-mypy> E   cc1: all warnings being treated as errors
python3.15-mypy> E   error: command '/nix/store/z4c6k0mrlkwl3s4w9ysxc8vq1wylm3ms-gcc-wrapper-15.3.0/bin/gcc' failed with exit code 1
python3.15-mypy> _______________ testExtraOpsFunction_experimental_librt_separate _______________
python3.15-mypy> [gw8] linux -- Python 3.15.0 /nix/store/jy3hwrx1src4vzlcl2gbilaa7pfz91yz-python3-3.15.0rc2/bin/python3.15
python3.15-mypy> data: /build/source/mypyc/test-data/run-multimodule.test:1426:
python3.15-mypy> ../source/mypyc/test/test_run.py:177: in run_case
python3.15-mypy>     self.run_case_inner(testcase)
python3.15-mypy> ../source/mypyc/test/test_run.py:193: in run_case_inner
python3.15-mypy>     self.run_case_step(testcase, step)
python3.15-mypy> ../source/mypyc/test/test_run.py:347: in run_case_step
python3.15-mypy>     cached_librt = get_librt_path(experimental_features, opt_level=str(opt_level))
python3.15-mypy>                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
python3.15-mypy> ../source/mypyc/test/librt_cache.py:202: in get_librt_path
python3.15-mypy>     raise RuntimeError(f"librt build failed:\n{result.stdout}\n{result.stderr}")
python3.15-mypy> E   RuntimeError: librt build failed:
python3.15-mypy> E   running build_ext
python3.15-mypy> E   building 'librt.internal' extension
python3.15-mypy> E   creating build/temp.linux-x86_64-cpython-315/build/source/build/librt-cache/librt-c259a1c5e815b359
python3.15-mypy> E   creating build/temp.linux-x86_64-cpython-315/build/source/build/librt-cache/librt-c259a1c5e815b359/internal
python3.15-mypy> E   gcc -fno-omit-frame-pointer -mno-omit-leaf-frame-pointer -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -fPIC -I/build/source/mypyc/lib-rt -I/build/source/mypyc/lib-rt/internal -I/nix/store/jy3hwrx1src4vzlcl2gbilaa7pfz91yz-python3-3.15.0rc2/include/python3.15 -c /build/source/build/librt-cache/librt-c259a1c5e815b359/bytes_ops.c -o build/temp.linux-x86_64-cpython-315/build/source/build/librt-cache/librt-c259a1c5e815b359/bytes_ops.o -O1 -g1 -Werror -Wno-unused-function -Wno-unused-label -Wno-unreachable-code -Wno-unused-variable -Wno-unused-command-line-argument -Wno-unknown-warning-option -Wno-unused-but-set-variable -Wno-ignored-optimization-argument -Wno-array-bounds -Wno-stringop-overread -Wno-stringop-overflow -Wno-cpp -Wno-array-bounds -Wno-stringop-overread -Wno-stringop-overflow -DMYPYC_EXPERIMENTAL
python3.15-mypy> E   gcc -fno-omit-frame-pointer -mno-omit-leaf-frame-pointer -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -fPIC -I/build/source/mypyc/lib-rt -I/build/source/mypyc/lib-rt/internal -I/nix/store/jy3hwrx1src4vzlcl2gbilaa7pfz91yz-python3-3.15.0rc2/include/python3.15 -c /build/source/build/librt-cache/librt-c259a1c5e815b359/dict_ops.c -o build/temp.linux-x86_64-cpython-315/build/source/build/librt-cache/librt-c259a1c5e815b359/dict_ops.o -O1 -g1 -Werror -Wno-unused-function -Wno-unused-label -Wno-unreachable-code -Wno-unused-variable -Wno-unused-command-line-argument -Wno-unknown-warning-option -Wno-unused-but-set-variable -Wno-ignored-optimization-argument -Wno-array-bounds -Wno-stringop-overread -Wno-stringop-overflow -Wno-cpp -Wno-array-bounds -Wno-stringop-overread -Wno-stringop-overflow -DMYPYC_EXPERIMENTAL
python3.15-mypy> E   gcc -fno-omit-frame-pointer -mno-omit-leaf-frame-pointer -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -fPIC -I/build/source/mypyc/lib-rt -I/build/source/mypyc/lib-rt/internal -I/nix/store/jy3hwrx1src4vzlcl2gbilaa7pfz91yz-python3-3.15.0rc2/include/python3.15 -c /build/source/build/librt-cache/librt-c259a1c5e815b359/exc_ops.c -o build/temp.linux-x86_64-cpython-315/build/source/build/librt-cache/librt-c259a1c5e815b359/exc_ops.o -O1 -g1 -Werror -Wno-unused-function -Wno-unused-label -Wno-unreachable-code -Wno-unused-variable -Wno-unused-command-line-argument -Wno-unknown-warning-option -Wno-unused-but-set-variable -Wno-ignored-optimization-argument -Wno-array-bounds -Wno-stringop-overread -Wno-stringop-overflow -Wno-cpp -Wno-array-bounds -Wno-stringop-overread -Wno-stringop-overflow -DMYPYC_EXPERIMENTAL
python3.15-mypy> E   gcc -fno-omit-frame-pointer -mno-omit-leaf-frame-pointer -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -fPIC -I/build/source/mypyc/lib-rt -I/build/source/mypyc/lib-rt/internal -I/nix/store/jy3hwrx1src4vzlcl2gbilaa7pfz91yz-python3-3.15.0rc2/include/python3.15 -c /build/source/build/librt-cache/librt-c259a1c5e815b359/float_ops.c -o build/temp.linux-x86_64-cpython-315/build/source/build/librt-cache/librt-c259a1c5e815b359/float_ops.o -O1 -g1 -Werror -Wno-unused-function -Wno-unused-label -Wno-unreachable-code -Wno-unused-variable -Wno-unused-command-line-argument -Wno-unknown-warning-option -Wno-unused-but-set-variable -Wno-ignored-optimization-argument -Wno-array-bounds -Wno-stringop-overread -Wno-stringop-overflow -Wno-cpp -Wno-array-bounds -Wno-stringop-overread -Wno-stringop-overflow -DMYPYC_EXPERIMENTAL
python3.15-mypy> E   gcc -fno-omit-frame-pointer -mno-omit-leaf-frame-pointer -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -fPIC -I/build/source/mypyc/lib-rt -I/build/source/mypyc/lib-rt/internal -I/nix/store/jy3hwrx1src4vzlcl2gbilaa7pfz91yz-python3-3.15.0rc2/include/python3.15 -c /build/source/build/librt-cache/librt-c259a1c5e815b359/function_wrapper.c -o build/temp.linux-x86_64-cpython-315/build/source/build/librt-cache/librt-c259a1c5e815b359/function_wrapper.o -O1 -g1 -Werror -Wno-unused-function -Wno-unused-label -Wno-unreachable-code -Wno-unused-variable -Wno-unused-command-line-argument -Wno-unknown-warning-option -Wno-unused-but-set-variable -Wno-ignored-optimization-argument -Wno-array-bounds -Wno-stringop-overread -Wno-stringop-overflow -Wno-cpp -Wno-array-bounds -Wno-stringop-overread -Wno-stringop-overflow -DMYPYC_EXPERIMENTAL
python3.15-mypy> E
python3.15-mypy> E   In file included from /nix/store/jy3hwrx1src4vzlcl2gbilaa7pfz91yz-python3-3.15.0rc2/include/python3.15/Python.h:14,
python3.15-mypy> E                    from /build/source/mypyc/lib-rt/CPy.h:7,
python3.15-mypy> E                    from /build/source/build/librt-cache/librt-c259a1c5e815b359/function_wrapper.c:3:
python3.15-mypy> E   /nix/store/jy3hwrx1src4vzlcl2gbilaa7pfz91yz-python3-3.15.0rc2/include/python3.15/pyconfig.h:2071:9: error: ‘_POSIX_C_SOURCE’ redefined [-Werror]
python3.15-mypy> E    2071 | #define _POSIX_C_SOURCE 202405L
python3.15-mypy> E         |         ^~~~~~~~~~~~~~~
python3.15-mypy> E   In file included from /nix/store/lbjwxax9n0457lgd83rqwpd1l9lgfl7r-glibc-2.42-84-dev/include/bits/libc-header-start.h:33,
python3.15-mypy> E                    from /nix/store/lbjwxax9n0457lgd83rqwpd1l9lgfl7r-glibc-2.42-84-dev/include/stdint.h:26,
python3.15-mypy> E                    from /nix/store/8sjgd7q3mdks1rb7rbcv0sallhvrhai5-gcc-15.3.0/lib/gcc/x86_64-unknown-linux-gnu/15.3.0/include/stdint.h:11,
python3.15-mypy> E                    from /build/source/build/librt-cache/librt-c259a1c5e815b359/function_wrapper.c:2:
python3.15-mypy> E   /nix/store/lbjwxax9n0457lgd83rqwpd1l9lgfl7r-glibc-2.42-84-dev/include/features.h:313:10: note: this is the location of the previous definition
python3.15-mypy> E     313 | # define _POSIX_C_SOURCE        200809L
python3.15-mypy> E         |          ^~~~~~~~~~~~~~~
python3.15-mypy> E   cc1: note: unrecognized command-line option ‘-Wno-ignored-optimization-argument’ may have been intended to silence earlier diagnostics
python3.15-mypy> E   cc1: note: unrecognized command-line option ‘-Wno-unknown-warning-option’ may have been intended to silence earlier diagnostics
python3.15-mypy> E   cc1: note: unrecognized command-line option ‘-Wno-unused-command-line-argument’ may have been intended to silence earlier diagnostics
python3.15-mypy> E   cc1: all warnings being treated as errors
python3.15-mypy> E   error: command '/nix/store/z4c6k0mrlkwl3s4w9ysxc8vq1wylm3ms-gcc-wrapper-15.3.0/bin/gcc' failed with exit code 1
python3.15-mypy> =========================== short test summary info ============================
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRun::run-classes.test::testBufferRoundTrip_librt_internal - data: /build/source/mypyc/test-data/run-classes.test:2822:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRun::run-classes.test::testBufferEmpty_librt_internal - data: /build/source/mypyc/test-data/run-classes.test:3171:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRun::run-multimodule.test::testIndirectLibrtDependency_experimental_librt - data: /build/source/mypyc/test-data/run-multimodule.test:1468:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRun::run-multimodule.test::testLibrtInternalInImportedFile_librt_internal - data: /build/source/mypyc/test-data/run-multimodule.test:1540:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRun::run-classes.test::testBufferCorruptedData_librt_internal - data: /build/source/mypyc/test-data/run-classes.test:5642:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRun::run-librt-time.test::testTimeUsedAtTopLevelOnly_librt - data: /build/source/mypyc/test-data/run-librt-time.test:31:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRun::run-vecs-i64-interp.test::testLibrtVecsI64Interpreted_librt - data: /build/source/mypyc/test-data/run-vecs-i64-interp.test:1:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRun::run-librt-random.test::testRandom_librt - data: /build/source/mypyc/test-data/run-librt-random.test:1:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRun::run-vecs-misc-interp.test::testLibrtVecsMiscInterpreted_librt - data: /build/source/mypyc/test-data/run-vecs-misc-interp.test:1:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRun::run-vecs-i64.test::testVecI64BasicOps_librt - data: /build/source/mypyc/test-data/run-vecs-i64.test:4:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testImportFromBucketingEndToEnd_multi - data: /build/source/mypyc/test-data/run-multimodule.test:116:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRun::run-python312.test::testPEP695GenericTypeAlias - data: /build/source/mypyc/test-data/run-python312.test:201:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRun::run-vecs-misc-interp.test::testLibrtVecsBufferProtocol_librt - data: /build/source/mypyc/test-data/run-vecs-misc-interp.test:541:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testNativeTopLevelModuleFileDir_multi - data: /build/source/mypyc/test-data/run-multimodule.test:138:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRun::run-vecs-misc.test::testVecMiscBasicOps_librt - data: /build/source/mypyc/test-data/run-vecs-misc.test:7:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testNativeImportFileAvailableAtInitTime_multi - data: /build/source/mypyc/test-data/run-multimodule.test:224:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testMultiModulePackage_multi - data: /build/source/mypyc/test-data/run-multimodule.test:13:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testNativeSubmoduleFailureDoesNotBindParentEarly_multi - data: /build/source/mypyc/test-data/run-multimodule.test:373:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRun::run-librt-strings.test::testLibrtStrings_librt - data: /build/source/mypyc/test-data/run-librt-strings.test:1:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRun::run-multimodule.test::testExtraOpsFunction_experimental_librt - data: /build/source/mypyc/test-data/run-multimodule.test:1426:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testNativeDeeplyNestedSubmoduleFileDir_multi - data: /build/source/mypyc/test-data/run-multimodule.test:159:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testNativeImportPathAttribute_multi - data: /build/source/mypyc/test-data/run-multimodule.test:245:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testImportNonNativeSubmoduleFrom_multi - data: /build/source/mypyc/test-data/run-multimodule.test:45:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRun::run-vecs-t-interp.test::testLibrtVecsTInterpreted_librt - data: /build/source/mypyc/test-data/run-vecs-t-interp.test:1:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testNativeImportUsesExistingNativeSysModulesObject_multi - data: /build/source/mypyc/test-data/run-multimodule.test:398:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRun::run-multimodule.test::testLibrtDependencyInImportedFile_experimental_librt - data: /build/source/mypyc/test-data/run-multimodule.test:1446:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRun::run-vecs-t.test::testVecTBasicOps_librt - data: /build/source/mypyc/test-data/run-vecs-t.test:4:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testNativeImportPackageAttribute_multi - data: /build/source/mypyc/test-data/run-multimodule.test:185:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testNativeImportPackageFileDirMatchesPath_multi - data: /build/source/mypyc/test-data/run-multimodule.test:275:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testNonNativeImportInPackageFile_multi - data: /build/source/mypyc/test-data/run-multimodule.test:476:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testNativeSubmoduleOfNonNativePackageFrom_multi - data: /build/source/mypyc/test-data/run-multimodule.test:65:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testNativeImportRejectsForeignSysModulesObject_multi - data: /build/source/mypyc/test-data/run-multimodule.test:413:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRun::run-base64.test::testBase64UsedAtTopLevelOnly_librt - data: /build/source/mypyc/test-data/run-base64.test:220:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testMultiModuleImportClass_multi - data: /build/source/mypyc/test-data/run-multimodule.test:572:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testMultiModuleCycle_multi - data: /build/source/mypyc/test-data/run-multimodule.test:740:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testNativeSubmoduleOfNativePackageFrom_multi - data: /build/source/mypyc/test-data/run-multimodule.test:91:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testNativeImportSpecAttribute_multi - data: /build/source/mypyc/test-data/run-multimodule.test:317:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRun::run-vecs-nested-interp.test::testLibrtVecsNestedInterpreted_librt - data: /build/source/mypyc/test-data/run-vecs-nested-interp.test:1:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testMultiModuleFastpaths_multi - data: /build/source/mypyc/test-data/run-multimodule.test:441:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testRelativeImportInPackageFile_multi - data: /build/source/mypyc/test-data/run-multimodule.test:492:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testMultiModuleCycleWithClasses_multi - data: /build/source/mypyc/test-data/run-multimodule.test:765:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRun::run-vecs-nested.test::testVecNestedBasicOps_librt - data: /build/source/mypyc/test-data/run-vecs-nested.test:1:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testMultiModuleSpecialize_multi - data: /build/source/mypyc/test-data/run-multimodule.test:626:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testImportCycleWithNonCompiledModule_multi - data: /build/source/mypyc/test-data/run-multimodule.test:864:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testIncrementalCompilation6_multi - data: /build/source/mypyc/test-data/run-multimodule.test:1234:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testMultiModuleCycleIfMypy2_multi - data: /build/source/mypyc/test-data/run-multimodule.test:943:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testExtraOpsFunction_experimental_librt_multi - data: /build/source/mypyc/test-data/run-multimodule.test:1426:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testTrivialIncremental_multi - data: /build/source/mypyc/test-data/run-multimodule.test:1031:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testMultiModuleSameNames_multi - data: /build/source/mypyc/test-data/run-multimodule.test:508:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testIncrementalCompilationWithNonClassTypeDef_multi - data: /build/source/mypyc/test-data/run-multimodule.test:1334:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRun::run-librt-time.test::testTimeBasic_librt - data: /build/source/mypyc/test-data/run-librt-time.test:1:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testLibrtDependencyInImportedFile_experimental_librt_multi - data: /build/source/mypyc/test-data/run-multimodule.test:1446:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testMultiModuleRelative_multi - data: /build/source/mypyc/test-data/run-multimodule.test:988:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testMultiModuleCycleWithInheritance_multi - data: /build/source/mypyc/test-data/run-multimodule.test:809:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testMultiModuleLiterals_multi - data: /build/source/mypyc/test-data/run-multimodule.test:659:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testImportCycleWithTopLevelStatements_multi - data: /build/source/mypyc/test-data/run-multimodule.test:891:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testIncrementalCompilation3_multi - data: /build/source/mypyc/test-data/run-multimodule.test:1159:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testExtraLibRtSourceFileDep_multi - data: /build/source/mypyc/test-data/run-multimodule.test:1382:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testSeparateCompilationWithUndefinedAttribute_multi - data: /build/source/mypyc/test-data/run-multimodule.test:1249:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testMultiModuleInitializeImportedModules_multi - data: /build/source/mypyc/test-data/run-multimodule.test:549:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testIncrementalCompilation1_multi - data: /build/source/mypyc/test-data/run-multimodule.test:1052:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testLibrtInternalInImportedFile_librt_internal_multi - data: /build/source/mypyc/test-data/run-multimodule.test:1540:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testMultiModuleCrash_multi - data: /build/source/mypyc/test-data/run-multimodule.test:1011:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testIndirectLibrtDependency_experimental_librt_multi - data: /build/source/mypyc/test-data/run-multimodule.test:1468:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testMultiModuleTraceback_multi - data: /build/source/mypyc/test-data/run-multimodule.test:681:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testMultiModuleTraitInheritance_multi - data: /build/source/mypyc/test-data/run-multimodule.test:842:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testMultiModuleCycleIfMypy1_multi - data: /build/source/mypyc/test-data/run-multimodule.test:915:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testCrossModuleAttrDefaults_multi - data: /build/source/mypyc/test-data/run-multimodule.test:1394:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testIncrementalCompilation4_multi - data: /build/source/mypyc/test-data/run-multimodule.test:1182:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testIncrementalCompilationWithDeletable_multi - data: /build/source/mypyc/test-data/run-multimodule.test:1312:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testSeparateCrossGroupEnumMethod_multi - data: /build/source/mypyc/test-data/run-multimodule.test:1563:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testIncrementalCompilation2_multi - data: /build/source/mypyc/test-data/run-multimodule.test:1123:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testSeparateCrossGroupInheritedInit_multi - data: /build/source/mypyc/test-data/run-multimodule.test:1620:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testIncrementalCompilation5_multi - data: /build/source/mypyc/test-data/run-multimodule.test:1215:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testSeparateCrossGroupGenerator_multi - data: /build/source/mypyc/test-data/run-multimodule.test:1592:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRunMultiFile::run-mypy-sim.test::testSimulateMypy_multi - data: /build/source/mypyc/test-data/run-mypy-sim.test:2:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRunSeparate::run-multimodule.test::testLibrtInternalInImportedFile_librt_internal_separate - data: /build/source/mypyc/test-data/run-multimodule.test:1540:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRunSeparate::run-multimodule.test::testLibrtDependencyInImportedFile_experimental_librt_separate - data: /build/source/mypyc/test-data/run-multimodule.test:1446:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRunSeparate::run-multimodule.test::testIndirectLibrtDependency_experimental_librt_separate - data: /build/source/mypyc/test-data/run-multimodule.test:1468:
python3.15-mypy> FAILED mypyc/test/test_run.py::TestRunSeparate::run-multimodule.test::testExtraOpsFunction_experimental_librt_separate - data: /build/source/mypyc/test-data/run-multimodule.test:1426:
python3.15-mypy> ==== 80 failed, 13620 passed, 359 skipped, 12 xfailed in 803.75s (0:13:23) =====
error: Cannot build '/nix/store/iv9azhzpaz3ygpkaxdzk7jp5dh5k69fl-python3.15-mypy-2.1.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/1mz2v8d5k4vbmq423hz3hr6vkhnmkyyg-python3.15-mypy-2.1.0
         /nix/store/rzbfw0zy5skj8q9d8ywzgzz2lkbfk62h-python3.15-mypy-2.1.0-dist
       Last 25 log lines:
       > FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testIncrementalCompilation3_multi - data: /build/source/mypyc/test-data/run-multimodule.test:1159:
       > FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testExtraLibRtSourceFileDep_multi - data: /build/source/mypyc/test-data/run-multimodule.test:1382:
       > FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testSeparateCompilationWithUndefinedAttribute_multi - data: /build/source/mypyc/test-data/run-multimodule.test:1249:
       > FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testMultiModuleInitializeImportedModules_multi - data: /build/source/mypyc/test-data/run-multimodule.test:549:
       > FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testIncrementalCompilation1_multi - data: /build/source/mypyc/test-data/run-multimodule.test:1052:
       > FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testLibrtInternalInImportedFile_librt_internal_multi - data: /build/source/mypyc/test-data/run-multimodule.test:1540:
       > FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testMultiModuleCrash_multi - data: /build/source/mypyc/test-data/run-multimodule.test:1011:
       > FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testIndirectLibrtDependency_experimental_librt_multi - data: /build/source/mypyc/test-data/run-multimodule.test:1468:
       > FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testMultiModuleTraceback_multi - data: /build/source/mypyc/test-data/run-multimodule.test:681:
       > FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testMultiModuleTraitInheritance_multi - data: /build/source/mypyc/test-data/run-multimodule.test:842:
       > FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testMultiModuleCycleIfMypy1_multi - data: /build/source/mypyc/test-data/run-multimodule.test:915:
       > FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testCrossModuleAttrDefaults_multi - data: /build/source/mypyc/test-data/run-multimodule.test:1394:
       > FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testIncrementalCompilation4_multi - data: /build/source/mypyc/test-data/run-multimodule.test:1182:
       > FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testIncrementalCompilationWithDeletable_multi - data: /build/source/mypyc/test-data/run-multimodule.test:1312:
       > FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testSeparateCrossGroupEnumMethod_multi - data: /build/source/mypyc/test-data/run-multimodule.test:1563:
       > FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testIncrementalCompilation2_multi - data: /build/source/mypyc/test-data/run-multimodule.test:1123:
       > FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testSeparateCrossGroupInheritedInit_multi - data: /build/source/mypyc/test-data/run-multimodule.test:1620:
       > FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testIncrementalCompilation5_multi - data: /build/source/mypyc/test-data/run-multimodule.test:1215:
       > FAILED mypyc/test/test_run.py::TestRunMultiFile::run-multimodule.test::testSeparateCrossGroupGenerator_multi - data: /build/source/mypyc/test-data/run-multimodule.test:1592:
       > FAILED mypyc/test/test_run.py::TestRunMultiFile::run-mypy-sim.test::testSimulateMypy_multi - data: /build/source/mypyc/test-data/run-mypy-sim.test:2:
       > FAILED mypyc/test/test_run.py::TestRunSeparate::run-multimodule.test::testLibrtInternalInImportedFile_librt_internal_separate - data: /build/source/mypyc/test-data/run-multimodule.test:1540:
       > FAILED mypyc/test/test_run.py::TestRunSeparate::run-multimodule.test::testLibrtDependencyInImportedFile_experimental_librt_separate - data: /build/source/mypyc/test-data/run-multimodule.test:1446:
       > FAILED mypyc/test/test_run.py::TestRunSeparate::run-multimodule.test::testIndirectLibrtDependency_experimental_librt_separate - data: /build/source/mypyc/test-data/run-multimodule.test:1468:
       > FAILED mypyc/test/test_run.py::TestRunSeparate::run-multimodule.test::testExtraOpsFunction_experimental_librt_separate - data: /build/source/mypyc/test-data/run-multimodule.test:1426:
       > ==== 80 failed, 13620 passed, 359 skipped, 12 xfailed in 803.75s (0:13:23) =====
       For full logs, run:
         nix log /nix/store/iv9azhzpaz3ygpkaxdzk7jp5dh5k69fl-python3.15-mypy-2.1.0.drv
```

### Additional context

- It fails the tests that are supposed to build an internal version of `librt`.
- Similar to https://bugs.gentoo.org/916577 which has been fixed with a patch that ignores those errors, however I'm not sure it's the right fix.
- Build of `python314Packages.mypy` doesn't fail.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.7, NixOS, 26.11 (Zokor), 26.11.20260923.4975466`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/398fqjqkp383m7pyla9nxpi1is5vzywh-source`

### Notify maintainers

Unmaintained 😢 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/566822
