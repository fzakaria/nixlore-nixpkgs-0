From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: folly (aarch64-linux)
Date: Sat, 14 Feb 2026 18:13:29 +0000
Message-ID: <490460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490460
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

At nixpkgs master (dd52ca92b46ba8555bdef53f5e2ff47c55054ba4), on `aarch64-linux`, run `nix-build -A folly`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/321272915/nixlog/1

### Relevant log output
```console
[1196/1334] Linking CXX executable memcpy_benchmark
FAILED: [code=1] memcpy_benchmark 
: && /nix/store/2l6z5aiys7mpsacdm1ikiafijr30g2fg-gcc-wrapper-15.2.0/bin/g++ -O3 -DNDEBUG -g -Wall -Wextra -O3 -Wl,--dependency-file=CMakeFiles/memcpy_benchmark.dir/link.d CMakeFiles/memcpy_benchmark.dir/folly/test/MemcpyBenchmark.cpp.o -o memcpy_benchmark  -Wl,-rpath,/build/source/build  libfolly_test_support.so  folly/libfollybenchmark.a  folly/libfolly_benchmark_util.a  folly/portability/libfolly_portability_gflags.a  folly/detail/libfolly_detail_perf_scoped.a  folly/system/libfolly_system_pid.a  folly/system/libfolly_system_at_fork.a  folly/portability/libfolly_portability_pthread.a  folly/portability/libfolly_portability_sched.a  folly/synchronization/libfolly_synchronization_sanitize_thread.a  folly/testing/libfolly_testing_test_util.a  folly/io/libfolly_io_fs_util.a  folly/ext/libfolly_ext_test_ext.a  folly/libfolly_file.a  folly/libfolly_exception_wrapper.a  folly/libfolly_file_util.a  folly/portability/libfolly_portability_sys_uio.a  folly/portability/libfolly_portability_unistd.a  folly/portability/libfolly_portability_stdlib.a  folly/portability/libfolly_portability_fcntl.a  folly/portability/libfolly_portability_sockets.a  folly/net/libfolly_net_net_ops.a  folly/portability/libfolly_portability_time.a  folly/net/detail/libfolly_net_detail_socket_file_descriptor_map.a  folly/portability/libfolly_portability_sys_file.a  folly/portability/libfolly_portability_sys_stat.a  folly/json/libfolly_json_dynamic.a  folly/container/detail/libfolly_container_detail_f14_hash_detail.a  folly/libfolly_format.a  folly/json/libfolly_json_json_pointer.a  folly/libfolly_unicode.a  folly/libfolly_string.a  folly/libfolly_scope_guard.a  folly/lang/libfolly_lang_uncaught_exceptions.a  folly/libfolly_conv.a  folly/detail/libfolly_detail_simple_simd_string_utils.a  folly/detail/libfolly_detail_range_simd.a  folly/detail/libfolly_detail_range_sse42.a  folly/detail/libfolly_detail_sse.a  folly/external/nvidia/detail/libfolly_external_nvidia_detail_range_sve2.a  folly/detail/libfolly_detail_range_common.a  folly/libfolly_exception_string.a  folly/libfolly_demangle.a  folly/hash/libfolly_hash_spooky_hash_v2.a  folly/lang/libfolly_lang_c_string.a  folly/hash/libfolly_hash_spooky_hash_v1.a  folly/memory/libfolly_memory_malloc.a  folly/lang/libfolly_lang_exception.a  folly/lang/libfolly_lang_safe_assert.a  folly/detail/libfolly_detail_file_util_detail.a  folly/lang/libfolly_lang_to_ascii.a  folly/portability/libfolly_portability_builtins.a  folly/portability/libfolly_portability_malloc.a  folly/memory/detail/libfolly_memory_detail_malloc_impl.a  libfolly.so.0.58.0-dev  /nix/store/25v29drqc2y9r1kh5ks2zvpc4rkiz6d9-fmt-12.1.0/lib/libfmt.so.12.1.0  /nix/store/3h7qnh3w7lcajz80fprwvp503cmlafh7-boost-1.87.0/lib/libboost_context.so.1.87.0  /nix/store/3h7qnh3w7lcajz80fprwvp503cmlafh7-boost-1.87.0/lib/libboost_filesystem.so.1.87.0  /nix/store/3h7qnh3w7lcajz80fprwvp503cmlafh7-boost-1.87.0/lib/libboost_atomic.so.1.87.0  /nix/store/3h7qnh3w7lcajz80fprwvp503cmlafh7-boost-1.87.0/lib/libboost_system.so.1.87.0  /nix/store/3h7qnh3w7lcajz80fprwvp503cmlafh7-boost-1.87.0/lib/libboost_program_options.so.1.87.0  /nix/store/3h7qnh3w7lcajz80fprwvp503cmlafh7-boost-1.87.0/lib/libboost_regex.so.1.87.0  /nix/store/3h7qnh3w7lcajz80fprwvp503cmlafh7-boost-1.87.0/lib/libboost_thread.so.1.87.0  /nix/store/f7w733vmkxkih3lryzz8gpidnhw233vq-double-conversion-3.3.1/lib/libdouble-conversion.so  /nix/store/cgqps272sricy64smnd164a0g8ahh26a-gflags-2.2.2/lib/libgflags.so.2.2.2  /nix/store/fsik19n521vj3ha133i73cjn5m21dvy3-glog-0.7.1/lib/libglog.so.0.7.1  /nix/store/cgqps272sricy64smnd164a0g8ahh26a-gflags-2.2.2/lib/libgflags.so.2.2.2  /nix/store/b2cxrvfspb2p65s2hgvxfjqrjvl0sv6s-libevent-2.1.12/lib/libevent.so  /nix/store/dmd0z39kxj3bgp9gppvp8535hd1slajq-zlib-1.3.1/lib/libz.so  /nix/store/hw4x8wh7fpipsqc96icii9s3pvndxc1v-openssl-3.6.0/lib/libssl.so  /nix/store/hw4x8wh7fpipsqc96icii9s3pvndxc1v-openssl-3.6.0/lib/libcrypto.so  /nix/store/210hmbyxa134a1kndsb7g5fvclhsgcvl-xz-5.8.2/lib/liblzma.so  /nix/store/dbfck4z42w11wq06w68bcm47sh6kc0dd-lz4-1.10.0-lib/lib/liblz4.so  /nix/store/4jnrsvmqinp7wj6h4mivypddg74nrr12-zstd-1.5.7/lib/libzstd.so  /nix/store/w4ra9l6hhn0h8dbmk8n01677a2z6j2kj-libiberty-15.2.0/lib/libiberty.a  -ldl  /nix/store/i19mrl5bjnxdkdyrh6gyyyyry7pprjnw-libunwind-1.8.3/lib/libunwind.so  /nix/store/hqxxawq4rj7yxyxsvw6kjvx4mhdbny0k-gtest-1.17.0/lib/libgmock_main.so.1.17.0  /nix/store/hqxxawq4rj7yxyxsvw6kjvx4mhdbny0k-gtest-1.17.0/lib/libgmock.so.1.17.0  /nix/store/hqxxawq4rj7yxyxsvw6kjvx4mhdbny0k-gtest-1.17.0/lib/libgtest.so.1.17.0 && :
/nix/store/nki6kv8c7ljlcgvihm7xnwrqi8i49cvn-binutils-2.44/bin/ld: CMakeFiles/memcpy_benchmark.dir/folly/test/MemcpyBenchmark.cpp.o: in function `std::_Function_handler<folly::detail::TimeIterData (unsigned int), folly::detail::BenchmarkingState<std::chrono::_V2::system_clock>::addBenchmark<follyBenchmarkUnused61::{lambda(unsigned int)#1}&>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, follyBenchmarkUnused61::{lambda(unsigned int)#1}&)::{lambda(unsigned int)#1}>::_M_invoke(std::_Any_data const&, unsigned int&&)':
/build/source/folly/test/MemcpyBenchmark.cpp:154:(.text+0x3328): undefined reference to `__folly_memcpy'
/nix/store/nki6kv8c7ljlcgvihm7xnwrqi8i49cvn-binutils-2.44/bin/ld: CMakeFiles/memcpy_benchmark.dir/folly/test/MemcpyBenchmark.cpp.o: in function `bench_8192_to_32768_COLD_folly':
/build/source/folly/test/MemcpyBenchmark.cpp:154:(.text+0x332c): undefined reference to `__folly_memcpy'
/nix/store/nki6kv8c7ljlcgvihm7xnwrqi8i49cvn-binutils-2.44/bin/ld: CMakeFiles/memcpy_benchmark.dir/folly/test/MemcpyBenchmark.cpp.o: in function `std::_Function_handler<folly::detail::TimeIterData (unsigned int), folly::detail::BenchmarkingState<std::chrono::_V2::system_clock>::addBenchmark<follyBenchmarkUnused59::{lambda(unsigned int)#1}&>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, follyBenchmarkUnused59::{lambda(unsigned int)#1}&)::{lambda(unsigned int)#1}>::_M_invoke(std::_Any_data const&, unsigned int&&)':
/build/source/folly/test/MemcpyBenchmark.cpp:153:(.text+0x34a8): undefined reference to `__folly_memcpy'
/nix/store/nki6kv8c7ljlcgvihm7xnwrqi8i49cvn-binutils-2.44/bin/ld: CMakeFiles/memcpy_benchmark.dir/folly/test/MemcpyBenchmark.cpp.o: in function `bench_1024_to_8192_COLD_folly':
/build/source/folly/test/MemcpyBenchmark.cpp:153:(.text+0x34ac): undefined reference to `__folly_memcpy'
/nix/store/nki6kv8c7ljlcgvihm7xnwrqi8i49cvn-binutils-2.44/bin/ld: CMakeFiles/memcpy_benchmark.dir/folly/test/MemcpyBenchmark.cpp.o: in function `std::_Function_handler<folly::detail::TimeIterData (unsigned int), folly::detail::BenchmarkingState<std::chrono::_V2::system_clock>::addBenchmark<follyBenchmarkUnused57::{lambda(unsigned int)#1}&>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, follyBenchmarkUnused57::{lambda(unsigned int)#1}&)::{lambda(unsigned int)#1}>::_M_invoke(std::_Any_data const&, unsigned int&&)':
/build/source/folly/test/MemcpyBenchmark.cpp:152:(.text+0x3628): undefined reference to `__folly_memcpy'
/nix/store/nki6kv8c7ljlcgvihm7xnwrqi8i49cvn-binutils-2.44/bin/ld: CMakeFiles/memcpy_benchmark.dir/folly/test/MemcpyBenchmark.cpp.o:/build/source/folly/test/MemcpyBenchmark.cpp:152: more undefined references to `__folly_memcpy' follow
collect2: error: ld returned 1 exit status
[1197/1334] Linking CXX executable memcpy_test
FAILED: [code=1] memcpy_test 
: && /nix/store/2l6z5aiys7mpsacdm1ikiafijr30g2fg-gcc-wrapper-15.2.0/bin/g++ -O3 -DNDEBUG -g -Wall -Wextra -O3 -Wl,--dependency-file=CMakeFiles/memcpy_test.dir/link.d CMakeFiles/memcpy_test.dir/folly/test/MemcpyTest.cpp.o -o memcpy_test  -Wl,-rpath,/build/source/build  libfolly_test_support.so  folly/libfollybenchmark.a  folly/libfolly_benchmark_util.a  folly/portability/libfolly_portability_gflags.a  folly/detail/libfolly_detail_perf_scoped.a  folly/system/libfolly_system_pid.a  folly/system/libfolly_system_at_fork.a  folly/portability/libfolly_portability_pthread.a  folly/portability/libfolly_portability_sched.a  folly/synchronization/libfolly_synchronization_sanitize_thread.a  folly/testing/libfolly_testing_test_util.a  folly/io/libfolly_io_fs_util.a  folly/ext/libfolly_ext_test_ext.a  folly/libfolly_file.a  folly/libfolly_exception_wrapper.a  folly/libfolly_file_util.a  folly/portability/libfolly_portability_sys_uio.a  folly/portability/libfolly_portability_unistd.a  folly/portability/libfolly_portability_stdlib.a  folly/portability/libfolly_portability_fcntl.a  folly/portability/libfolly_portability_sockets.a  folly/net/libfolly_net_net_ops.a  folly/portability/libfolly_portability_time.a  folly/net/detail/libfolly_net_detail_socket_file_descriptor_map.a  folly/portability/libfolly_portability_sys_file.a  folly/portability/libfolly_portability_sys_stat.a  folly/json/libfolly_json_dynamic.a  folly/container/detail/libfolly_container_detail_f14_hash_detail.a  folly/libfolly_format.a  folly/json/libfolly_json_json_pointer.a  folly/libfolly_unicode.a  folly/libfolly_string.a  folly/libfolly_scope_guard.a  folly/lang/libfolly_lang_uncaught_exceptions.a  folly/libfolly_conv.a  folly/detail/libfolly_detail_simple_simd_string_utils.a  folly/detail/libfolly_detail_range_simd.a  folly/detail/libfolly_detail_range_sse42.a  folly/detail/libfolly_detail_sse.a  folly/external/nvidia/detail/libfolly_external_nvidia_detail_range_sve2.a  folly/detail/libfolly_detail_range_common.a  folly/libfolly_exception_string.a  folly/libfolly_demangle.a  folly/hash/libfolly_hash_spooky_hash_v2.a  folly/lang/libfolly_lang_c_string.a  folly/hash/libfolly_hash_spooky_hash_v1.a  folly/memory/libfolly_memory_malloc.a  folly/lang/libfolly_lang_exception.a  folly/lang/libfolly_lang_safe_assert.a  folly/detail/libfolly_detail_file_util_detail.a  folly/lang/libfolly_lang_to_ascii.a  folly/portability/libfolly_portability_builtins.a  folly/portability/libfolly_portability_malloc.a  folly/memory/detail/libfolly_memory_detail_malloc_impl.a  libfolly.so.0.58.0-dev  /nix/store/25v29drqc2y9r1kh5ks2zvpc4rkiz6d9-fmt-12.1.0/lib/libfmt.so.12.1.0  /nix/store/3h7qnh3w7lcajz80fprwvp503cmlafh7-boost-1.87.0/lib/libboost_context.so.1.87.0  /nix/store/3h7qnh3w7lcajz80fprwvp503cmlafh7-boost-1.87.0/lib/libboost_filesystem.so.1.87.0  /nix/store/3h7qnh3w7lcajz80fprwvp503cmlafh7-boost-1.87.0/lib/libboost_atomic.so.1.87.0  /nix/store/3h7qnh3w7lcajz80fprwvp503cmlafh7-boost-1.87.0/lib/libboost_system.so.1.87.0  /nix/store/3h7qnh3w7lcajz80fprwvp503cmlafh7-boost-1.87.0/lib/libboost_program_options.so.1.87.0  /nix/store/3h7qnh3w7lcajz80fprwvp503cmlafh7-boost-1.87.0/lib/libboost_regex.so.1.87.0  /nix/store/3h7qnh3w7lcajz80fprwvp503cmlafh7-boost-1.87.0/lib/libboost_thread.so.1.87.0  /nix/store/f7w733vmkxkih3lryzz8gpidnhw233vq-double-conversion-3.3.1/lib/libdouble-conversion.so  /nix/store/cgqps272sricy64smnd164a0g8ahh26a-gflags-2.2.2/lib/libgflags.so.2.2.2  /nix/store/fsik19n521vj3ha133i73cjn5m21dvy3-glog-0.7.1/lib/libglog.so.0.7.1  /nix/store/cgqps272sricy64smnd164a0g8ahh26a-gflags-2.2.2/lib/libgflags.so.2.2.2  /nix/store/b2cxrvfspb2p65s2hgvxfjqrjvl0sv6s-libevent-2.1.12/lib/libevent.so  /nix/store/dmd0z39kxj3bgp9gppvp8535hd1slajq-zlib-1.3.1/lib/libz.so  /nix/store/hw4x8wh7fpipsqc96icii9s3pvndxc1v-openssl-3.6.0/lib/libssl.so  /nix/store/hw4x8wh7fpipsqc96icii9s3pvndxc1v-openssl-3.6.0/lib/libcrypto.so  /nix/store/210hmbyxa134a1kndsb7g5fvclhsgcvl-xz-5.8.2/lib/liblzma.so  /nix/store/dbfck4z42w11wq06w68bcm47sh6kc0dd-lz4-1.10.0-lib/lib/liblz4.so  /nix/store/4jnrsvmqinp7wj6h4mivypddg74nrr12-zstd-1.5.7/lib/libzstd.so  /nix/store/w4ra9l6hhn0h8dbmk8n01677a2z6j2kj-libiberty-15.2.0/lib/libiberty.a  -ldl  /nix/store/i19mrl5bjnxdkdyrh6gyyyyry7pprjnw-libunwind-1.8.3/lib/libunwind.so  /nix/store/hqxxawq4rj7yxyxsvw6kjvx4mhdbny0k-gtest-1.17.0/lib/libgmock_main.so.1.17.0  /nix/store/hqxxawq4rj7yxyxsvw6kjvx4mhdbny0k-gtest-1.17.0/lib/libgmock.so.1.17.0  /nix/store/hqxxawq4rj7yxyxsvw6kjvx4mhdbny0k-gtest-1.17.0/lib/libgtest.so.1.17.0 && :
/nix/store/nki6kv8c7ljlcgvihm7xnwrqi8i49cvn-binutils-2.44/bin/ld: CMakeFiles/memcpy_test.dir/folly/test/MemcpyTest.cpp.o: in function `follyMemcpy_zeroLen_Test::TestBody()':
/build/source/folly/test/MemcpyTest.cpp:54:(.text+0x18): undefined reference to `__folly_memcpy'
/nix/store/nki6kv8c7ljlcgvihm7xnwrqi8i49cvn-binutils-2.44/bin/ld: CMakeFiles/memcpy_test.dir/folly/test/MemcpyTest.cpp.o: in function `follyMemcpy_overlap_Test::TestBody()':
/build/source/folly/test/MemcpyTest.cpp:132:(.text+0x160): undefined reference to `__folly_memcpy'
/nix/store/nki6kv8c7ljlcgvihm7xnwrqi8i49cvn-binutils-2.44/bin/ld: CMakeFiles/memcpy_test.dir/folly/test/MemcpyTest.cpp.o: in function `testLen(unsigned long, unsigned long, unsigned long)':
/build/source/folly/test/MemcpyTest.cpp:63:(.text+0x838): undefined reference to `__folly_memcpy'
collect2: error: ld returned 1 exit status
```
### Additional context

Not hydra-exclusive: I can't build on the community builder for the same reason.

Seems different from #490461.

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.18.10, NixOS, 26.05 (Yarara), 26.05.20260211.d9ca3a4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/64ba6nl169cishw3gq4s9mkwg27p8560-source`

### Notify maintainers

@pierreis @emilazy @techknowlogick @lf-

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
GitHub: https://github.com/NixOS/nixpkgs/issues/490460
