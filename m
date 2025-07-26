From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {libmamba,mamba-cpp}: 2.1.1 -> 2.3.0
Date: Sat, 26 Jul 2025 15:02:45 +0000
Message-ID: <428612.c3122028894@nixpkgs.nixlore.dev>
In-Reply-To: <428612@nixpkgs.nixlore.dev>
References: <428612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428612#issuecomment-3122028894
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 428612`

Logs: https://github.com/marcin-serwin/nixpkgs-review-gha/actions/runs/16541015916

---
### `x86_64-linux`

  :x: 1 package failed to build:

- mamba-cpp

---

Error logs: `x86_64-linux`

mamba-cpp
<pre>      |     ^~~~~~~~~~~~~~~~~~~~~~
      |     MAMBA_DEPRECATED_CXX23
/nix/store/vf9y5iirdxlphgyd0dlaa9hvnv5lmnn1-libmamba-2.1.1/include/mamba/util/compare.hpp:78:5: error: 'MAMBA_DEPRECATED_CXX20' does not name a type; did you mean 'MAMBA_DEPRECATED_CXX23'?
   78 |     MAMBA_DEPRECATED_CXX20 constexpr bool cmp_greater_equal(T t, U u) noexcept
      |     ^~~~~~~~~~~~~~~~~~~~~~
      |     MAMBA_DEPRECATED_CXX23
/nix/store/vf9y5iirdxlphgyd0dlaa9hvnv5lmnn1-libmamba-2.1.1/include/mamba/util/string.hpp: In function 'UnaryFunction mamba::util::join_trunc_for_each(InputIt, InputIt, UnaryFunction, const Value&, const Value&, std::size_t, std::pair<long unsigned int, long unsigned int>)':
/nix/store/vf9y5iirdxlphgyd0dlaa9hvnv5lmnn1-libmamba-2.1.1/include/mamba/util/string.hpp:665:19: error: 'cmp_less_equal' is not a member of 'mamba::util'; did you mean 'std::cmp_less_equal'?
  665 |         if (util::cmp_less_equal(last - first, threshold))
      |                   ^~~~~~~~~~~~~~
In file included from /nix/store/zvp9p4f56s3086xv49brwjp5b515w2ra-cli11-2.5.0/include/CLI/impl/Encoding_inl.hpp:25,
                 from /nix/store/zvp9p4f56s3086xv49brwjp5b515w2ra-cli11-2.5.0/include/CLI/Encoding.hpp:54,
                 from /nix/store/zvp9p4f56s3086xv49brwjp5b515w2ra-cli11-2.5.0/include/CLI/CLI.hpp:18,
                 from /build/source/micromamba/src/completer.cpp:10:
/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gcc-14.3.0/include/c++/14.3.0/utility:167:5: note: 'std::cmp_less_equal' declared here
make[2]: *** [micromamba/CMakeFiles/mamba.dir/build.make:107: micromamba/CMakeFiles/mamba.dir/src/common_options.cpp.o] Error 1
make[2]: *** [micromamba/CMakeFiles/mamba.dir/build.make:93: micromamba/CMakeFiles/mamba.dir/src/clean.cpp.o] Error 1
make[2]: *** [micromamba/CMakeFiles/mamba.dir/build.make:121: micromamba/CMakeFiles/mamba.dir/src/completer.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:106: micromamba/CMakeFiles/mamba.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- mamba-cpp

---

Error logs: `aarch64-linux`

mamba-cpp
<pre>   16 |     MAMBA_DEPRECATED_CXX20 struct identity
      |     ^~~~~~~~~~~~~~~~~~~~~~
      |     MAMBA_DEPRECATED_CXX23
/nix/store/17l0bz292z1zn03wrpvxxj4ghvnqiazn-libmamba-2.1.1/include/mamba/util/functional.hpp:27:20: error: 'identity' has not been declared
   27 |     constexpr auto identity::operator()(T&& t) const noexcept -> T&&
      |                    ^~~~~~~~
/nix/store/17l0bz292z1zn03wrpvxxj4ghvnqiazn-libmamba-2.1.1/include/mamba/util/functional.hpp:27:67: error: non-member function 'constexpr T&& mamba::util::operator()(T&&)' cannot have cv-qualifier
   27 |     constexpr auto identity::operator()(T&& t) const noexcept -> T&&
      |                                                                   ^~
/nix/store/17l0bz292z1zn03wrpvxxj4ghvnqiazn-libmamba-2.1.1/include/mamba/util/functional.hpp:27:20: error: 'constexpr T&& mamba::util::operator()(T&&)' must be a member function
   27 |     constexpr auto identity::operator()(T&& t) const noexcept -> T&&
      |                    ^~~~~~~~
/nix/store/17l0bz292z1zn03wrpvxxj4ghvnqiazn-libmamba-2.1.1/include/mamba/util/flat_bool_expr_tree.hpp:169:40: error: 'identity' does not name a type
  169 |         template <typename UnaryFunc = identity>
      |                                        ^~~~~~~~
make[2]: *** [micromamba/CMakeFiles/mamba.dir/build.make:121: micromamba/CMakeFiles/mamba.dir/src/completer.cpp.o] Error 1
make[2]: *** [micromamba/CMakeFiles/mamba.dir/build.make:93: micromamba/CMakeFiles/mamba.dir/src/clean.cpp.o] Error 1
make[2]: *** [micromamba/CMakeFiles/mamba.dir/build.make:107: micromamba/CMakeFiles/mamba.dir/src/common_options.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:106: micromamba/CMakeFiles/mamba.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- mamba-cpp

---

Error logs: `x86_64-darwin`

mamba-cpp
<pre>In file included from /nix/build/nix-build-mamba-cpp-2.3.0.drv-5898-467088058/source/micromamba/src/common_options.hpp:12:
In file included from /nix/store/sjl29xdy3sc6gxvwwi493yi2g2dhmqxv-libmamba-2.1.1/include/mamba/api/configuration.hpp:14:
In file included from /nix/store/sjl29xdy3sc6gxvwwi493yi2g2dhmqxv-libmamba-2.1.1/include/mamba/api/configuration_impl.hpp:11:
In file included from /nix/store/sjl29xdy3sc6gxvwwi493yi2g2dhmqxv-libmamba-2.1.1/include/mamba/core/context.hpp:20:
In file included from /nix/store/sjl29xdy3sc6gxvwwi493yi2g2dhmqxv-libmamba-2.1.1/include/mamba/solver/request.hpp:13:
In file included from /nix/store/sjl29xdy3sc6gxvwwi493yi2g2dhmqxv-libmamba-2.1.1/include/mamba/specs/match_spec.hpp:22:
In file included from /nix/store/sjl29xdy3sc6gxvwwi493yi2g2dhmqxv-libmamba-2.1.1/include/mamba/specs/version_spec.hpp:19:
In file included from /nix/store/sjl29xdy3sc6gxvwwi493yi2g2dhmqxv-libmamba-2.1.1/include/mamba/util/flat_bool_expr_tree.hpp:17:
/nix/store/sjl29xdy3sc6gxvwwi493yi2g2dhmqxv-libmamba-2.1.1/include/mamba/util/functional.hpp:16:5: error: unknown type name 'MAMBA_DEPRECATED_CXX20'
   16 |     MAMBA_DEPRECATED_CXX20 struct identity
      |     ^
1 error generated.
make[2]: *** [micromamba/CMakeFiles/mamba.dir/build.make:79: micromamba/CMakeFiles/mamba.dir/src/activate.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
2 errors generated.
make[2]: *** [micromamba/CMakeFiles/mamba.dir/build.make:93: micromamba/CMakeFiles/mamba.dir/src/clean.cpp.o] Error 1
2 errors generated.
make[2]: *** [micromamba/CMakeFiles/mamba.dir/build.make:107: micromamba/CMakeFiles/mamba.dir/src/common_options.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:106: micromamba/CMakeFiles/mamba.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- mamba-cpp

---

Error logs: `aarch64-darwin`

mamba-cpp
<pre>In file included from /nix/build/nix-build-mamba-cpp-2.3.0.drv-5789-3708552770/source/micromamba/src/common_options.hpp:12:
In file included from /nix/store/ngfl586vl74lprlqglpdbaca3dhql1xj-libmamba-2.1.1/include/mamba/api/configuration.hpp:14:
In file included from /nix/store/ngfl586vl74lprlqglpdbaca3dhql1xj-libmamba-2.1.1/include/mamba/api/configuration_impl.hpp:11:
In file included from /nix/store/ngfl586vl74lprlqglpdbaca3dhql1xj-libmamba-2.1.1/include/mamba/core/context.hpp:20:
In file included from /nix/store/ngfl586vl74lprlqglpdbaca3dhql1xj-libmamba-2.1.1/include/mamba/solver/request.hpp:13:
In file included from /nix/store/ngfl586vl74lprlqglpdbaca3dhql1xj-libmamba-2.1.1/include/mamba/specs/match_spec.hpp:22:
In file included from /nix/store/ngfl586vl74lprlqglpdbaca3dhql1xj-libmamba-2.1.1/include/mamba/specs/version_spec.hpp:19:
In file included from /nix/store/ngfl586vl74lprlqglpdbaca3dhql1xj-libmamba-2.1.1/include/mamba/util/flat_bool_expr_tree.hpp:17:
/nix/store/ngfl586vl74lprlqglpdbaca3dhql1xj-libmamba-2.1.1/include/mamba/util/functional.hpp:16:5: error: unknown type name 'MAMBA_DEPRECATED_CXX20'
   16 |     MAMBA_DEPRECATED_CXX20 struct identity
      |     ^
1 error generated.
make[2]: *** [micromamba/CMakeFiles/mamba.dir/build.make:79: micromamba/CMakeFiles/mamba.dir/src/activate.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
2 errors generated.
make[2]: *** [micromamba/CMakeFiles/mamba.dir/build.make:93: micromamba/CMakeFiles/mamba.dir/src/clean.cpp.o] Error 1
2 errors generated.
make[2]: *** [micromamba/CMakeFiles/mamba.dir/build.make:107: micromamba/CMakeFiles/mamba.dir/src/common_options.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:106: micromamba/CMakeFiles/mamba.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
