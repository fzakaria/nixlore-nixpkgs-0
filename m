From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.cuda-tile
Date: Sat, 08 Aug 2026 06:15:13 +0000
Message-ID: <550403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550403
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce
```
$ # cd into nixpkgs checkout

$ git show
commit f4ba0ef3e59a0a0f19454908c5f5a34482654094 (HEAD -> master, nixpkgs/master, nixpkgs/HEAD)
Merge: 35858032fc9e 8c29ffbbd7ea
Author: zowoq <59103226+zowoq@users.noreply.github.com>
Date:   2026-08-08 06:00:31 +0000

    terraform-providers.baidubce_baiducloud: 1.23.5 -> 1.23.6 (#<redacted PR ID to reduce noise>)

$ nix-instantiate --expr '(import ./. { config = { allowUnfree = true; cudaSupport = true; }; }).python3Packages.cuda-tile'
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/2c1sbpa8dhv4415m707y7blycr7hlp4z-python3.14-cuda-tile-1.4.0.drv

$ nix-build /nix/store/2c1sbpa8dhv4415m707y7blycr7hlp4z-python3.14-cuda-tile-1.4.0.drv
# build failure in the appropriate section
```
### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
structuredAttrs is enabled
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
Sourcing python-metadata-check-hook.sh
Using pythonMetadataCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing setup-cuda-hook
source: sourcing removeStubsFromRunpathHook.bash (hostOffset=0) (targetOffset=1)
source: added removeStubsFromRunpathHookRegistration to prePhases
Sourcing fix-elf-files.sh
Running phase: removeStubsFromRunpathHookRegistration
@nix { "action": "setPhase", "phase": "removeStubsFromRunpathHookRegistration" }
removeStubsFromRunpathHookRegistration: added removeStubsFromRunpath to postFixupHooks
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/d7lvvwx4glpf34c7yld0nvvicpkb98b0-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/uv.lock"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Executing setupCUDAToolkitCompilers
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
[1m* Getting build dependencies for wheel...[0m
running egg_info
creating src/cuda_tile.egg-info
writing src/cuda_tile.egg-info/PKG-INFO
writing dependency_links to src/cuda_tile.egg-info/dependency_links.txt
writing requirements to src/cuda_tile.egg-info/requires.txt
writing top-level names to src/cuda_tile.egg-info/top_level.txt
writing manifest file 'src/cuda_tile.egg-info/SOURCES.txt'
reading manifest file 'src/cuda_tile.egg-info/SOURCES.txt'
adding license file 'LICENSES/Apache-2.0.txt'
writing manifest file 'src/cuda_tile.egg-info/SOURCES.txt'
[1m* Building wheel...[0m
running bdist_wheel
running build
running build_py
creating build/lib.linux-x86_64-cpython-314/cuda/tile
copying src/cuda/tile/__init__.py -> build/lib.linux-x86_64-cpython-314/cuda/tile
copying src/cuda/tile/_annotated_function.py -> build/lib.linux-x86_64-cpython-314/cuda/tile
copying src/cuda/tile/_by_target.py -> build/lib.linux-x86_64-cpython-314/cuda/tile
copying src/cuda/tile/_cache.py -> build/lib.linux-x86_64-cpython-314/cuda/tile
copying src/cuda/tile/_compile.py -> build/lib.linux-x86_64-cpython-314/cuda/tile
copying src/cuda/tile/_compiler_options.py -> build/lib.linux-x86_64-cpython-314/cuda/tile
copying src/cuda/tile/_context.py -> build/lib.linux-x86_64-cpython-314/cuda/tile
copying src/cuda/tile/_coroutine_util.py -> build/lib.linux-x86_64-cpython-314/cuda/tile
copying src/cuda/tile/_datatype.py -> build/lib.linux-x86_64-cpython-314/cuda/tile
copying src/cuda/tile/_debug.py -> build/lib.linux-x86_64-cpython-314/cuda/tile
copying src/cuda/tile/_dispatch_mode.py -> build/lib.linux-x86_64-cpython-314/cuda/tile
copying src/cuda/tile/_exception.py -> build/lib.linux-x86_64-cpython-314/cuda/tile
copying src/cuda/tile/_execution.py -> build/lib.linux-x86_64-cpython-314/cuda/tile
copying src/cuda/tile/_ir2bytecode.py -> build/lib.linux-x86_64-cpython-314/cuda/tile
copying src/cuda/tile/_load_libcuda.py -> build/lib.linux-x86_64-cpython-314/cuda/tile
copying src/cuda/tile/_memory_model.py -> build/lib.linux-x86_64-cpython-314/cuda/tile
copying src/cuda/tile/_mutex.py -> build/lib.linux-x86_64-cpython-314/cuda/tile
copying src/cuda/tile/_numeric_semantics.py -> build/lib.linux-x86_64-cpython-314/cuda/tile
copying src/cuda/tile/_stub.py -> build/lib.linux-x86_64-cpython-314/cuda/tile
copying src/cuda/tile/_version.py -> build/lib.linux-x86_64-cpython-314/cuda/tile
creating build/lib.linux-x86_64-cpython-314/cuda/tile/_bytecode
copying src/cuda/tile/_bytecode/__init__.py -> build/lib.linux-x86_64-cpython-314/cuda/tile/_bytecode
copying src/cuda/tile/_bytecode/attribute.py -> build/lib.linux-x86_64-cpython-314/cuda/tile/_bytecode
copying src/cuda/tile/_bytecode/basic.py -> build/lib.linux-x86_64-cpython-314/cuda/tile/_bytecode
copying src/cuda/tile/_bytecode/code_builder.py -> build/lib.linux-x86_64-cpython-314/cuda/tile/_bytecode
copying src/cuda/tile/_bytecode/constant.py -> build/lib.linux-x86_64-cpython-314/cuda/tile/_bytecode
copying src/cuda/tile/_bytecode/debug_info.py -> build/lib.linux-x86_64-cpython-314/cuda/tile/_bytecode
copying src/cuda/tile/_bytecode/encodings.py -> build/lib.linux-x86_64-cpython-314/cuda/tile/_bytecode
copying src/cuda/tile/_bytecode/float.py -> build/lib.linux-x86_64-cpython-314/cuda/tile/_bytecode
copying src/cuda/tile/_bytecode/type.py -> build/lib.linux-x86_64-cpython-314/cuda/tile/_bytecode
copying src/cuda/tile/_bytecode/type_base.py -> build/lib.linux-x86_64-cpython-314/cuda/tile/_bytecode
copying src/cuda/tile/_bytecode/version.py -> build/lib.linux-x86_64-cpython-314/cuda/tile/_bytecode
copying src/cuda/tile/_bytecode/writer.py -> build/lib.linux-x86_64-cpython-314/cuda/tile/_bytecode
creating build/lib.linux-x86_64-cpython-314/cuda/tile/jax
copying src/cuda/tile/jax/__init__.py -> build/lib.linux-x86_64-cpython-314/cuda/tile/jax
copying src/cuda/tile/jax/_jax.py -> build/lib.linux-x86_64-cpython-314/cuda/tile/jax
creating build/lib.linux-x86_64-cpython-314/cuda/tile/_ir
copying src/cuda/tile/_ir/__init__.py -> build/lib.linux-x86_64-cpython-314/cuda/tile/_ir
copying src/cuda/tile/_ir/aggregate_value.py -> build/lib.linux-x86_64-cpython-314/cuda/tile/_ir
copying src/cuda/tile/_ir/hir.py -> build/lib.linux-x86_64-cpython-314/cuda/tile/_ir
copying src/cuda/tile/_ir/hir_stubs.py -> build/lib.linux-x86_64-cpython-314/cuda/tile/_ir
copying src/cuda/tile/_ir/ir.py -> build/lib.linux-x86_64-cpython-314/cuda/tile/_ir
copying src/cuda/tile/_ir/op_impl.py -> build/lib.linux-x86_64-cpython-314/cuda/tile/_ir
copying src/cuda/tile/_ir/ops.py -> build/lib.linux-x86_64-cpython-314/cuda/tile/_ir
copying src/cuda/tile/_ir/ops_utils.py -> build/lib.linux-x86_64-cpython-314/cuda/tile/_ir
copying src/cuda/tile/_ir/scope.py -> build/lib.linux-x86_64-cpython-314/cuda/tile/_ir
copying src/cuda/tile/_ir/type.py -> build/lib.linux-x86_64-cpython-314/cuda/tile/_ir
copying src/cuda/tile/_ir/typing_support.py -> build/lib.linux-x86_64-cpython-314/cuda/tile/_ir
creating build/lib.linux-x86_64-cpython-314/cuda/tile/tune
copying src/cuda/tile/tune/__init__.py -> build/lib.linux-x86_64-cpython-314/cuda/tile/tune
copying src/cuda/tile/tune/_tune.py -> build/lib.linux-x86_64-cpython-314/cuda/tile/tune
creating build/lib.linux-x86_64-cpython-314/cuda/tile/_passes
copying src/cuda/tile/_passes/__init__.py -> build/lib.linux-x86_64-cpython-314/cuda/tile/_passes
copying src/cuda/tile/_passes/ast2hir.py -> build/lib.linux-x86_64-cpython-314/cuda/tile/_passes
copying src/cuda/tile/_passes/ast_util.py -> build/lib.linux-x86_64-cpython-314/cuda/tile/_passes
copying src/cuda/tile/_passes/check_dtype_support.py -> build/lib.linux-x86_64-cpython-314/cuda/tile/_passes
copying src/cuda/tile/_passes/code_motion.py -> build/lib.linux-x86_64-cpython-314/cuda/tile/_passes
copying src/cuda/tile/_passes/dataflow_analysis.py -> build/lib.linux-x86_64-cpython-314/cuda/tile/_passes
copying src/cuda/tile/_passes/dce.py -> build/lib.linux-x86_64-cpython-314/cuda/tile/_passes
copying src/cuda/tile/_passes/eliminate_assign_ops.py -> build/lib.linux-x86_64-cpython-314/cuda/tile/_passes
copying src/cuda/tile/_passes/hir2ir.py -> build/lib.linux-x86_64-cpython-314/cuda/tile/_passes
copying src/cuda/tile/_passes/loop_split.py -> build/lib.linux-x86_64-cpython-314/cuda/tile/_passes
copying src/cuda/tile/_passes/propagate_divby.py -> build/lib.linux-x86_64-cpython-314/cuda/tile/_passes
copying src/cuda/tile/_passes/rewrite_patterns.py -> build/lib.linux-x86_64-cpython-314/cuda/tile/_passes
copying src/cuda/tile/_passes/token_order.py -> build/lib.linux-x86_64-cpython-314/cuda/tile/_passes
copying src/cuda/tile/_passes/unhoist_partition_views.py -> build/lib.linux-x86_64-cpython-314/cuda/tile/_passes
creating build/lib.linux-x86_64-cpython-314/cuda/tile/compilation
copying src/cuda/tile/compilation/__init__.py -> build/lib.linux-x86_64-cpython-314/cuda/tile/compilation
copying src/cuda/tile/compilation/_export.py -> build/lib.linux-x86_64-cpython-314/cuda/tile/compilation
copying src/cuda/tile/compilation/_name_mangling.py -> build/lib.linux-x86_64-cpython-314/cuda/tile/compilation
copying src/cuda/tile/compilation/_signature.py -> build/lib.linux-x86_64-cpython-314/cuda/tile/compilation
running egg_info
writing src/cuda_tile.egg-info/PKG-INFO
writing dependency_links to src/cuda_tile.egg-info/dependency_links.txt
writing requirements to src/cuda_tile.egg-info/requires.txt
writing top-level names to src/cuda_tile.egg-info/top_level.txt
reading manifest file 'src/cuda_tile.egg-info/SOURCES.txt'
adding license file 'LICENSES/Apache-2.0.txt'
writing manifest file 'src/cuda_tile.egg-info/SOURCES.txt'
copying src/cuda/tile/VERSION -> build/lib.linux-x86_64-cpython-314/cuda/tile
copying src/cuda/tile/_cext.pyi -> build/lib.linux-x86_64-cpython-314/cuda/tile
running build_ext
cmake -B build/temp.linux-x86_64-cpython-314 /build/source -DDLPACK_PATH=/nix/store/la23nyjl9sp8bhlv921cim4w8c8h61wr-dlpack-1.3 -DXLA_PATH=/nix/store/ms70g1d412zdmhka1m2m6a7d4k981kw8-source -DCMAKE_BUILD_TYPE=Release -DPython_EXECUTABLE=/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/bin/python3.14 -DCMAKE_POLICY_VERSION_MINIMUM=3.5
-- The C compiler identification is GNU 14.4.0
-- The CXX compiler identification is GNU 14.4.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/kz3gj6nscr77c6k5jxpjdyj2f81c0g6h-gcc-wrapper-14.4.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/kz3gj6nscr77c6k5jxpjdyj2f81c0g6h-gcc-wrapper-14.4.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Found Python: /nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/bin/python3.14 (found version "3.14.6") found components: Interpreter Development Development.Module Development.Embed
-- Found CUDAToolkit: /nix/store/c21ja9jz8w628m2plpz9xpa4jd1vy6bm-cuda12.9-cuda_nvcc-12.9.86/include (found version "12.9.86")
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Using local dlpack, include path: /nix/store/la23nyjl9sp8bhlv921cim4w8c8h61wr-dlpack-1.3/include/dlpack
-- Using local xla headers, include path: /nix/store/ms70g1d412zdmhka1m2m6a7d4k981kw8-source
-- Try build internal extension
-- Building without internal/
-- Configuring done (2.8s)
-- Generating done (0.0s)
-- Build files have been written to: /build/source/build/temp.linux-x86_64-cpython-314
cmake --build build/temp.linux-x86_64-cpython-314 --parallel 1
[  3%] [32mBuilding CXX object cext/CMakeFiles/_cext_static.dir/cuda_loader.cpp.o[0m
[  7%] [32mBuilding CXX object cext/CMakeFiles/_cext_static.dir/cuda_helper.cpp.o[0m
[ 11%] [32mBuilding CXX object cext/CMakeFiles/_cext_static.dir/memory.cpp.o[0m
[ 14%] [32mBuilding CXX object cext/CMakeFiles/_cext_static.dir/py.cpp.o[0m
[ 18%] [32mBuilding CXX object cext/CMakeFiles/_cext_static.dir/stream_buffer.cpp.o[0m
[ 22%] [32mBuilding CXX object cext/CMakeFiles/_cext_static.dir/tile_kernel.cpp.o[0m
[ 25%] [32mBuilding CXX object cext/CMakeFiles/_cext_static.dir/xla_ffi.cpp.o[0m
[ 29%] [32mBuilding CXX object cext/CMakeFiles/_cext_static.dir/xla_ffi_py.cpp.o[0m
[ 33%] [1m[32mLinking CXX static library lib_cext_static.a[0m
[ 33%] Built target _cext_static
[ 37%] [32mBuilding CXX object cext/CMakeFiles/_cext.dir/module.cpp.o[0m
[ 40%] [1m[32mLinking CXX shared module lib_cext.so[0m
[ 40%] Built target _cext
[ 44%] [32mBuilding CXX object cext/CMakeFiles/_cext_shared.dir/module.cpp.o[0m
[ 48%] [1m[32mLinking CXX shared library lib_cext_shared.so[0m
[ 48%] Built target _cext_shared
[ 51%] [32mBuilding CXX object cext/CMakeFiles/test_stream_buffer.dir/test/test_stream_buffer.cpp.o[0m
[ 55%] [32mBuilding CXX object cext/CMakeFiles/test_stream_buffer.dir/cuda_loader.cpp.o[0m
[ 59%] [32mBuilding CXX object cext/CMakeFiles/test_stream_buffer.dir/cuda_helper.cpp.o[0m
[ 62%] [32mBuilding CXX object cext/CMakeFiles/test_stream_buffer.dir/memory.cpp.o[0m
[ 66%] [1m[32mLinking CXX executable test_stream_buffer[0m
[ 66%] Built target test_stream_buffer
[ 70%] [32mBuilding CXX object cext/CMakeFiles/test_hash_map.dir/test/test_hash_map.cpp.o[0m
[ 74%] [32mBuilding CXX object cext/CMakeFiles/test_hash_map.dir/memory.cpp.o[0m
[ 77%] [1m[32mLinking CXX executable test_hash_map[0m
[ 77%] Built target test_hash_map
[ 81%] [32mBuilding CXX object cext/CMakeFiles/test_vec.dir/test/test_vec.cpp.o[0m
[ 85%] [32mBuilding CXX object cext/CMakeFiles/test_vec.dir/memory.cpp.o[0m
[ 88%] [1m[32mLinking CXX executable test_vec[0m
[ 88%] Built target test_vec
[ 92%] [32mBuilding CXX object cext/CMakeFiles/test_arena.dir/test/test_arena.cpp.o[0m
[ 96%] [32mBuilding CXX object cext/CMakeFiles/test_arena.dir/memory.cpp.o[0m
[100%] [1m[32mLinking CXX executable test_arena[0m
[100%] Built target test_arena
Traceback (most recent call last):
  File [35m"/nix/store/zqsnrcfic77hc6v3hzycb7bl6qfp0fwv-python3.14-pyproject-hooks-1.2.0/lib/python3.14/site-packages/pyproject_hooks/_in_process/_in_process.py"[0m, line [35m389[0m, in [35m<module>[0m
    [31mmain[0m[1;31m()[0m
    [31m~~~~[0m[1;31m^^[0m
  File [35m"/nix/store/zqsnrcfic77hc6v3hzycb7bl6qfp0fwv-python3.14-pyproject-hooks-1.2.0/lib/python3.14/site-packages/pyproject_hooks/_in_process/_in_process.py"[0m, line [35m373[0m, in [35mmain[0m
    json_out["return_val"] = [31mhook[0m[1;31m(**hook_input["kwargs"])[0m
                             [31m~~~~[0m[1;31m^^^^^^^^^^^^^^^^^^^^^^^^[0m
  File [35m"/nix/store/zqsnrcfic77hc6v3hzycb7bl6qfp0fwv-python3.14-pyproject-hooks-1.2.0/lib/python3.14/site-packages/pyproject_hooks/_in_process/_in_process.py"[0m, line [35m280[0m, in [35mbuild_wheel[0m
    return [31m_build_backend().build_wheel[0m[1;31m([0m
           [31m~~~~~~~~~~~~~~~~~~~~~~~~~~~~[0m[1;31m^[0m
        [1;31mwheel_directory, config_settings, metadata_directory[0m
        [1;31m^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^[0m
    [1;31m)[0m
    [1;31m^[0m
  File [35m"/nix/store/fkfl68z8s63y73y66398j7jrzvqdsddp-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/build_meta.py"[0m, line [35m438[0m, in [35mbuild_wheel[0m
    return _build(['bdist_wheel'])
  File [35m"/nix/store/fkfl68z8s63y73y66398j7jrzvqdsddp-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/build_meta.py"[0m, line [35m429[0m, in [35m_build[0m
    return [31mself._build_with_temp_dir[0m[1;31m([0m
           [31m~~~~~~~~~~~~~~~~~~~~~~~~~[0m[1;31m^[0m
        [1;31mcmd,[0m
        [1;31m^^^^[0m
    ...<3 lines>...
        [1;31mself._arbitrary_args(config_settings),[0m
        [1;31m^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^[0m
    [1;31m)[0m
    [1;31m^[0m
  File [35m"/nix/store/fkfl68z8s63y73y66398j7jrzvqdsddp-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/build_meta.py"[0m, line [35m410[0m, in [35m_build_with_temp_dir[0m
    [31mself.run_setup[0m[1;31m()[0m
    [31m~~~~~~~~~~~~~~[0m[1;31m^^[0m
  File [35m"/nix/store/fkfl68z8s63y73y66398j7jrzvqdsddp-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/build_meta.py"[0m, line [35m317[0m, in [35mrun_setup[0m
    [31mexec[0m[1;31m(code, locals())[0m
    [31m~~~~[0m[1;31m^^^^^^^^^^^^^^^^[0m
  File [35m"<string>"[0m, line [35m97[0m, in [35m<module>[0m
  File [35m"/nix/store/fkfl68z8s63y73y66398j7jrzvqdsddp-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/__init__.py"[0m, line [35m117[0m, in [35msetup[0m
    return [31mdistutils.core.setup[0m[1;31m(**attrs)[0m  # type: ignore[return-value]
           [31m~~~~~~~~~~~~~~~~~~~~[0m[1;31m^^^^^^^^^[0m
  File [35m"/nix/store/fkfl68z8s63y73y66398j7jrzvqdsddp-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/_distutils/core.py"[0m, line [35m186[0m, in [35msetup[0m
    return run_commands(dist)
  File [35m"/nix/store/fkfl68z8s63y73y66398j7jrzvqdsddp-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/_distutils/core.py"[0m, line [35m202[0m, in [35mrun_commands[0m
    [31mdist.run_commands[0m[1;31m()[0m
    [31m~~~~~~~~~~~~~~~~~[0m[1;31m^^[0m
  File [35m"/nix/store/fkfl68z8s63y73y66398j7jrzvqdsddp-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/_distutils/dist.py"[0m, line [35m1001[0m, in [35mrun_commands[0m
    [31mself.run_command[0m[1;31m(cmd)[0m
    [31m~~~~~~~~~~~~~~~~[0m[1;31m^^^^^[0m
  File [35m"/nix/store/fkfl68z8s63y73y66398j7jrzvqdsddp-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/dist.py"[0m, line [35m1107[0m, in [35mrun_command[0m
    [31msuper().run_command[0m[1;31m(command)[0m
    [31m~~~~~~~~~~~~~~~~~~~[0m[1;31m^^^^^^^^^[0m
  File [35m"/nix/store/fkfl68z8s63y73y66398j7jrzvqdsddp-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/_distutils/dist.py"[0m, line [35m1020[0m, in [35mrun_command[0m
    [31mcmd_obj.run[0m[1;31m()[0m
    [31m~~~~~~~~~~~[0m[1;31m^^[0m
  File [35m"/nix/store/fkfl68z8s63y73y66398j7jrzvqdsddp-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/command/bdist_wheel.py"[0m, line [35m370[0m, in [35mrun[0m
    [31mself.run_command[0m[1;31m("build")[0m
    [31m~~~~~~~~~~~~~~~~[0m[1;31m^^^^^^^^^[0m
  File [35m"/nix/store/fkfl68z8s63y73y66398j7jrzvqdsddp-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/_distutils/cmd.py"[0m, line [35m341[0m, in [35mrun_command[0m
    [31mself.distribution.run_command[0m[1;31m(command)[0m
    [31m~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[0m[1;31m^^^^^^^^^[0m
  File [35m"/nix/store/fkfl68z8s63y73y66398j7jrzvqdsddp-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/dist.py"[0m, line [35m1107[0m, in [35mrun_command[0m
    [31msuper().run_command[0m[1;31m(command)[0m
    [31m~~~~~~~~~~~~~~~~~~~[0m[1;31m^^^^^^^^^[0m
  File [35m"/nix/store/fkfl68z8s63y73y66398j7jrzvqdsddp-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/_distutils/dist.py"[0m, line [35m1020[0m, in [35mrun_command[0m
    [31mcmd_obj.run[0m[1;31m()[0m
    [31m~~~~~~~~~~~[0m[1;31m^^[0m
  File [35m"/nix/store/fkfl68z8s63y73y66398j7jrzvqdsddp-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/_distutils/command/build.py"[0m, line [35m135[0m, in [35mrun[0m
    [31mself.run_command[0m[1;31m(cmd_name)[0m
    [31m~~~~~~~~~~~~~~~~[0m[1;31m^^^^^^^^^^[0m
  File [35m"/nix/store/fkfl68z8s63y73y66398j7jrzvqdsddp-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/_distutils/cmd.py"[0m, line [35m341[0m, in [35mrun_command[0m
    [31mself.distribution.run_command[0m[1;31m(command)[0m
    [31m~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[0m[1;31m^^^^^^^^^[0m
  File [35m"/nix/store/fkfl68z8s63y73y66398j7jrzvqdsddp-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/dist.py"[0m, line [35m1107[0m, in [35mrun_command[0m
    [31msuper().run_command[0m[1;31m(command)[0m
    [31m~~~~~~~~~~~~~~~~~~~[0m[1;31m^^^^^^^^^[0m
  File [35m"/nix/store/fkfl68z8s63y73y66398j7jrzvqdsddp-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/_distutils/dist.py"[0m, line [35m1020[0m, in [35mrun_command[0m
    [31mcmd_obj.run[0m[1;31m()[0m
    [31m~~~~~~~~~~~[0m[1;31m^^[0m
  File [35m"<string>"[0m, line [35m79[0m, in [35mrun[0m
[1;35mTypeError[0m: [35mcopy_file() got an unexpected keyword argument 'dry_run'[0m

[93mTIP[0m pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
[91mERROR[0m Backend subprocess exited when trying to invoke build_wheel
```
### Additional context

_No response_

### System metadata

$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.5, NixOS, 26.11 (Zokor), 26.11.20260801.148bab9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/ldqaxlczf8d9jjka9zfwrjabdgw99snw-source`

### Notify maintainers

@GaetanLepage @Prince213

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
GitHub: https://github.com/NixOS/nixpkgs/issues/550403
