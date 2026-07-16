From: "shr3yas-k" <shr3yas-k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: p4c
Date: Thu, 16 Jul 2026 09:58:57 +0000
Message-ID: <542520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542520
X-GitHub-Login: shr3yas-k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Steps to reproduce

Running ```nix-shell -p p4c```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/job/nixos/release-26.05/nixpkgs.p4c.x86_64-l

### Relevant log output
```console
[  7%] Building CXX object lib/CMakeFiles/p4ctoolkit.dir/options.cpp.o
/build/source/lib/log.cpp:50:8: error: 'uint64_t' does not name a type
   50 | static uint64_t initTime = 0;
      |        ^~~~~~~~
/build/source/lib/log.cpp:36:1: note: 'uint64_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
   35 | #include "log.h"
  +++ |+#include <cstdint>
   36 | #ifdef MULTITHREAD
/build/source/lib/log.cpp: In function 'std::ostream& Log::Detail::operator<<(std::ostream&, const OutputLogPrefix&)':
/build/source/lib/log.cpp:121:9: error: 'uint64_t' was not declared in this scope
  121 |         uint64_t t = ts.tv_sec * 1000000000UL + ts.tv_nsec - Log::Detail::initTime;
      |         ^~~~~~~~
/build/source/lib/log.cpp:121:9: note: 'uint64_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
/build/source/lib/log.cpp:122:9: error: 't' was not declared in this scope; did you mean 'ts'?
  122 |         t /= 1000000UL;  // millisec
      |         ^
      |         ts
[  8%] Linking CXX static library libdpdk_runtime.a
/build/source/lib/log.cpp: In function 'void Log::addDebugSpec(const char*)':
/build/source/lib/log.cpp:309:18: error: 'initTime' is not a member of 'Log::Detail'
  309 |     if (!Detail::initTime) {
      |                  ^~~~~~~~
/build/source/lib/log.cpp:312:17: error: 'initTime' is not a member of 'Log::Detail'
  312 |         Detail::initTime = ts.tv_sec * 1000000000UL + ts.tv_nsec;
      |                 ^~~~~~~~
/build/source/lib/log.cpp: In function 'void Log::increaseVerbosity()':
/build/source/lib/log.cpp:349:18: error: 'initTime' is not a member of 'Log::Detail'
  349 |     if (!Detail::initTime) {
      |                  ^~~~~~~~
/build/source/lib/log.cpp:352:17: error: 'initTime' is not a member of 'Log::Detail'
  352 |         Detail::initTime = ts.tv_sec * 1000000000UL + ts.tv_nsec;
      |                 ^~~~~~~~
[  8%] Built target dpdk_runtime
[  8%] Building CXX object lib/CMakeFiles/p4ctoolkit.dir/path.cpp.o
[  8%] Built target linkp4test
make[2]: *** [lib/CMakeFiles/p4ctoolkit.dir/build.make:275: lib/CMakeFiles/p4ctoolkit.dir/log.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
[  8%] Building CXX object lib/CMakeFiles/p4ctoolkit.dir/source_file.cpp.o
[  8%] Copying p4c driver
[  8%] Built target p4c_driver
In file included from /build/source/test/frameworks/gtest/googletest/src/gtest-all.cc:43:
/build/source/test/frameworks/gtest/googletest/src/gtest-death-test.cc: In function 'bool testing::internal::StackGrowsDown()':
/build/source/test/frameworks/gtest/googletest/src/gtest-death-test.cc:1009:24: warning: 'dummy' may be used uninitialized [-Wmaybe-uninitialized]
 1009 |   StackLowerThanAddress(&dummy, &result);
      |   ~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~
/build/source/test/frameworks/gtest/googletest/src/gtest-death-test.cc:999:6: note: by argument 1 of type 'const void*' to 'void testing::internal::StackLowerThanAddress(const void*, bool*)' declared here
  999 | void StackLowerThanAddress(const void* ptr, bool* result) {
      |      ^~~~~~~~~~~~~~~~~~~~~
/build/source/test/frameworks/gtest/googletest/src/gtest-death-test.cc:1007:7: note: 'dummy' declared here
 1007 |   int dummy;
      |       ^~~~~
In file included from /nix/store/rg5ccs6ysavd7zxhasp36ij14arzaxzc-boost-1.89.0-dev/include/boost/multiprecision/cpp_int.hpp:2354,
                 from /build/source/lib/big_int_util.h:20,
                 from /build/source/lib/big_int_util.cpp:17:
In function 'constexpr void boost::multiprecision::backends::left_shift_generic(Int&, boost::multiprecision::double_limb_type) [with Int = cpp_int_backend<>]',
    inlined from 'constexpr typename std::enable_if<(! boost::multiprecision::backends::is_trivial_cpp_int<boost::multiprecision::backends::cpp_int_backend<MinBits, MaxBits, SignType, Checked, Allocator> >::value)>::type boost::multiprecision::backends::eval_left_shift(cpp_int_backend<MinBits, MaxBits, SignType, Checked, Allocator>&, boost::multiprecision::double_limb_type) [with long unsigned int MinBits1 = 0; long unsigned int MaxBits1 = 0; boost::multiprecision::cpp_integer_type SignType1 = boost::multiprecision::signed_magnitude; boost::multiprecision::cpp_int_check_type Checked1 = boost::multiprecision::unchecked; Allocator1 = std::allocator<long long unsigned int>]' at /nix/store/rg5ccs6ysavd7zxhasp36ij14arzaxzc-boost-1.89.0-dev/include/boost/multiprecision/cpp_int/bitwise.hpp:512:25,
    inlined from 'constexpr typename std::enable_if<(! boost::multiprecision::backends::is_trivial_cpp_int<boost::multiprecision::backends::cpp_int_backend<MinBits, MaxBits, SignType, Checked, Allocator> >::value)>::type boost::multiprecision::backends::eval_left_shift(cpp_int_backend<MinBits, MaxBits, SignType, Checked, Allocator>&, boost::multiprecision::double_limb_type) [with long unsigned int MinBits1 = 0; long unsigned int MaxBits1 = 0; boost::multiprecision::cpp_integer_type SignType1 = boost::multiprecision::signed_magnitude; boost::multiprecision::cpp_int_check_type Checked1 = boost::multiprecision::unchecked; Allocator1 = std::allocator<long long unsigned int>]' at /nix/store/rg5ccs6ysavd7zxhasp36ij14arzaxzc-boost-1.89.0-dev/include/boost/multiprecision/cpp_int/bitwise.hpp:464:1,
    inlined from 'constexpr typename std::enable_if<boost::multiprecision::detail::is_integral<V>::value, boost::multiprecision::number<Backend, ExpressionTemplates>&>::type boost::multiprecision::number<Backend, ExpressionTemplates>::operator<<=(V) [with V = int; Backend = boost::multiprecision::backends::cpp_int_backend<>; boost::multiprecision::expression_template_option ExpressionTemplates = boost::multiprecision::et_on]' at /nix/store/rg5ccs6ysavd7zxhasp36ij14arzaxzc-boost-1.89.0-dev/include/boost/multiprecision/number.hpp:816:22,
    inlined from 'big_int Util::ripBits(big_int&, int)' at /build/source/lib/big_int_util.cpp:32:12:
/nix/store/rg5ccs6ysavd7zxhasp36ij14arzaxzc-boost-1.89.0-dev/include/boost/multiprecision/cpp_int/bitwise.hpp:441:26: warning: iteration 2305843009213693951 invokes undefined behavior [-Waggressive-loop-optimizations]
  441 |       pr[rs - 1 - i] = pr[rs - 1 - i - offset] << shift;
      |                        ~~^
/nix/store/rg5ccs6ysavd7zxhasp36ij14arzaxzc-boost-1.89.0-dev/include/boost/multiprecision/cpp_int/bitwise.hpp:439:18: note: within this loop
  439 |    for (; rs - i >= static_cast<std::size_t>(static_cast<std::size_t>(2u) + offset); ++i)
      |           ~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/q5wv2ldpcv5w8yb2wmsngsygvlxb73fk-glibc-2.42-67-dev/include/string.h:548,
                 from /nix/store/sq0nrnfwhkc5ljvklnrk5ps4358g4nbj-gcc-15.2.0/include/c++/15.2.0/cstring:48,
                 from /nix/store/rg5ccs6ysavd7zxhasp36ij14arzaxzc-boost-1.89.0-dev/include/boost/multiprecision/cpp_int.hpp:12:
In function 'void* memcpy(void*, const void*, size_t)',
    inlined from 'void boost::multiprecision::backends::cpp_int_base<MinBits, MaxBits, boost::multiprecision::signed_magnitude, Checked, Allocator, false>::resize(std::size_t, std::size_t) [with long unsigned int MinBits = 0; long unsigned int MaxBits = 18446744073709551615; boost::multiprecision::cpp_int_check_type Checked = boost::multiprecision::unchecked; Allocator = std::allocator<long long unsigned int>]' at /nix/store/rg5ccs6ysavd7zxhasp36ij14arzaxzc-boost-1.89.0-dev/include/boost/multiprecision/cpp_int.hpp:382:21,
    inlined from 'constexpr typename std::enable_if<(std::is_same<A, long long unsigned int>::value && (! std::integral_constant<bool, boost::multiprecision::backends::is_trivial_cpp_int<boost::multiprecision::backends::cpp_int_backend<MinBits, MaxBits, SignType, Checked, Allocator> >::value>::value)), boost::multiprecision::backends::cpp_int_backend<MinBits, MaxBits, SignType, Checked, Allocator>&>::type boost::multiprecision::backends::cpp_int_backend<MinBits, MaxBits, SignType, Checked, Allocator>::operator=(A) [with A = long long unsigned int; long unsigned int MinBits = 0; long unsigned int MaxBits = 0; boost::multiprecision::cpp_integer_type SignType = boost::multiprecision::signed_magnitude; boost::multiprecision::cpp_int_check_type Checked = boost::multiprecision::unchecked; Allocator = std::allocator<long long unsigned int>]' at /nix/store/rg5ccs6ysavd7zxhasp36ij14arzaxzc-boost-1.89.0-dev/include/boost/multiprecision/cpp_int.hpp:1563:19,
    inlined from 'void boost::multiprecision::backends::left_shift_byte(Int&, boost::multiprecision::double_limb_type) [with Int = cpp_int_backend<>]' at /nix/store/rg5ccs6ysavd7zxhasp36ij14arzaxzc-boost-1.89.0-dev/include/boost/multiprecision/cpp_int/bitwise.hpp:347:14,
    inlined from 'constexpr typename std::enable_if<(! boost::multiprecision::backends::is_trivial_cpp_int<boost::multiprecision::backends::cpp_int_backend<MinBits, MaxBits, SignType, Checked, Allocator> >::value)>::type boost::multiprecision::backends::eval_left_shift(cpp_int_backend<MinBits, MaxBits, SignType, Checked, Allocator>&, boost::multiprecision::double_limb_type) [with long unsigned int MinBits1 = 0; long unsigned int MaxBits1 = 0; boost::multiprecision::cpp_integer_type SignType1 = boost::multiprecision::signed_magnitude; boost::multiprecision::cpp_int_check_type Checked1 = boost::multiprecision::unchecked; Allocator1 = std::allocator<long long unsigned int>]' at /nix/store/rg5ccs6ysavd7zxhasp36ij14arzaxzc-boost-1.89.0-dev/include/boost/multiprecision/cpp_int/bitwise.hpp:500:22,
    inlined from 'constexpr typename std::enable_if<(! boost::multiprecision::backends::is_trivial_cpp_int<boost::multiprecision::backends::cpp_int_backend<MinBits, MaxBits, SignType, Checked, Allocator> >::value)>::type boost::multiprecision::backends::eval_left_shift(cpp_int_backend<MinBits, MaxBits, SignType, Checked, Allocator>&, boost::multiprecision::double_limb_type) [with long unsigned int MinBits1 = 0; long unsigned int MaxBits1 = 0; boost::multiprecision::cpp_integer_type SignType1 = boost::multiprecision::signed_magnitude; boost::multiprecision::cpp_int_check_type Checked1 = boost::multiprecision::unchecked; Allocator1 = std::allocator<long long unsigned int>]' at /nix/store/rg5ccs6ysavd7zxhasp36ij14arzaxzc-boost-1.89.0-dev/include/boost/multiprecision/cpp_int/bitwise.hpp:464:1,
    inlined from 'constexpr typename std::enable_if<boost::multiprecision::detail::is_integral<V>::value, boost::multiprecision::number<Backend, ExpressionTemplates>&>::type boost::multiprecision::number<Backend, ExpressionTemplates>::operator<<=(V) [with V = int; Backend = boost::multiprecision::backends::cpp_int_backend<>; boost::multiprecision::expression_template_option ExpressionTemplates = boost::multiprecision::et_on]' at /nix/store/rg5ccs6ysavd7zxhasp36ij14arzaxzc-boost-1.89.0-dev/include/boost/multiprecision/number.hpp:816:22,
    inlined from 'big_int Util::ripBits(big_int&, int)' at /build/source/lib/big_int_util.cpp:32:12:
/nix/store/q5wv2ldpcv5w8yb2wmsngsygvlxb73fk-glibc-2.42-67-dev/include/bits/string_fortified.h:29:33: warning: 'void* __builtin___memcpy_chk(void*, const void*, long unsigned int, long unsigned int)' forming offset [8, 23] is out of the bounds [0, 8] [-Warray-bounds=]
   29 |   return __builtin___memcpy_chk (__dest, __src, __len,
      |          ~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~
   30 |                                  __glibc_objsize0 (__dest));
      |                                  ~~~~~~~~~~~~~~~~~~~~~~~~~~
make[1]: *** [CMakeFiles/Makefile2:1872: lib/CMakeFiles/p4ctoolkit.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[  8%] Linking CXX static library libgtest.a
[  8%] Built target gtest
[  8%] Built target controlplane-gen
make: *** [Makefile:166: all] Error 2
error: Cannot build '/nix/store/8vpg0f38nyx002yxg7ywd26ha6gy0zff-p4c-1.2.4.1.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/mv50vgd9xw0xpwyi3gaq8msx1lk24ici-p4c-1.2.4.1
       Last 25 log lines:
       > /nix/store/rg5ccs6ysavd7zxhasp36ij14arzaxzc-boost-1.89.0-dev/include/boost/multiprecision/cpp_int/bitwise.hpp:439:18: note: within this loop
       >   439 |    for (; rs - i >= static_cast<std::size_t>(static_cast<std::size_t>(2u) + offset); ++i)
       >       |           ~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > In file included from /nix/store/q5wv2ldpcv5w8yb2wmsngsygvlxb73fk-glibc-2.42-67-dev/include/string.h:548,
       >                  from /nix/store/sq0nrnfwhkc5ljvklnrk5ps4358g4nbj-gcc-15.2.0/include/c++/15.2.0/cstring:48,
       >                  from /nix/store/rg5ccs6ysavd7zxhasp36ij14arzaxzc-boost-1.89.0-dev/include/boost/multiprecision/cpp_int.hpp:12:
       > In function 'void* memcpy(void*, const void*, size_t)',
       >     inlined from 'void boost::multiprecision::backends::cpp_int_base<MinBits, MaxBits, boost::multiprecision::signed_magnitude, Checked, Allocator, false>::resize(std::size_t, std::size_t) [with long unsigned int MinBits = 0; long unsigned int MaxBits = 18446744073709551615; boost::multiprecision::cpp_int_check_type Checked = boost::multiprecision::unchecked; Allocator = std::allocator<long long unsigned int>]' at /nix/store/rg5ccs6ysavd7zxhasp36ij14arzaxzc-boost-1.89.0-dev/include/boost/multiprecision/cpp_int.hpp:382:21,
       >     inlined from 'constexpr typename std::enable_if<(std::is_same<A, long long unsigned int>::value && (! std::integral_constant<bool, boost::multiprecision::backends::is_trivial_cpp_int<boost::multiprecision::backends::cpp_int_backend<MinBits, MaxBits, SignType, Checked, Allocator> >::value>::value)), boost::multiprecision::backends::cpp_int_backend<MinBits, MaxBits, SignType, Checked, Allocator>&>::type boost::multiprecision::backends::cpp_int_backend<MinBits, MaxBits, SignType, Checked, Allocator>::operator=(A) [with A = long long unsigned int; long unsigned int MinBits = 0; long unsigned int MaxBits = 0; boost::multiprecision::cpp_integer_type SignType = boost::multiprecision::signed_magnitude; boost::multiprecision::cpp_int_check_type Checked = boost::multiprecision::unchecked; Allocator = std::allocator<long long unsigned int>]' at /nix/store/rg5ccs6ysavd7zxhasp36ij14arzaxzc-boost-1.89.0-dev/include/boost/multiprecision/cpp_int.hpp:1563:19,
       >     inlined from 'void boost::multiprecision::backends::left_shift_byte(Int&, boost::multiprecision::double_limb_type) [with Int = cpp_int_backend<>]' at /nix/store/rg5ccs6ysavd7zxhasp36ij14arzaxzc-boost-1.89.0-dev/include/boost/multiprecision/cpp_int/bitwise.hpp:347:14,
       >     inlined from 'constexpr typename std::enable_if<(! boost::multiprecision::backends::is_trivial_cpp_int<boost::multiprecision::backends::cpp_int_backend<MinBits, MaxBits, SignType, Checked, Allocator> >::value)>::type boost::multiprecision::backends::eval_left_shift(cpp_int_backend<MinBits, MaxBits, SignType, Checked, Allocator>&, boost::multiprecision::double_limb_type) [with long unsigned int MinBits1 = 0; long unsigned int MaxBits1 = 0; boost::multiprecision::cpp_integer_type SignType1 = boost::multiprecision::signed_magnitude; boost::multiprecision::cpp_int_check_type Checked1 = boost::multiprecision::unchecked; Allocator1 = std::allocator<long long unsigned int>]' at /nix/store/rg5ccs6ysavd7zxhasp36ij14arzaxzc-boost-1.89.0-dev/include/boost/multiprecision/cpp_int/bitwise.hpp:500:22,
       >     inlined from 'constexpr typename std::enable_if<(! boost::multiprecision::backends::is_trivial_cpp_int<boost::multiprecision::backends::cpp_int_backend<MinBits, MaxBits, SignType, Checked, Allocator> >::value)>::type boost::multiprecision::backends::eval_left_shift(cpp_int_backend<MinBits, MaxBits, SignType, Checked, Allocator>&, boost::multiprecision::double_limb_type) [with long unsigned int MinBits1 = 0; long unsigned int MaxBits1 = 0; boost::multiprecision::cpp_integer_type SignType1 = boost::multiprecision::signed_magnitude; boost::multiprecision::cpp_int_check_type Checked1 = boost::multiprecision::unchecked; Allocator1 = std::allocator<long long unsigned int>]' at /nix/store/rg5ccs6ysavd7zxhasp36ij14arzaxzc-boost-1.89.0-dev/include/boost/multiprecision/cpp_int/bitwise.hpp:464:1,
       >     inlined from 'constexpr typename std::enable_if<boost::multiprecision::detail::is_integral<V>::value, boost::multiprecision::number<Backend, ExpressionTemplates>&>::type boost::multiprecision::number<Backend, ExpressionTemplates>::operator<<=(V) [with V = int; Backend = boost::multiprecision::backends::cpp_int_backend<>; boost::multiprecision::expression_template_option ExpressionTemplates = boost::multiprecision::et_on]' at /nix/store/rg5ccs6ysavd7zxhasp36ij14arzaxzc-boost-1.89.0-dev/include/boost/multiprecision/number.hpp:816:22,
       >     inlined from 'big_int Util::ripBits(big_int&, int)' at /build/source/lib/big_int_util.cpp:32:12:
       > /nix/store/q5wv2ldpcv5w8yb2wmsngsygvlxb73fk-glibc-2.42-67-dev/include/bits/string_fortified.h:29:33: warning: 'void* __builtin___memcpy_chk(void*, const void*, long unsigned int, long unsigned int)' forming offset [8, 23] is out of the bounds [0, 8] [-Warray-bounds=]
       >    29 |   return __builtin___memcpy_chk (__dest, __src, __len,
       >       |          ~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~
       >    30 |                                  __glibc_objsize0 (__dest));
       >       |                                  ~~~~~~~~~~~~~~~~~~~~~~~~~~
       > make[1]: *** [CMakeFiles/Makefile2:1872: lib/CMakeFiles/p4ctoolkit.dir/all] Error 2
       > make[1]: *** Waiting for unfinished jobs....
       > [  8%] Linking CXX static library libgtest.a
       > [  8%] Built target gtest
       > [  8%] Built target controlplane-gen
       > make: *** [Makefile:166: all] Error 2
       For full logs, run:
         nix log /nix/store/8vpg0f38nyx002yxg7ywd26ha6gy0zff-p4c-1.2.4.1.drv
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.37, NixOS, 26.05 (Yarara), 26.05.4193.a50de1b7d8a5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/jhj9l9fs21nldbaylvagn2769wnlwyb8-nixos-26.05/nixos`

### Notify maintainers

@RaitoBezarius @GovanifY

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
GitHub: https://github.com/NixOS/nixpkgs/issues/542520
