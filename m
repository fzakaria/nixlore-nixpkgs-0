From: "Gigahawk" <Gigahawk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Thu, 24 Jul 2025 01:30:13 +0000
Message-ID: <426401.c3111651085@nixpkgs.nixlore.dev>
In-Reply-To: <426401@nixpkgs.nixlore.dev>
References: <426401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426401#issuecomment-3111651085
X-GitHub-Login: Gigahawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still having issues with building even after reverting https://github.com/NixOS/nixpkgs/commit/5240499fb672c5f7e25cd84bff780062cb3cf75a and cherry-picking https://github.com/NixOS/nixpkgs/pull/427905

Getting some weird compiler segfault
```
arrow-cpp> [585/845] Building CXX object src/arrow/util/CMakeFiles/arrow-bit-utility-test.dir/bit_util_test.cc.o
arrow-cpp> FAILED: src/arrow/util/CMakeFiles/arrow-bit-utility-test.dir/bit_util_test.cc.o 
arrow-cpp> /nix/store/7nlf5v84s4p2yhx327j8495yik60qnzh-gcc-wrapper-14.3.0/bin/g++ -DARROW_EXTRA_ERROR_CONTEXT -DARROW_HAVE_RUNTIME_AVX2 -DARROW_HAVE_RUNTIME_AVX512 -DARROW_HAVE_RUNTIME_BMI2 -DARROW_HAVE_RUNTIME_SSE4_2 -DARROW_HAVE_SSE4_2 -DARROW_WITH_TIMING_TESTS -DGTEST_LINKED_AS_SHARED_LIBRARY=1 -I/build/source/cpp/build/src -I/build/source/cpp/src -I/build/source/cpp/src/generated -isystem /build/source/cpp/thirdparty/flatbuffers/include -Wno-noexcept-type -Wno-self-move  -fdiagnostics-color=always  -Wall -fno-semantic-interposition -msse4.2  -O3 -DNDEBUG -O2 -ftree-vectorize  -std=c++17 -fPIE -MD -MT src/arrow/util/CMakeFiles/arrow-bit-utility-test.dir/bit_util_test.cc.o -MF src/arrow/util/CMakeFiles/arrow-bit-utility-test.dir/bit_util_test.cc.o.d -o src/arrow/util/CMakeFiles/arrow-bit-utility-test.dir/bit_util_test.cc.o -c /build/source/cpp/src/arrow/util/bit_util_test.cc
arrow-cpp> during GIMPLE pass: ehcleanup
arrow-cpp> /build/source/cpp/src/arrow/util/bit_util_test.cc: In member function 'virtual void arrow::FirstTimeBitmapWriter_AppendWordOffsetOverwritesCorrectBitsOnExistingByte_Test::TestBody()':
arrow-cpp> /build/source/cpp/src/arrow/util/bit_util_test.cc:2369:1: internal compiler error: Segmentation fault
arrow-cpp>  2369 | }  // namespace arrow
arrow-cpp>       | ^
arrow-cpp> 0x21b24aa diagnostic_impl(rich_location*, diagnostic_metadata const*, int, char const*, __va_list_tag (*) [1], diagnostic_t)
arrow-cpp>      ???:0
arrow-cpp> 0x21b2ca2 internal_error(char const*, ...)
arrow-cpp>      ???:0
arrow-cpp> 0xfb5247 crash_signal(int)
arrow-cpp>      ???:0
arrow-cpp> g++: internal compiler error: Segmentation fault signal terminated program cc1plus
arrow-cpp> Please submit a full bug report, with preprocessed source (by using -freport-bug).
arrow-cpp> See <https://gcc.gnu.org/bugs/> for instructions.
arrow-cpp> [586/845] Building CXX object src/arrow/util/CMakeFiles/arrow-threading-utility-test.dir/counting_semaphore_test.cc.o
arrow-cpp> [587/845] Building CXX object src/arrow/util/CMakeFiles/arrow-async-utility-test.dir/async_util_test.cc.o
arrow-cpp> [588/845] Building CXX object src/arrow/util/CMakeFiles/arrow-async-utility-test.dir/async_generator_test.cc.o
arrow-cpp> FAILED: src/arrow/util/CMakeFiles/arrow-async-utility-test.dir/async_generator_test.cc.o 
arrow-cpp> /nix/store/7nlf5v84s4p2yhx327j8495yik60qnzh-gcc-wrapper-14.3.0/bin/g++ -DARROW_EXTRA_ERROR_CONTEXT -DARROW_HAVE_RUNTIME_AVX2 -DARROW_HAVE_RUNTIME_AVX512 -DARROW_HAVE_RUNTIME_BMI2 -DARROW_HAVE_RUNTIME_SSE4_2 -DARROW_HAVE_SSE4_2 -DARROW_WITH_TIMING_TESTS -DGTEST_LINKED_AS_SHARED_LIBRARY=1 -I/build/source/cpp/build/src -I/build/source/cpp/src -I/build/source/cpp/src/generated -isystem /build/source/cpp/thirdparty/flatbuffers/include -Wno-noexcept-type -Wno-self-move  -fdiagnostics-color=always  -Wall -fno-semantic-interposition -msse4.2  -O3 -DNDEBUG -O2 -ftree-vectorize  -std=c++17 -fPIE -MD -MT src/arrow/util/CMakeFiles/arrow-async-utility-test.dir/async_generator_test.cc.o -MF src/arrow/util/CMakeFiles/arrow-async-utility-test.dir/async_generator_test.cc.o.d -o src/arrow/util/CMakeFiles/arrow-async-utility-test.dir/async_generator_test.cc.o -c /build/source/cpp/src/arrow/util/async_generator_test.cc
arrow-cpp> during GIMPLE pass: fixup_cfg
arrow-cpp> /build/source/cpp/src/arrow/util/async_generator_test.cc: In member function 'virtual void arrow::MergedGeneratorTestFixture_MergedInnerFail_Test::TestBody()':
arrow-cpp> /build/source/cpp/src/arrow/util/async_generator_test.cc:1965:1: internal compiler error: Segmentation fault
arrow-cpp>  1965 | }  // namespace arrow
arrow-cpp>       | ^
arrow-cpp> 0x21b24aa diagnostic_impl(rich_location*, diagnostic_metadata const*, int, char const*, __va_list_tag (*) [1], diagnostic_t)
arrow-cpp>      ???:0
arrow-cpp> 0x21b2ca2 internal_error(char const*, ...)
arrow-cpp>      ???:0
arrow-cpp> 0xfb5247 crash_signal(int)
arrow-cpp>      ???:0
arrow-cpp> g++: internal compiler error: Segmentation fault signal terminated program cc1plus
arrow-cpp> Please submit a full bug report, with preprocessed source (by using -freport-bug).
arrow-cpp> See <https://gcc.gnu.org/bugs/> for instructions.
arrow-cpp> [589/845] Building CXX object src/arrow/util/CMakeFiles/arrow-utility-test.dir/decimal_test.cc.o
arrow-cpp> [590/845] Building CXX object src/arrow/util/CMakeFiles/arrow-bit-utility-test.dir/rle_encoding_test.cc.o
arrow-cpp> [591/845] Building CXX object src/arrow/util/CMakeFiles/arrow-threading-utility-test.dir/task_group_test.cc.o
arrow-cpp> [592/845] Building CXX object src/arrow/util/CMakeFiles/arrow-threading-utility-test.dir/future_test.cc.o
arrow-cpp> [593/845] Building CXX object src/arrow/compute/kernels/CMakeFiles/arrow-compute-scalar-if-else-test.dir/scalar_if_else_test.cc.o
arrow-cpp> [594/845] Building CXX object src/arrow/util/CMakeFiles/arrow-utility-test.dir/small_vector_test.cc.o
arrow-cpp> [595/845] Building CXX object src/arrow/compute/kernels/CMakeFiles/arrow-compute-vector-test.dir/vector_replace_test.cc.o
arrow-cpp> [596/845] Building CXX object src/arrow/compute/kernels/CMakeFiles/arrow-compute-aggregate-test.dir/aggregate_test.cc.o
arrow-cpp> ninja: build stopped: subcommand failed.
```
