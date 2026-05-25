From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folly: fix ASAN detection (unbreaks aarch64-darwin)
Date: Mon, 25 May 2026 04:01:01 +0000
Message-ID: <523139.c4531372453@nixpkgs.nixlore.dev>
In-Reply-To: <523139@nixpkgs.nixlore.dev>
References: <523139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523139#issuecomment-4531372453
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 523139 --additional-package folly.passthru.tests`
Commit: `5f2f0e7de17204967c0d2914a06e07872eff90b1`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- folly.passthru.tests.django
- wdt

  :white_check_mark: 11 packages built:

- edencommon
- fb303
- fbthrift
- fizz
- folly
- python313Packages.pywatchman (folly.passthru.tests.pywatchman)
- watchman (folly.passthru.tests.watchman)
- mvfst
- python314Packages.pywatchman
- rs-git-fsmonitor
- wangle

---
### `aarch64-linux`

  :x: 12 packages failed to build:

- edencommon
- fb303
- fbthrift
- fizz
- folly
- folly.passthru.tests.django
- python313Packages.pywatchman (folly.passthru.tests.pywatchman)
- watchman (folly.passthru.tests.watchman)
- mvfst
- python314Packages.pywatchman
- rs-git-fsmonitor
- wangle

---
### `aarch64-darwin`

  :x: 9 packages failed to build:

- edencommon
- fb303
- fbthrift
- folly.passthru.tests.django
- python313Packages.pywatchman (folly.passthru.tests.pywatchman)
- watchman (folly.passthru.tests.watchman)
- mvfst
- python314Packages.pywatchman
- rs-git-fsmonitor

  :white_check_mark: 3 packages built:

- fizz
- folly
- wangle

---

wdt
<pre>      |                                                ~~~~~~~~~~~~~^~~~~~~~~
      |                                                constexpr
/nix/store/2w1wq0hlb7v4a3ax1fvh6izdwkrf2jxy-folly-2026.05.18.00-dev/include/folly/lang/ToAscii.h: In instantiation of &#x27;size_t folly::detail::to_ascii_size_clzll(uint64_t) [with long unsigned int Base = 10; size_t = long unsigned int; uint64_t = long unsigned int]&#x27;:
/nix/store/2w1wq0hlb7v4a3ax1fvh6izdwkrf2jxy-folly-2026.05.18.00-dev/include/folly/lang/ToAscii.h:232:34:   required from &#x27;size_t folly::detail::to_ascii_size_route(uint64_t) [with long unsigned int Base = 10; size_t = long unsigned int; uint64_t = long unsigned int]&#x27;
  232 |       ? to_ascii_size_clzll&lt;Base&gt;(v)
      |         ~~~~~~~~~~~~~~~~~~~~~~~~~^~~
/nix/store/2w1wq0hlb7v4a3ax1fvh6izdwkrf2jxy-folly-2026.05.18.00-dev/include/folly/lang/ToAscii.h:352:43:   required from &#x27;size_t folly::to_ascii_size(uint64_t) [with long unsigned int Base = 10; size_t = long unsigned int; uint64_t = long unsigned int]&#x27;
  352 |   return detail::to_ascii_size_route&lt;Base&gt;(v);
      |          ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~
/nix/store/2w1wq0hlb7v4a3ax1fvh6izdwkrf2jxy-folly-2026.05.18.00-dev/include/folly/lang/ToAscii.h:361:27:   required from here
  361 |   return to_ascii_size&lt;10&gt;(v);
      |          ~~~~~~~~~~~~~~~~~^~~
/nix/store/2w1wq0hlb7v4a3ax1fvh6izdwkrf2jxy-folly-2026.05.18.00-dev/include/folly/lang/ToAscii.h:219:61: error: &#x27;constexpr_pow&#x27; was not declared in this scope; did you mean &#x27;constexpr&#x27;?
  219 |   constexpr auto const blog2m = constexpr_log2(constexpr_pow(Base, 8));
      |                                                ~~~~~~~~~~~~~^~~~~~~~~
      |                                                constexpr
make[2]: *** [CMakeFiles/wdt_min.dir/build.make:107: CMakeFiles/wdt_min.dir/util/EncryptionUtils.cpp.o] Error 1
make[2]: *** [CMakeFiles/wdt_min.dir/build.make:79: CMakeFiles/wdt_min.dir/util/WdtSocket.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:93: CMakeFiles/wdt_min.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

---

folly
<pre>  464 | }
      | ^
[1009/1067] Building CXX object CMakeFiles/range_test.dir/folly/test/RangeTest.cpp.o
In file included from /build/source/folly/test/RangeTest.cpp:17:
In member function &#x27;bool folly::Range&lt;Iter&gt;::replaceAt(size_t, const_range_type) [with Iter = char*]&#x27;,
    inlined from &#x27;virtual void ReplaceAt_exhaustiveTest_Test::TestBody()&#x27; at /build/source/folly/test/RangeTest.cpp:1385:3:
/build/source/folly/Range.h:1103:14: warning: array subscript -3 is outside array bounds of &#x27;char [28]&#x27; [-Warray-bounds=]
 1103 |     std::copy(replacement.begin(), replacement.end(), begin() + pos);
      |     ~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/folly/test/RangeTest.cpp: In member function &#x27;virtual void ReplaceAt_exhaustiveTest_Test::TestBody()&#x27;:
/build/source/folly/test/RangeTest.cpp:1366:8: note: at offset -3 into object &#x27;input&#x27; of size 28
 1366 |   char input[] = &quot;this is nice and long input&quot;;
      |        ^~~~~
[1010/1067] Building CXX object CMakeFiles/container_f14_set_test.dir/folly/container/test/F14SetTest.cpp.o
[1011/1067] Building CXX object CMakeFiles/json_json_test.dir/folly/json/test/JsonTest.cpp.o
[1012/1067] Building CXX object CMakeFiles/synchronized_test.dir/folly/test/SynchronizedTest.cpp.o
[1013/1067] Building CXX object CMakeFiles/json_dynamic_test.dir/folly/json/test/DynamicTest.cpp.o
[1014/1067] Building CXX object CMakeFiles/string_test.dir/folly/test/StringTest.cpp.o
[1015/1067] Building CXX object CMakeFiles/container_f14_map_test.dir/folly/container/test/F14MapTest.cpp.o
ninja: build stopped: subcommand failed.</pre>

---

mvfst
<pre>1903/1909 Test #1903: QuicExtensionsTest.TestServerParamsV1 .....................................................................   Passed    0.02 sec
          Start 1905: QuicExtensionsTest.TestTicketParamsV1
1904/1909 Test #1904: QuicExtensionsTest.TestServerParamsD29 ....................................................................   Passed    0.02 sec
          Start 1906: QuicExtensionsTest.TestTicketParamsD29
1905/1909 Test #1905: QuicExtensionsTest.TestTicketParamsV1 .....................................................................   Passed    0.01 sec
          Start 1907: FizzCryptoFactoryTest.TestV1ClearTextCipher
1906/1909 Test #1906: QuicExtensionsTest.TestTicketParamsD29 ....................................................................   Passed    0.01 sec
          Start 1908: FizzCryptoFactoryTest.TestPacketEncryptionKey
1907/1909 Test #1908: FizzCryptoFactoryTest.TestPacketEncryptionKey .............................................................   Passed    0.14 sec
          Start 1909: */LongPacketNumberCipherTest.TestEncryptDecrypt/*
1908/1909 Test #1907: FizzCryptoFactoryTest.TestV1ClearTextCipher ...............................................................   Passed    0.14 sec
1909/1909 Test #1909: */LongPacketNumberCipherTest.TestEncryptDecrypt/* .........................................................   Passed    0.15 sec

99% tests passed, 1 tests failed out of 1909

Total Test time (real) =  20.12 sec

The following tests FAILED:
        1390 - QuicTransportFunctionsTest.WriteLimitBytRttFraction (Failed)
Errors while running CTest</pre>
