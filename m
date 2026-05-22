From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_18.compiler-rt: fix Darwin build
Date: Fri, 22 May 2026 21:27:22 +0000
Message-ID: <523142.c4522812522@nixpkgs.nixlore.dev>
In-Reply-To: <523142@nixpkgs.nixlore.dev>
References: <523142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523142#issuecomment-4522812522
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 523142`
Commit: [`ce390acfb805df819c32e3913e5758e5b7a033e8`](https://github.com/NixOS/nixpkgs/commit/ce390acfb805df819c32e3913e5758e5b7a033e8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ce390acfb805df819c32e3913e5758e5b7a033e8..pull/523142/head))
Merge: [`d52bbb313ac0872a255bcdbd2cb3651cf6b8bd85`](https://github.com/NixOS/nixpkgs/commit/d52bbb313ac0872a255bcdbd2cb3651cf6b8bd85)

Logs: https://github.com/samestep/nixpkgs-review-gha/actions/runs/26310643146

---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 10 packages failed to build:

- c2ffi
- cpp-netlib
- postgresql14Packages.omnigres
- postgresql15Packages.omnigres
- postgresql16Packages.omnigres
- postgresqlPackages.omnigres (postgresql17Packages.omnigres)
- postgresql18Packages.omnigres
- tests.cc-wrapper.llvmTests.llvmPackages_18.clang
- tests.cc-wrapper.llvmTests.llvmPackages_18.libcxx
- tests.cc-wrapper.supported

  :white_check_mark: 12 packages built:

- ante
- bitwarden-desktop
- clang_18 (llvmPackages_18.clang, llvmPackages_18.systemLibcxxClang)
- llvmPackages_18.clang-tools
- llvmPackages_18.clangUseLLVM
- llvmPackages_18.compiler-rt (llvmPackages_18.compiler-rt-libc)
- llvmPackages_18.libcxxClang
- llvmPackages_18.libcxxStdenv
- llvmPackages_18.libstdcxxClang
- llvmPackages_18.stdenv
- odin
- ols

---

Error logs: `x86_64-darwin`

c2ffi
<pre>      |        ^
/nix/store/h28z2rfy0mq7szq17sdw2asxzhhbs9bz-libcxx-21.1.6+apple-sdk-26.4/include/c++/v1/__algorithm/sort.h:951:8: note: in instantiation of function template specialization &#x27;std::sort&lt;std::__wrap_iter&lt;llvm::StringLiteral *&gt;, std::__less&lt;void, void&gt;&gt;&#x27; requested here
  951 |   std::sort(__first, __last, __less&lt;&gt;());
      |        ^
/nix/store/rkf5vndvmwsjl0lyp7x0xvrqcwabhqg8-llvm-18.1.8-dev/include/llvm/ADT/STLExtras.h:1665:10: note: in instantiation of function template specialization &#x27;std::sort&lt;std::__wrap_iter&lt;llvm::StringLiteral *&gt;&gt;&#x27; requested here
 1665 |     std::sort(Start, End);
      |          ^
/nix/store/rkf5vndvmwsjl0lyp7x0xvrqcwabhqg8-llvm-18.1.8-dev/include/llvm/ADT/STLExtras.h:1670:9: note: in instantiation of function template specialization &#x27;llvm::sort&lt;std::__wrap_iter&lt;llvm::StringLiteral *&gt;&gt;&#x27; requested here
 1670 |   llvm::sort(adl_begin(C), adl_end(C));
      |         ^
/nix/store/hzxrxbck26y3k4zq6x68laclgzq83vsv-clang-18.1.8-dev/include/clang/StaticAnalyzer/Core/AnalyzerOptions.h:279:13: note: in instantiation of function template specialization &#x27;llvm::sort&lt;std::vector&lt;llvm::StringLiteral&gt; &amp;&gt;&#x27; requested here
  279 |       llvm::sort(AnalyzerConfigCmdFlags);
      |             ^
/nix/store/h28z2rfy0mq7szq17sdw2asxzhhbs9bz-libcxx-21.1.6+apple-sdk-26.4/include/c++/v1/__bit/countl.h:26:57: note: candidate template ignored: substitution failure [with _Tp = unsigned long]
   26 | _LIBCPP_HIDE_FROM_ABI _LIBCPP_CONSTEXPR_SINCE_CXX14 int __countl_zero(_Tp __t) _NOEXCEPT {
      |                                                         ^
1 warning and 11 errors generated.
make[2]: *** [CMakeFiles/c2ffi.dir/build.make:79: CMakeFiles/c2ffi.dir/src/AST.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:252: CMakeFiles/c2ffi.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

cpp-netlib
<pre>      |                                          ^
/nix/build/nix-7183-3567135972/source/boost/network/protocol/http/server/impl/parsers.ipp:63:3: note: in instantiation of function template specialization &#x27;boost::spirit::qi::parse&lt;boost::u8_to_u32_iterator&lt;std::__wrap_iter&lt;const char *&gt;&gt;, boost::proto::exprns_::expr&lt;boost::proto::tagns_::tag::shift_right, boost::proto::argsns_::list2&lt;const boost::proto::exprns_::expr&lt;boost::proto::tagns_::tag::dereference, boost::proto::argsns_::list1&lt;const boost::proto::exprns_::expr&lt;boost::proto::tagns_::tag::shift_right, boost::proto::argsns_::list2&lt;const boost::proto::exprns_::expr&lt;boost::proto::tagns_::tag::shift_right, boost::proto::argsns_::list2&lt;const boost::proto::exprns_::expr&lt;boost::proto::tagns_::tag::shift_right, boost::proto::argsns_::list2&lt;const boost::proto::exprns_::expr&lt;boost::proto::tagns_::tag::unary_plus, boost::proto::argsns_::list1&lt;const boost::proto::exprns_::expr&lt;boost::proto::tagns_::tag::minus, boost::proto::argsns_::list2&lt;const boost::proto::exprns_::expr&lt;boost::proto::tagns_::tag::bitwise_or, boost::proto::argsns_::list2&lt;const boost::proto::exprns_::expr&lt;boost::proto::tagns_::tag::terminal, boost::proto::argsns_::term&lt;boost::spirit::tag::char_code&lt;boost::spirit::tag::alnum, boost::spirit::char_encoding::standard&gt;&gt;, 0&gt; &amp;, const boost::proto::exprns_::expr&lt;boost::proto::tagns_::tag::terminal, boost::proto::argsns_::term&lt;boost::spirit::tag::char_code&lt;boost::spirit::tag::punct, boost::spirit::char_encoding::standard&gt;&gt;, 0&gt; &amp;&gt;, 2&gt; &amp;, boost::proto::exprns_::expr&lt;boost::proto::tagns_::tag::terminal, boost::proto::argsns_::term&lt;const char &amp;&gt;, 0&gt;&gt;, 2&gt; &amp;&gt;, 1&gt; &amp;, const boost::proto::exprns_::expr&lt;boost::proto::tagns_::tag::terminal, boost::proto::argsns_::term&lt;boost::spirit::terminal_ex&lt;boost::spirit::tag::lit, boost::fusion::vector&lt;const char (&amp;)[3]&gt;&gt;&gt;, 0&gt; &amp;&gt;, 2&gt; &amp;, const boost::proto::exprns_::expr&lt;boost::proto::tagns_::tag::subscript, boost::proto::argsns_::list2&lt;boost::spirit::terminal&lt;boost::spirit::tag::stateful_tag&lt;std::basic_string&lt;unsigned int&gt;, boost::spirit::tag::as&gt;&gt; &amp;, const boost::proto::exprns_::expr&lt;boost::proto::tagns_::tag::unary_plus, boost::proto::argsns_::list1&lt;const boost::proto::exprns_::expr&lt;boost::proto::tagns_::tag::minus, boost::proto::argsns_::list2&lt;const boost::proto::exprns_::expr&lt;boost::proto::tagns_::tag::minus, boost::proto::argsns_::list2&lt;const boost::proto::exprns_::expr&lt;boost::proto::tagns_::tag::bitwise_or, boost::proto::argsns_::list2&lt;const boost::proto::exprns_::expr&lt;boost::proto::tagns_::tag::bitwise_or, boost::proto::argsns_::list2&lt;const boost::proto::exprns_::expr&lt;boost::proto::tagns_::tag::terminal, boost::proto::argsns_::term&lt;boost::spirit::tag::char_code&lt;boost::spirit::tag::alnum, boost::spirit::char_encoding::unicode&gt;&gt;, 0&gt; &amp;, const boost::proto::exprns_::expr&lt;boost::proto::tagns_::tag::terminal, boost::proto::argsns_::term&lt;boost::spirit::tag::char_code&lt;boost::spirit::tag::space, boost::spirit::char_encoding::standard&gt;&gt;, 0&gt; &amp;&gt;, 2&gt; &amp;, const boost::proto::exprns_::expr&lt;boost::proto::tagns_::tag::terminal, boost::proto::argsns_::term&lt;boost::spirit::tag::char_code&lt;boost::spirit::tag::punct, boost::spirit::char_encoding::standard&gt;&gt;, 0&gt; &amp;&gt;, 2&gt; &amp;, boost::proto::exprns_::expr&lt;boost::proto::tagns_::tag::terminal, boost::proto::argsns_::term&lt;const char &amp;&gt;, 0&gt;&gt;, 2&gt; &amp;, boost::proto::exprns_::expr&lt;boost::proto::tagns_::tag::terminal, boost::proto::argsns_::term&lt;const char &amp;&gt;, 0&gt;&gt;, 2&gt; &amp;&gt;, 1&gt; &amp;&gt;, 2&gt; &amp;&gt;, 2&gt; &amp;, const boost::proto::exprns_::expr&lt;boost::proto::tagns_::tag::terminal, boost::proto::argsns_::term&lt;boost::spirit::terminal_ex&lt;boost::spirit::tag::lit, boost::fusion::vector&lt;const char (&amp;)[3]&gt;&gt;&gt;, 0&gt; &amp;&gt;, 2&gt; &amp;&gt;, 1&gt; &amp;, const boost::proto::exprns_::expr&lt;boost::proto::tagns_::tag::terminal, boost::proto::argsns_::term&lt;boost::spirit::terminal_ex&lt;boost::spirit::tag::lit, boost::fusion::vector&lt;const char (&amp;)[3]&gt;&gt;&gt;, 0&gt; &amp;&gt;, 2&gt;, std::vector&lt;boost::network::http::request_header_narrow&gt;&gt;&#x27; requested here
   63 |   parse(begin, end,
      |   ^
/nix/store/h28z2rfy0mq7szq17sdw2asxzhhbs9bz-libcxx-21.1.6+apple-sdk-26.4/include/c++/v1/__fwd/string.h:24:8: note: &#x27;char_traits&lt;unsigned int&gt;&#x27; has been explicitly marked deprecated here
   24 | struct _LIBCPP_DEPRECATED_(
      |        ^
/nix/store/h28z2rfy0mq7szq17sdw2asxzhhbs9bz-libcxx-21.1.6+apple-sdk-26.4/include/c++/v1/__config:555:53: note: expanded from macro &#x27;_LIBCPP_DEPRECATED_&#x27;
  555 | #      define _LIBCPP_DEPRECATED_(m) __attribute__((__deprecated__(m)))
      |                                                     ^
2 warnings and 6 errors generated.
make[2]: *** [libs/network/src/CMakeFiles/cppnetlib-server-parsers.dir/build.make:82: libs/network/src/CMakeFiles/cppnetlib-server-parsers.dir/server_request_parsers_impl.cpp.o] Error 1
make[2]: Leaving directory &#x27;/nix/build/nix-7183-3567135972/source/build&#x27;
make[1]: *** [CMakeFiles/Makefile2:147: libs/network/src/CMakeFiles/cppnetlib-server-parsers.dir/all] Error 2
6 errors generated.
make[2]: *** [libs/network/src/CMakeFiles/cppnetlib-uri.dir/build.make:82: libs/network/src/CMakeFiles/cppnetlib-uri.dir/uri/uri.cpp.o] Error 1
make[2]: Leaving directory &#x27;/nix/build/nix-7183-3567135972/source/build&#x27;
make[1]: *** [CMakeFiles/Makefile2:115: libs/network/src/CMakeFiles/cppnetlib-uri.dir/all] Error 2
make[1]: Leaving directory &#x27;/nix/build/nix-7183-3567135972/source/build&#x27;
make: *** [Makefile:149: all] Error 2</pre>

postgresql14Packages.omnigres
<pre>[  3%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/lib/fy-path.c.o
/nix/build/nix-7183-3567135963/source/deps/libfyaml/src/lib/fy-parse.c:3170:30: warning: variable &#x27;trailing_ws&#x27; set but not used [-Wunused-but-set-variable]
 3170 |         size_t length, line_length, trailing_ws, trailing_breaks_length;
      |                                     ^
/nix/build/nix-7183-3567135963/source/deps/libfyaml/src/lib/fy-parse.c:3171:9: warning: variable &#x27;leading_ws&#x27; set but not used [-Wunused-but-set-variable]
 3171 |         size_t leading_ws;
      |                ^
16 errors generated.
make[2]: *** [misc/inja/CMakeFiles/inja.dir/build.make:79: misc/inja/CMakeFiles/inja.dir/inja.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1820: misc/inja/CMakeFiles/inja.dir/all] Error 2
[  3%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/lib/fy-token.c.o
[  3%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/lib/fy-types.c.o
[  3%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/lib/fy-utf8.c.o
[  3%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/lib/fy-utils.c.o
2 warnings generated.
[  5%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/lib/fy-walk.c.o
[  5%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/xxhash/xxhash.c.o
[  5%] Linking C static library libfyaml.a
[  5%] Built target fyaml
make: *** [Makefile:146: all] Error 2</pre>

postgresql15Packages.omnigres
<pre>[  3%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/lib/fy-path.c.o
/nix/build/nix-7183-3567135964/source/deps/libfyaml/src/lib/fy-parse.c:3170:30: warning: variable &#x27;trailing_ws&#x27; set but not used [-Wunused-but-set-variable]
 3170 |         size_t length, line_length, trailing_ws, trailing_breaks_length;
      |                                     ^
/nix/build/nix-7183-3567135964/source/deps/libfyaml/src/lib/fy-parse.c:3171:9: warning: variable &#x27;leading_ws&#x27; set but not used [-Wunused-but-set-variable]
 3171 |         size_t leading_ws;
      |                ^
[  3%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/lib/fy-token.c.o
16 errors generated.
make[2]: *** [misc/inja/CMakeFiles/inja.dir/build.make:79: misc/inja/CMakeFiles/inja.dir/inja.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1820: misc/inja/CMakeFiles/inja.dir/all] Error 2
[  3%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/lib/fy-types.c.o
[  3%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/lib/fy-utf8.c.o
[  3%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/lib/fy-utils.c.o
2 warnings generated.
[  5%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/lib/fy-walk.c.o
[  5%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/xxhash/xxhash.c.o
[  5%] Linking C static library libfyaml.a
[  5%] Built target fyaml
make: *** [Makefile:146: all] Error 2</pre>

postgresql16Packages.omnigres
<pre>[  3%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/lib/fy-path.c.o
/nix/build/nix-7183-3567135967/source/deps/libfyaml/src/lib/fy-parse.c:3170:30: warning: variable &#x27;trailing_ws&#x27; set but not used [-Wunused-but-set-variable]
 3170 |         size_t length, line_length, trailing_ws, trailing_breaks_length;
      |                                     ^
/nix/build/nix-7183-3567135967/source/deps/libfyaml/src/lib/fy-parse.c:3171:9: warning: variable &#x27;leading_ws&#x27; set but not used [-Wunused-but-set-variable]
 3171 |         size_t leading_ws;
      |                ^
16 errors generated.
make[2]: *** [misc/inja/CMakeFiles/inja.dir/build.make:79: misc/inja/CMakeFiles/inja.dir/inja.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1820: misc/inja/CMakeFiles/inja.dir/all] Error 2
[  3%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/lib/fy-token.c.o
[  3%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/lib/fy-types.c.o
[  3%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/lib/fy-utf8.c.o
[  3%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/lib/fy-utils.c.o
[  5%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/lib/fy-walk.c.o
2 warnings generated.
[  5%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/xxhash/xxhash.c.o
[  5%] Linking C static library libfyaml.a
[  5%] Built target fyaml
make: *** [Makefile:146: all] Error 2</pre>

postgresqlPackages.omnigres
<pre>[  3%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/lib/fy-path.c.o
16 errors generated.
make[2]: *** [misc/inja/CMakeFiles/inja.dir/build.make:79: misc/inja/CMakeFiles/inja.dir/inja.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1820: misc/inja/CMakeFiles/inja.dir/all] Error 2
[  3%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/lib/fy-token.c.o
/nix/build/nix-7183-3567135966/source/deps/libfyaml/src/lib/fy-parse.c:3170:30: warning: variable &#x27;trailing_ws&#x27; set but not used [-Wunused-but-set-variable]
 3170 |         size_t length, line_length, trailing_ws, trailing_breaks_length;
      |                                     ^
/nix/build/nix-7183-3567135966/source/deps/libfyaml/src/lib/fy-parse.c:3171:9: warning: variable &#x27;leading_ws&#x27; set but not used [-Wunused-but-set-variable]
 3171 |         size_t leading_ws;
      |                ^
[  3%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/lib/fy-types.c.o
[  3%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/lib/fy-utf8.c.o
[  3%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/lib/fy-utils.c.o
[  5%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/lib/fy-walk.c.o
[  5%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/xxhash/xxhash.c.o
2 warnings generated.
[  5%] Linking C static library libfyaml.a
[  5%] Built target fyaml
make: *** [Makefile:146: all] Error 2</pre>

postgresql18Packages.omnigres
<pre>[  3%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/lib/fy-path.c.o
16 errors generated.
make[2]: *** [misc/inja/CMakeFiles/inja.dir/build.make:79: misc/inja/CMakeFiles/inja.dir/inja.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1820: misc/inja/CMakeFiles/inja.dir/all] Error 2
/nix/build/nix-7183-3567135965/source/deps/libfyaml/src/lib/fy-parse.c:3170:30: warning: variable &#x27;trailing_ws&#x27; set but not used [-Wunused-but-set-variable]
 3170 |         size_t length, line_length, trailing_ws, trailing_breaks_length;
      |                                     ^
/nix/build/nix-7183-3567135965/source/deps/libfyaml/src/lib/fy-parse.c:3171:9: warning: variable &#x27;leading_ws&#x27; set but not used [-Wunused-but-set-variable]
 3171 |         size_t leading_ws;
      |                ^
[  3%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/lib/fy-token.c.o
[  3%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/lib/fy-types.c.o
[  3%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/lib/fy-utf8.c.o
[  3%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/lib/fy-utils.c.o
[  5%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/lib/fy-walk.c.o
2 warnings generated.
[  5%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/xxhash/xxhash.c.o
[  5%] Linking C static library libfyaml.a
[  5%] Built target fyaml
make: *** [Makefile:146: all] Error 2</pre>

tests.cc-wrapper.llvmTests.llvmPackages_18.clang
<pre>/nix/store/h28z2rfy0mq7szq17sdw2asxzhhbs9bz-libcxx-21.1.6+apple-sdk-26.4/include/c++/v1/__bit/countr.h:26:63: note: candidate template ignored: substitution failure [with _Tp = __storage_type]
   26 | [[__nodiscard__]] _LIBCPP_HIDE_FROM_ABI _LIBCPP_CONSTEXPR int __countr_zero(_Tp __t) _NOEXCEPT {
      |                                                               ^
In file included from /nix/store/lm7bpsys535kxfljlkpw23l9k3rvbsgl-cxx-main.cc:1:
In file included from /nix/store/h28z2rfy0mq7szq17sdw2asxzhhbs9bz-libcxx-21.1.6+apple-sdk-26.4/include/c++/v1/iostream:45:
In file included from /nix/store/h28z2rfy0mq7szq17sdw2asxzhhbs9bz-libcxx-21.1.6+apple-sdk-26.4/include/c++/v1/ios:228:
In file included from /nix/store/h28z2rfy0mq7szq17sdw2asxzhhbs9bz-libcxx-21.1.6+apple-sdk-26.4/include/c++/v1/__locale:28:
In file included from /nix/store/h28z2rfy0mq7szq17sdw2asxzhhbs9bz-libcxx-21.1.6+apple-sdk-26.4/include/c++/v1/string:654:
In file included from /nix/store/h28z2rfy0mq7szq17sdw2asxzhhbs9bz-libcxx-21.1.6+apple-sdk-26.4/include/c++/v1/string_view:951:
In file included from /nix/store/h28z2rfy0mq7szq17sdw2asxzhhbs9bz-libcxx-21.1.6+apple-sdk-26.4/include/c++/v1/algorithm:1873:
In file included from /nix/store/h28z2rfy0mq7szq17sdw2asxzhhbs9bz-libcxx-21.1.6+apple-sdk-26.4/include/c++/v1/__algorithm/lexicographical_compare.h:14:
In file included from /nix/store/h28z2rfy0mq7szq17sdw2asxzhhbs9bz-libcxx-21.1.6+apple-sdk-26.4/include/c++/v1/__algorithm/mismatch.h:15:
In file included from /nix/store/h28z2rfy0mq7szq17sdw2asxzhhbs9bz-libcxx-21.1.6+apple-sdk-26.4/include/c++/v1/__algorithm/simd_utils.h:14:
/nix/store/h28z2rfy0mq7szq17sdw2asxzhhbs9bz-libcxx-21.1.6+apple-sdk-26.4/include/c++/v1/__bit/countl.h:28:10: error: use of undeclared identifier &#x27;__builtin_clzg&#x27;
   28 |   return __builtin_clzg(__t, numeric_limits&lt;_Tp&gt;::digits);
      |          ^
/nix/store/h28z2rfy0mq7szq17sdw2asxzhhbs9bz-libcxx-21.1.6+apple-sdk-26.4/include/c++/v1/__hash_table:166:79: note: in instantiation of function template specialization &#x27;std::__countl_zero&lt;unsigned long&gt;&#x27; requested here
  166 |   return __n &lt; 2 ? __n : (size_t(1) &lt;&lt; (numeric_limits&lt;size_t&gt;::digits - std::__countl_zero(__n - 1)));
      |                                                                               ^
10 errors generated.</pre>

tests.cc-wrapper.llvmTests.llvmPackages_18.libcxx
<pre>  -L/nix/store/pspb88jhff838h6dadfr5415cavazc3m-libresolv-93/lib
  -L/nix/store/hz8fj3ghpwifpwb3qif5bwqcilynh7vw-libsbuf-14.1.0/lib
  -L/nix/store/r95vfr4pv5aik7i0x3wxknki4xg6npkm-libutil-73/lib
  -L/nix/store/lln9zwnjsz71fhsdba05q5p2cz1kxdxi-libcxx-18.1.8/lib
  -L/nix/store/f4w5qy87hh7yj33i4lbcd9fy9113nibq-compiler-rt-libc-18.1.8/lib
  -L/nix/store/jk7dsfjs2i6d1jgchzxlv8083dhl20rh-libiconv-113/lib
  -L/nix/store/pspb88jhff838h6dadfr5415cavazc3m-libresolv-93/lib
  -L/nix/store/hz8fj3ghpwifpwb3qif5bwqcilynh7vw-libsbuf-14.1.0/lib
  -L/nix/store/r95vfr4pv5aik7i0x3wxknki4xg6npkm-libutil-73/lib
  -L/nix/store/5xn9pq7m5wkjgr7ml9n6pyw8jrh7g57g-libSystem-B/lib
  -L/nix/store/bmpqw1lbhhv15alvmbvvr0v0v1mr6yg2-clang-18.1.8-lib/lib
  -L/nix/store/lln9zwnjsz71fhsdba05q5p2cz1kxdxi-libcxx-18.1.8/lib
  cxx-main.o
  /nix/store/lln9zwnjsz71fhsdba05q5p2cz1kxdxi-libcxx-18.1.8/lib/libc++.a
  -lSystem
  /nix/store/y843qsafms1gahnjym0mzv44vsg2jmqd-clang-wrapper-18.1.8/resource-root/lib/darwin/libclang_rt.osx.a
extra flags after to /nix/store/waa07y3kxzy5wvn5xs5ylib1w0w2f92s-cctools-binutils-darwin-1010.6/bin/ld:
  &#x27;&#x27;
ok
/nix/store/4swa26bj0914al771z43c0xb4y8a2zbj-stdenv-darwin/setup: line 1848: 79382 Segmentation fault: 11     /nix/store/w5nrqj6ryqqxgrxflsr6v3z6ms3qn85h-exec/bin/exec ./cxx-main-static</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 10 packages failed to build:

- c2ffi
- cpp-netlib
- postgresql14Packages.omnigres
- postgresql15Packages.omnigres
- postgresql16Packages.omnigres
- postgresqlPackages.omnigres (postgresql17Packages.omnigres)
- postgresql18Packages.omnigres
- tests.cc-wrapper.llvmTests.llvmPackages_18.clang
- tests.cc-wrapper.llvmTests.llvmPackages_18.libcxx
- tests.cc-wrapper.supported

  :white_check_mark: 12 packages built:

- ante
- bitwarden-desktop
- clang_18 (llvmPackages_18.clang, llvmPackages_18.systemLibcxxClang)
- llvmPackages_18.clang-tools
- llvmPackages_18.clangUseLLVM
- llvmPackages_18.compiler-rt (llvmPackages_18.compiler-rt-libc)
- llvmPackages_18.libcxxClang
- llvmPackages_18.libcxxStdenv
- llvmPackages_18.libstdcxxClang
- llvmPackages_18.stdenv
- odin
- ols

---

Error logs: `aarch64-darwin`

c2ffi
<pre>      |        ^
/nix/store/i37q3dpd0wqclijpx1wspig9nf8waj4x-libcxx-21.1.6+apple-sdk-26.4/include/c++/v1/__algorithm/sort.h:951:8: note: in instantiation of function template specialization &#x27;std::sort&lt;std::__wrap_iter&lt;llvm::StringLiteral *&gt;, std::__less&lt;void, void&gt;&gt;&#x27; requested here
  951 |   std::sort(__first, __last, __less&lt;&gt;());
      |        ^
/nix/store/qi60qhvwvrxy3ws5kb7q1wwvr6jn7klq-llvm-18.1.8-dev/include/llvm/ADT/STLExtras.h:1665:10: note: in instantiation of function template specialization &#x27;std::sort&lt;std::__wrap_iter&lt;llvm::StringLiteral *&gt;&gt;&#x27; requested here
 1665 |     std::sort(Start, End);
      |          ^
/nix/store/qi60qhvwvrxy3ws5kb7q1wwvr6jn7klq-llvm-18.1.8-dev/include/llvm/ADT/STLExtras.h:1670:9: note: in instantiation of function template specialization &#x27;llvm::sort&lt;std::__wrap_iter&lt;llvm::StringLiteral *&gt;&gt;&#x27; requested here
 1670 |   llvm::sort(adl_begin(C), adl_end(C));
      |         ^
/nix/store/037rp8lxji2icmn0wfpc72ms0iynv90x-clang-18.1.8-dev/include/clang/StaticAnalyzer/Core/AnalyzerOptions.h:279:13: note: in instantiation of function template specialization &#x27;llvm::sort&lt;std::vector&lt;llvm::StringLiteral&gt; &amp;&gt;&#x27; requested here
  279 |       llvm::sort(AnalyzerConfigCmdFlags);
      |             ^
/nix/store/i37q3dpd0wqclijpx1wspig9nf8waj4x-libcxx-21.1.6+apple-sdk-26.4/include/c++/v1/__bit/countl.h:26:57: note: candidate template ignored: substitution failure [with _Tp = unsigned long]
   26 | _LIBCPP_HIDE_FROM_ABI _LIBCPP_CONSTEXPR_SINCE_CXX14 int __countl_zero(_Tp __t) _NOEXCEPT {
      |                                                         ^
1 warning and 11 errors generated.
make[2]: *** [CMakeFiles/c2ffi.dir/build.make:79: CMakeFiles/c2ffi.dir/src/AST.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:252: CMakeFiles/c2ffi.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

cpp-netlib
<pre>      |                                          ^
/nix/build/nix-10750-4038225961/source/boost/network/protocol/http/server/impl/parsers.ipp:63:3: note: in instantiation of function template specialization &#x27;boost::spirit::qi::parse&lt;boost::u8_to_u32_iterator&lt;std::__wrap_iter&lt;const char *&gt;&gt;, boost::proto::exprns_::expr&lt;boost::proto::tagns_::tag::shift_right, boost::proto::argsns_::list2&lt;const boost::proto::exprns_::expr&lt;boost::proto::tagns_::tag::dereference, boost::proto::argsns_::list1&lt;const boost::proto::exprns_::expr&lt;boost::proto::tagns_::tag::shift_right, boost::proto::argsns_::list2&lt;const boost::proto::exprns_::expr&lt;boost::proto::tagns_::tag::shift_right, boost::proto::argsns_::list2&lt;const boost::proto::exprns_::expr&lt;boost::proto::tagns_::tag::shift_right, boost::proto::argsns_::list2&lt;const boost::proto::exprns_::expr&lt;boost::proto::tagns_::tag::unary_plus, boost::proto::argsns_::list1&lt;const boost::proto::exprns_::expr&lt;boost::proto::tagns_::tag::minus, boost::proto::argsns_::list2&lt;const boost::proto::exprns_::expr&lt;boost::proto::tagns_::tag::bitwise_or, boost::proto::argsns_::list2&lt;const boost::proto::exprns_::expr&lt;boost::proto::tagns_::tag::terminal, boost::proto::argsns_::term&lt;boost::spirit::tag::char_code&lt;boost::spirit::tag::alnum, boost::spirit::char_encoding::standard&gt;&gt;, 0&gt; &amp;, const boost::proto::exprns_::expr&lt;boost::proto::tagns_::tag::terminal, boost::proto::argsns_::term&lt;boost::spirit::tag::char_code&lt;boost::spirit::tag::punct, boost::spirit::char_encoding::standard&gt;&gt;, 0&gt; &amp;&gt;, 2&gt; &amp;, boost::proto::exprns_::expr&lt;boost::proto::tagns_::tag::terminal, boost::proto::argsns_::term&lt;const char &amp;&gt;, 0&gt;&gt;, 2&gt; &amp;&gt;, 1&gt; &amp;, const boost::proto::exprns_::expr&lt;boost::proto::tagns_::tag::terminal, boost::proto::argsns_::term&lt;boost::spirit::terminal_ex&lt;boost::spirit::tag::lit, boost::fusion::vector&lt;const char (&amp;)[3]&gt;&gt;&gt;, 0&gt; &amp;&gt;, 2&gt; &amp;, const boost::proto::exprns_::expr&lt;boost::proto::tagns_::tag::subscript, boost::proto::argsns_::list2&lt;boost::spirit::terminal&lt;boost::spirit::tag::stateful_tag&lt;std::basic_string&lt;unsigned int&gt;, boost::spirit::tag::as&gt;&gt; &amp;, const boost::proto::exprns_::expr&lt;boost::proto::tagns_::tag::unary_plus, boost::proto::argsns_::list1&lt;const boost::proto::exprns_::expr&lt;boost::proto::tagns_::tag::minus, boost::proto::argsns_::list2&lt;const boost::proto::exprns_::expr&lt;boost::proto::tagns_::tag::minus, boost::proto::argsns_::list2&lt;const boost::proto::exprns_::expr&lt;boost::proto::tagns_::tag::bitwise_or, boost::proto::argsns_::list2&lt;const boost::proto::exprns_::expr&lt;boost::proto::tagns_::tag::bitwise_or, boost::proto::argsns_::list2&lt;const boost::proto::exprns_::expr&lt;boost::proto::tagns_::tag::terminal, boost::proto::argsns_::term&lt;boost::spirit::tag::char_code&lt;boost::spirit::tag::alnum, boost::spirit::char_encoding::unicode&gt;&gt;, 0&gt; &amp;, const boost::proto::exprns_::expr&lt;boost::proto::tagns_::tag::terminal, boost::proto::argsns_::term&lt;boost::spirit::tag::char_code&lt;boost::spirit::tag::space, boost::spirit::char_encoding::standard&gt;&gt;, 0&gt; &amp;&gt;, 2&gt; &amp;, const boost::proto::exprns_::expr&lt;boost::proto::tagns_::tag::terminal, boost::proto::argsns_::term&lt;boost::spirit::tag::char_code&lt;boost::spirit::tag::punct, boost::spirit::char_encoding::standard&gt;&gt;, 0&gt; &amp;&gt;, 2&gt; &amp;, boost::proto::exprns_::expr&lt;boost::proto::tagns_::tag::terminal, boost::proto::argsns_::term&lt;const char &amp;&gt;, 0&gt;&gt;, 2&gt; &amp;, boost::proto::exprns_::expr&lt;boost::proto::tagns_::tag::terminal, boost::proto::argsns_::term&lt;const char &amp;&gt;, 0&gt;&gt;, 2&gt; &amp;&gt;, 1&gt; &amp;&gt;, 2&gt; &amp;&gt;, 2&gt; &amp;, const boost::proto::exprns_::expr&lt;boost::proto::tagns_::tag::terminal, boost::proto::argsns_::term&lt;boost::spirit::terminal_ex&lt;boost::spirit::tag::lit, boost::fusion::vector&lt;const char (&amp;)[3]&gt;&gt;&gt;, 0&gt; &amp;&gt;, 2&gt; &amp;&gt;, 1&gt; &amp;, const boost::proto::exprns_::expr&lt;boost::proto::tagns_::tag::terminal, boost::proto::argsns_::term&lt;boost::spirit::terminal_ex&lt;boost::spirit::tag::lit, boost::fusion::vector&lt;const char (&amp;)[3]&gt;&gt;&gt;, 0&gt; &amp;&gt;, 2&gt;, std::vector&lt;boost::network::http::request_header_narrow&gt;&gt;&#x27; requested here
   63 |   parse(begin, end,
      |   ^
/nix/store/i37q3dpd0wqclijpx1wspig9nf8waj4x-libcxx-21.1.6+apple-sdk-26.4/include/c++/v1/__fwd/string.h:24:8: note: &#x27;char_traits&lt;unsigned int&gt;&#x27; has been explicitly marked deprecated here
   24 | struct _LIBCPP_DEPRECATED_(
      |        ^
/nix/store/i37q3dpd0wqclijpx1wspig9nf8waj4x-libcxx-21.1.6+apple-sdk-26.4/include/c++/v1/__config:555:53: note: expanded from macro &#x27;_LIBCPP_DEPRECATED_&#x27;
  555 | #      define _LIBCPP_DEPRECATED_(m) __attribute__((__deprecated__(m)))
      |                                                     ^
2 warnings and 6 errors generated.
make[2]: *** [libs/network/src/CMakeFiles/cppnetlib-server-parsers.dir/build.make:82: libs/network/src/CMakeFiles/cppnetlib-server-parsers.dir/server_request_parsers_impl.cpp.o] Error 1
make[2]: Leaving directory &#x27;/nix/build/nix-10750-4038225961/source/build&#x27;
make[1]: *** [CMakeFiles/Makefile2:147: libs/network/src/CMakeFiles/cppnetlib-server-parsers.dir/all] Error 2
6 errors generated.
make[2]: *** [libs/network/src/CMakeFiles/cppnetlib-uri.dir/build.make:82: libs/network/src/CMakeFiles/cppnetlib-uri.dir/uri/uri.cpp.o] Error 1
make[2]: Leaving directory &#x27;/nix/build/nix-10750-4038225961/source/build&#x27;
make[1]: *** [CMakeFiles/Makefile2:115: libs/network/src/CMakeFiles/cppnetlib-uri.dir/all] Error 2
make[1]: Leaving directory &#x27;/nix/build/nix-10750-4038225961/source/build&#x27;
make: *** [Makefile:149: all] Error 2</pre>

postgresql14Packages.omnigres
<pre>      |        ^
/nix/build/nix-10750-4038225942/source/misc/inja/inja.hpp:2457:12: note: in instantiation of function template specialization &#x27;std::sort&lt;nlohmann::detail::iter_impl&lt;nlohmann::basic_json&lt;&gt;&gt;&gt;&#x27; requested here
 2457 |       std::sort(result_ptr-&gt;begin(), result_ptr-&gt;end());
      |            ^
/nix/store/i37q3dpd0wqclijpx1wspig9nf8waj4x-libcxx-21.1.6+apple-sdk-26.4/include/c++/v1/__bit/countl.h:26:57: note: candidate template ignored: substitution failure [with _Tp = unsigned long]
   26 | _LIBCPP_HIDE_FROM_ABI _LIBCPP_CONSTEXPR_SINCE_CXX14 int __countl_zero(_Tp __t) _NOEXCEPT {
      |                                                         ^
[  3%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/lib/fy-token.c.o
[  3%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/lib/fy-types.c.o
[  3%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/lib/fy-utf8.c.o
[  3%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/lib/fy-utils.c.o
[  5%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/lib/fy-walk.c.o
2 warnings generated.
[  5%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/xxhash/xxhash.c.o
[  5%] Linking C static library libfyaml.a
[  5%] Built target fyaml
16 errors generated.
make[2]: *** [misc/inja/CMakeFiles/inja.dir/build.make:79: misc/inja/CMakeFiles/inja.dir/inja.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1820: misc/inja/CMakeFiles/inja.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>

postgresql15Packages.omnigres
<pre>  951 |   std::sort(__first, __last, __less&lt;&gt;());
      |        ^
/nix/build/nix-10750-4038225945/source/misc/inja/inja.hpp:2457:12: note: in instantiation of function template specialization &#x27;std::sort&lt;nlohmann::detail::iter_impl&lt;nlohmann::basic_json&lt;&gt;&gt;&gt;&#x27; requested here
 2457 |       std::sort(result_ptr-&gt;begin(), result_ptr-&gt;end());
      |            ^
/nix/store/i37q3dpd0wqclijpx1wspig9nf8waj4x-libcxx-21.1.6+apple-sdk-26.4/include/c++/v1/__bit/countl.h:26:57: note: candidate template ignored: substitution failure [with _Tp = unsigned long]
   26 | _LIBCPP_HIDE_FROM_ABI _LIBCPP_CONSTEXPR_SINCE_CXX14 int __countl_zero(_Tp __t) _NOEXCEPT {
      |                                                         ^
[  3%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/lib/fy-types.c.o
[  3%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/lib/fy-utf8.c.o
[  3%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/lib/fy-utils.c.o
[  5%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/lib/fy-walk.c.o
2 warnings generated.
[  5%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/xxhash/xxhash.c.o
[  5%] Linking C static library libfyaml.a
[  5%] Built target fyaml
16 errors generated.
make[2]: *** [misc/inja/CMakeFiles/inja.dir/build.make:79: misc/inja/CMakeFiles/inja.dir/inja.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1820: misc/inja/CMakeFiles/inja.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>

postgresql16Packages.omnigres
<pre>  951 |   std::sort(__first, __last, __less&lt;&gt;());
      |        ^
/nix/build/nix-10750-4038225946/source/misc/inja/inja.hpp:2457:12: note: in instantiation of function template specialization &#x27;std::sort&lt;nlohmann::detail::iter_impl&lt;nlohmann::basic_json&lt;&gt;&gt;&gt;&#x27; requested here
 2457 |       std::sort(result_ptr-&gt;begin(), result_ptr-&gt;end());
      |            ^
/nix/store/i37q3dpd0wqclijpx1wspig9nf8waj4x-libcxx-21.1.6+apple-sdk-26.4/include/c++/v1/__bit/countl.h:26:57: note: candidate template ignored: substitution failure [with _Tp = unsigned long]
   26 | _LIBCPP_HIDE_FROM_ABI _LIBCPP_CONSTEXPR_SINCE_CXX14 int __countl_zero(_Tp __t) _NOEXCEPT {
      |                                                         ^
[  3%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/lib/fy-types.c.o
[  3%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/lib/fy-utf8.c.o
[  3%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/lib/fy-utils.c.o
[  5%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/lib/fy-walk.c.o
2 warnings generated.
[  5%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/xxhash/xxhash.c.o
[  5%] Linking C static library libfyaml.a
[  5%] Built target fyaml
16 errors generated.
make[2]: *** [misc/inja/CMakeFiles/inja.dir/build.make:79: misc/inja/CMakeFiles/inja.dir/inja.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1820: misc/inja/CMakeFiles/inja.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>

postgresqlPackages.omnigres
<pre>  951 |   std::sort(__first, __last, __less&lt;&gt;());
      |        ^
/nix/build/nix-10750-4038225953/source/misc/inja/inja.hpp:2457:12: note: in instantiation of function template specialization &#x27;std::sort&lt;nlohmann::detail::iter_impl&lt;nlohmann::basic_json&lt;&gt;&gt;&gt;&#x27; requested here
 2457 |       std::sort(result_ptr-&gt;begin(), result_ptr-&gt;end());
      |            ^
/nix/store/i37q3dpd0wqclijpx1wspig9nf8waj4x-libcxx-21.1.6+apple-sdk-26.4/include/c++/v1/__bit/countl.h:26:57: note: candidate template ignored: substitution failure [with _Tp = unsigned long]
   26 | _LIBCPP_HIDE_FROM_ABI _LIBCPP_CONSTEXPR_SINCE_CXX14 int __countl_zero(_Tp __t) _NOEXCEPT {
      |                                                         ^
[  3%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/lib/fy-types.c.o
[  3%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/lib/fy-utf8.c.o
[  3%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/lib/fy-utils.c.o
[  5%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/lib/fy-walk.c.o
2 warnings generated.
[  5%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/xxhash/xxhash.c.o
[  5%] Linking C static library libfyaml.a
[  5%] Built target fyaml
16 errors generated.
make[2]: *** [misc/inja/CMakeFiles/inja.dir/build.make:79: misc/inja/CMakeFiles/inja.dir/inja.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1820: misc/inja/CMakeFiles/inja.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>

postgresql18Packages.omnigres
<pre>  951 |   std::sort(__first, __last, __less&lt;&gt;());
      |        ^
/nix/build/nix-10750-4038225954/source/misc/inja/inja.hpp:2457:12: note: in instantiation of function template specialization &#x27;std::sort&lt;nlohmann::detail::iter_impl&lt;nlohmann::basic_json&lt;&gt;&gt;&gt;&#x27; requested here
 2457 |       std::sort(result_ptr-&gt;begin(), result_ptr-&gt;end());
      |            ^
/nix/store/i37q3dpd0wqclijpx1wspig9nf8waj4x-libcxx-21.1.6+apple-sdk-26.4/include/c++/v1/__bit/countl.h:26:57: note: candidate template ignored: substitution failure [with _Tp = unsigned long]
   26 | _LIBCPP_HIDE_FROM_ABI _LIBCPP_CONSTEXPR_SINCE_CXX14 int __countl_zero(_Tp __t) _NOEXCEPT {
      |                                                         ^
[  3%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/lib/fy-types.c.o
[  3%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/lib/fy-utf8.c.o
[  3%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/lib/fy-utils.c.o
[  5%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/lib/fy-walk.c.o
[  5%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/xxhash/xxhash.c.o
2 warnings generated.
[  5%] Linking C static library libfyaml.a
[  5%] Built target fyaml
16 errors generated.
make[2]: *** [misc/inja/CMakeFiles/inja.dir/build.make:79: misc/inja/CMakeFiles/inja.dir/inja.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1820: misc/inja/CMakeFiles/inja.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>

tests.cc-wrapper.llvmTests.llvmPackages_18.clang
<pre>/nix/store/i37q3dpd0wqclijpx1wspig9nf8waj4x-libcxx-21.1.6+apple-sdk-26.4/include/c++/v1/__bit/countr.h:26:63: note: candidate template ignored: substitution failure [with _Tp = __storage_type]
   26 | [[__nodiscard__]] _LIBCPP_HIDE_FROM_ABI _LIBCPP_CONSTEXPR int __countr_zero(_Tp __t) _NOEXCEPT {
      |                                                               ^
In file included from /nix/store/lm7bpsys535kxfljlkpw23l9k3rvbsgl-cxx-main.cc:1:
In file included from /nix/store/i37q3dpd0wqclijpx1wspig9nf8waj4x-libcxx-21.1.6+apple-sdk-26.4/include/c++/v1/iostream:45:
In file included from /nix/store/i37q3dpd0wqclijpx1wspig9nf8waj4x-libcxx-21.1.6+apple-sdk-26.4/include/c++/v1/ios:228:
In file included from /nix/store/i37q3dpd0wqclijpx1wspig9nf8waj4x-libcxx-21.1.6+apple-sdk-26.4/include/c++/v1/__locale:28:
In file included from /nix/store/i37q3dpd0wqclijpx1wspig9nf8waj4x-libcxx-21.1.6+apple-sdk-26.4/include/c++/v1/string:654:
In file included from /nix/store/i37q3dpd0wqclijpx1wspig9nf8waj4x-libcxx-21.1.6+apple-sdk-26.4/include/c++/v1/string_view:951:
In file included from /nix/store/i37q3dpd0wqclijpx1wspig9nf8waj4x-libcxx-21.1.6+apple-sdk-26.4/include/c++/v1/algorithm:1873:
In file included from /nix/store/i37q3dpd0wqclijpx1wspig9nf8waj4x-libcxx-21.1.6+apple-sdk-26.4/include/c++/v1/__algorithm/lexicographical_compare.h:14:
In file included from /nix/store/i37q3dpd0wqclijpx1wspig9nf8waj4x-libcxx-21.1.6+apple-sdk-26.4/include/c++/v1/__algorithm/mismatch.h:15:
In file included from /nix/store/i37q3dpd0wqclijpx1wspig9nf8waj4x-libcxx-21.1.6+apple-sdk-26.4/include/c++/v1/__algorithm/simd_utils.h:14:
/nix/store/i37q3dpd0wqclijpx1wspig9nf8waj4x-libcxx-21.1.6+apple-sdk-26.4/include/c++/v1/__bit/countl.h:28:10: error: use of undeclared identifier &#x27;__builtin_clzg&#x27;
   28 |   return __builtin_clzg(__t, numeric_limits&lt;_Tp&gt;::digits);
      |          ^
/nix/store/i37q3dpd0wqclijpx1wspig9nf8waj4x-libcxx-21.1.6+apple-sdk-26.4/include/c++/v1/__hash_table:166:79: note: in instantiation of function template specialization &#x27;std::__countl_zero&lt;unsigned long&gt;&#x27; requested here
  166 |   return __n &lt; 2 ? __n : (size_t(1) &lt;&lt; (numeric_limits&lt;size_t&gt;::digits - std::__countl_zero(__n - 1)));
      |                                                                               ^
10 errors generated.</pre>

tests.cc-wrapper.llvmTests.llvmPackages_18.libcxx
<pre>  -L/nix/store/p4lp3xq4imd1qzqh08x8vcq2zfhi7rca-libresolv-93/lib
  -L/nix/store/3r9in20wx4a44zsl9w4zrj0bvhbaylk8-libsbuf-14.1.0/lib
  -L/nix/store/rc9xga34lhavrc95lfbpmcvln61z2s7v-libutil-73/lib
  -L/nix/store/pcldbz1r919ba8lvkv4wklia6lqxpv9j-libcxx-18.1.8/lib
  -L/nix/store/7240ba6rm6iakavgc6a3cl3wi2hxynnb-compiler-rt-libc-18.1.8/lib
  -L/nix/store/wjb6smwmv8cynnr776j01kjjzdks1863-libiconv-113/lib
  -L/nix/store/p4lp3xq4imd1qzqh08x8vcq2zfhi7rca-libresolv-93/lib
  -L/nix/store/3r9in20wx4a44zsl9w4zrj0bvhbaylk8-libsbuf-14.1.0/lib
  -L/nix/store/rc9xga34lhavrc95lfbpmcvln61z2s7v-libutil-73/lib
  -L/nix/store/y7k7r9xlbp370zxvrybafsp5j2y03b7s-libSystem-B/lib
  -L/nix/store/51gjpkjd25amz31hz1z7da1crayk10n7-clang-18.1.8-lib/lib
  -L/nix/store/pcldbz1r919ba8lvkv4wklia6lqxpv9j-libcxx-18.1.8/lib
  cxx-main.o
  /nix/store/pcldbz1r919ba8lvkv4wklia6lqxpv9j-libcxx-18.1.8/lib/libc++.a
  -lSystem
  /nix/store/q82vihgk8yjvzpm03vvr3rc155swxplq-clang-wrapper-18.1.8/resource-root/lib/darwin/libclang_rt.osx.a
extra flags after to /nix/store/z61v8rpy6ammvikrpcihn3ij8rrqk0bz-cctools-binutils-darwin-1010.6/bin/ld:
  &#x27;&#x27;
ok
/nix/store/ykmz1d94rsxmp39iyvwlccx571i58sfv-stdenv-darwin/setup: line 1848: 41834 Segmentation fault: 11     /nix/store/ci1m3hqskbfqcjv9h740ax3baksm2gsq-exec/bin/exec ./cxx-main-static</pre>
