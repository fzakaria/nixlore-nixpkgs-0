From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] apache-orc: 2.1.2 -> 2.2.1, arrow-cpp: 20.0.0 -> 22.0.0
Date: Sat, 15 Nov 2025 16:12:13 +0000
Message-ID: <461569.c3536633798@nixpkgs.nixlore.dev>
In-Reply-To: <461569@nixpkgs.nixlore.dev>
References: <461569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461569#issuecomment-3536633798
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> pyarrow fails to build
> 
> ```
> pyarrow> running build_ext
> pyarrow> creating /build/source/python/build/temp.linux-x86_64-cpython-313
> pyarrow> -- Running cmake for PyArrow
> pyarrow> cmake -DCMAKE_INSTALL_RPATH=/nix/store/8nwjzchacxzqaqgcsmjp95rarzp2pzly-arrow-cpp-22.0.0/lib -DCMAKE_INSTALL_PREFIX=/build/source/python/build/lib.linux-x86_64-cpython-313/pyarrow -DPYTHON_EXECUTABLE=/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python3.13 -DPython3_EXECUTABLE=/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python3.13 -DPYARROW_CXXFLAGS= -DPYARROW_BUNDLE_ARROW_CPP=off -DPYARROW_BUNDLE_CYTHON_CPP=off -DPYARROW_GENERATE_COVERAGE=off -DCMAKE_BUILD_TYPE=release /build/source/python
> pyarrow> -- The C compiler identification is GNU 14.3.0
> pyarrow> -- The CXX compiler identification is GNU 14.3.0
> pyarrow> -- Detecting C compiler ABI info
> pyarrow> -- Detecting C compiler ABI info - done
> pyarrow> -- Check for working C compiler: /nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/gcc - skipped
> pyarrow> -- Detecting C compile features
> pyarrow> -- Detecting C compile features - done
> pyarrow> -- Detecting CXX compiler ABI info
> pyarrow> -- Detecting CXX compiler ABI info - done
> pyarrow> -- Check for working CXX compiler: /nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/g++ - skipped
> pyarrow> -- Detecting CXX compile features
> pyarrow> -- Detecting CXX compile features - done
> pyarrow> -- System processor: x86_64
> pyarrow> -- Performing Test CXX_SUPPORTS_SSE4_2
> pyarrow> -- Performing Test CXX_SUPPORTS_SSE4_2 - Success
> pyarrow> -- Performing Test CXX_SUPPORTS_AVX2
> pyarrow> -- Performing Test CXX_SUPPORTS_AVX2 - Success
> pyarrow> -- Performing Test CXX_SUPPORTS_AVX512
> pyarrow> -- Performing Test CXX_SUPPORTS_AVX512 - Success
> pyarrow> -- Arrow build warning level: PRODUCTION
> pyarrow> -- Using ld linker
> pyarrow> -- Build Type: release
> pyarrow> -- CMAKE_C_FLAGS:  -Wall -fno-semantic-interposition -msse4.2  -fdiagnostics-color=always  -fno-omit-frame-pointer -Wno-unused-variable -Wno-maybe-uninitialized
> pyarrow> -- CMAKE_CXX_FLAGS:  -Wno-noexcept-type -Wno-self-move  -Wall -fno-semantic-interposition -msse4.2  -fdiagnostics-color=always  -fno-omit-frame-pointer -Wno-unused-variable -Wno-maybe-uninitialized
> pyarrow> -- Generator: Unix Makefiles
> pyarrow> -- Build output directory: /build/source/python/build/temp.linux-x86_64-cpython-313/release
> pyarrow> -- Found Python3: /nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python3.13 (found version "3.13.9") found components: Interpreter Development.Module NumPy
> pyarrow> -- Found Python3Alt: /nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python3.13
> pyarrow> -- Found NumPy version: 2.3.4
> pyarrow> -- NumPy include dir: /nix/store/qbljpi28kpxkjaibg0avqqn6adqcg744-python3.13-numpy-2.3.4/lib/python3.13/site-packages/numpy/_core/include
> pyarrow> -- Found Cython version: 3.1.4
> pyarrow> -- Performing Test CMAKE_HAVE_LIBC_PTHREAD
> pyarrow> -- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
> pyarrow> -- Found Threads: TRUE
> pyarrow> CMake Warning at /nix/store/8nwjzchacxzqaqgcsmjp95rarzp2pzly-arrow-cpp-22.0.0/lib/cmake/Arrow/FindSnappyAlt.cmake:41 (find_package):
> pyarrow>   By not providing "FindSnappy.cmake" in CMAKE_MODULE_PATH this project has
> pyarrow>   asked CMake to find a package configuration file provided by "Snappy", but
> pyarrow>   CMake did not find one.
> pyarrow> 
> pyarrow>   Could not find a package configuration file provided by "Snappy" with any
> pyarrow>   of the following names:
> pyarrow> 
> pyarrow>     SnappyConfig.cmake
> pyarrow>     snappy-config.cmake
> pyarrow> 
> pyarrow>   Add the installation prefix of "Snappy" to CMAKE_PREFIX_PATH or set
> pyarrow>   "Snappy_DIR" to a directory containing one of the above files.  If "Snappy"
> pyarrow>   provides a separate development package or SDK, be sure it has been
> pyarrow>   installed.
> pyarrow> Call Stack (most recent call first):
> pyarrow>   /nix/store/w9jm660dykns6hzrdhxmqfywnc9ail8g-cmake-4.1.2/share/cmake-4.1/Modules/CMakeFindDependencyMacro.cmake:78 (find_package)
> pyarrow>   /nix/store/8nwjzchacxzqaqgcsmjp95rarzp2pzly-arrow-cpp-22.0.0/lib/cmake/Arrow/ArrowConfig.cmake:101 (find_dependency)
> pyarrow>   /nix/store/8nwjzchacxzqaqgcsmjp95rarzp2pzly-arrow-cpp-22.0.0/lib/cmake/Arrow/ArrowConfig.cmake:124 (arrow_find_dependencies)
> pyarrow>   CMakeLists.txt:289 (find_package)
> pyarrow> 
> pyarrow> 
> pyarrow> CMake Error at /nix/store/w9jm660dykns6hzrdhxmqfywnc9ail8g-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:227 (message):
> pyarrow>   Could NOT find SnappyAlt (missing: Snappy_LIB Snappy_INCLUDE_DIR)
> pyarrow> Call Stack (most recent call first):
> pyarrow>   /nix/store/w9jm660dykns6hzrdhxmqfywnc9ail8g-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:591 (_FPHSA_FAILURE_MESSAGE)
> pyarrow>   /nix/store/8nwjzchacxzqaqgcsmjp95rarzp2pzly-arrow-cpp-22.0.0/lib/cmake/Arrow/FindSnappyAlt.cmake:105 (find_package_handle_standard_args)
> pyarrow>   /nix/store/w9jm660dykns6hzrdhxmqfywnc9ail8g-cmake-4.1.2/share/cmake-4.1/Modules/CMakeFindDependencyMacro.cmake:78 (find_package)
> pyarrow>   /nix/store/8nwjzchacxzqaqgcsmjp95rarzp2pzly-arrow-cpp-22.0.0/lib/cmake/Arrow/ArrowConfig.cmake:101 (find_dependency)
> pyarrow>   /nix/store/8nwjzchacxzqaqgcsmjp95rarzp2pzly-arrow-cpp-22.0.0/lib/cmake/Arrow/ArrowConfig.cmake:124 (arrow_find_dependencies)
> pyarrow>   CMakeLists.txt:289 (find_package)
> pyarrow> 
> pyarrow> 
> pyarrow> -- Configuring incomplete, errors occurred!
> pyarrow> error: command '/nix/store/w9jm660dykns6hzrdhxmqfywnc9ail8g-cmake-4.1.2/bin/cmake' failed with exit code 1
> pyarrow> 
> pyarrow> ERROR Backend subprocess exited when trying to invoke build_wheel
> ```

I started an attempt [here](https://github.com/GaetanLepage/nixpkgs/commit/20b730a0979081588ebc81a34f74491552a96652), but did not manage to have it built...
