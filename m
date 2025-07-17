From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dublin-traceroute: fix build
Date: Thu, 17 Jul 2025 03:42:41 +0000
Message-ID: <425982.c3082349026@nixpkgs.nixlore.dev>
In-Reply-To: <425982@nixpkgs.nixlore.dev>
References: <425982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425982#issuecomment-3082349026
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unless I'm missing something, that's not enough:
```

make  -f tests/src/CMakeFiles/wpa2_decrypt_test.dir/build.make tests/src/CMakeFiles/wpa2_decrypt_test.dir/depend
make[3]: Entering directory '/build/source/build'
cd /build/source/build && /nix/store/hvn9cprr3p61gjlahk9pq4bmp3zaxj4a-cmake-3.31.7/bin/cmake -E cmake_depends "Unix Makefiles" /build/source /build/source/tests/src /build/source/build /build/source/build/tests/src /build/source/build/tests/src/CMakeFiles/wpa2_decrypt_test.dir/DependInfo.cmake "--color="
make[3]: Leaving directory '/build/source/build'
make  -f tests/src/CMakeFiles/wpa2_decrypt_test.dir/build.make tests/src/CMakeFiles/wpa2_decrypt_test.dir/build
make[3]: Entering directory '/build/source/build'
[ 41%] Building CXX object tests/src/CMakeFiles/wpa2_decrypt_test.dir/wpa2_decrypt_test.cpp.o
cd /build/source/build/tests/src && /nix/store/7nlf5v84s4p2yhx327j8495yik60qnzh-gcc-wrapper-14.3.0/bin/g++  -I/build/source/include -I/build/source/tests/src/../include -I/build/source/googletest/googletest/include -Wall -Wextra -std=c++14 -O3 -DNDEBUG -MD -MT tests/src/CMakeFiles/wpa2_decrypt_test.dir/wpa2_decrypt_test.cpp.o -MF CMakeFiles/wpa2_decrypt_test.dir/wpa2_decrypt_test.cpp.o.d -o CMakeFiles/wpa2_decrypt_test.dir/wpa2_decrypt_test.cpp.o -c /build/source/tests/src/wpa2_decrypt_test.cpp
In file included from /build/source/googletest/googletest/include/gtest/gtest-message.h:57,
                 from /build/source/googletest/googletest/include/gtest/gtest-assertion-result.h:46,
                 from /build/source/googletest/googletest/include/gtest/gtest.h:63,
                 from /build/source/tests/src/wpa2_decrypt_test.cpp:5:
/build/source/googletest/googletest/include/gtest/internal/gtest-port.h:273:2: error: #error C++ versions less than C++17 are not supported.
  273 | #error C++ versions less than C++17 are not supported.
      |  ^~~~~
In file included from /build/source/googletest/googletest/include/gtest/gtest.h:67:
/build/source/googletest/googletest/include/gtest/gtest-param-test.h:483:56: error: missing template arguments before '(' token
  483 |           typename StdFunction = decltype(std::function(std::declval<Func>()))>
      |                                                        ^
/build/source/googletest/googletest/include/gtest/gtest-param-test.h:493:56: error: missing template arguments before '(' token
  493 |           typename StdFunction = decltype(std::function(std::declval<Func>()))>
      |                                                        ^
/build/source/googletest/googletest/include/gtest/gtest-param-test.h: In function 'auto testing::ConvertGenerator(Gen&&, Func&&)':
/build/source/googletest/googletest/include/gtest/gtest-param-test.h:497:6: warning: 'if constexpr' only available with '-std=c++17' or '-std=gnu++17' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wc_002b_002b17-extensions-Wc++17-extensions8;;]
  497 |   if constexpr (is_single_arg_std_function) {
      |      ^~~~~~~~~
make[3]: *** [tests/src/CMakeFiles/wpa2_decrypt_test.dir/build.make:79: tests/src/CMakeFiles/wpa2_decrypt_test.dir/wpa2_decrypt_test.cpp.o] Error 1
make[3]: Leaving directory '/build/source/build'
make[2]: *** [CMakeFiles/Makefile2:2996: tests/src/CMakeFiles/wpa2_decrypt_test.dir/all] Error 2
make[2]: Leaving directory '/build/source/build'
make[1]: *** [CMakeFiles/Makefile2:991: tests/src/CMakeFiles/tests.dir/rule] Error 2
make[1]: Leaving directory '/build/source/build'
make: *** [Makefile:439: tests] Error 2
```
