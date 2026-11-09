From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgConfigCheckHook: fix pkg-config propagation
Date: Mon, 09 Nov 2026 10:37:45 +0000
Message-ID: <585253.c6737918939@nixpkgs.nixlore.dev>
In-Reply-To: <585253@nixpkgs.nixlore.dev>
References: <585253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585253#issuecomment-6737918939
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 585253 --tests`
Commit: `052fb81911191e79ccf93c46d0ec3bc5e7a43374`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- tlrender
- djv

  ✅ 10 tests built:

- pkgConfigCheckHook.tests.check-module
- pkgConfigCheckHook.tests.check-module-dev-output
- pkgConfigCheckHook.tests.check-modules
- pkgConfigCheckHook.tests.check-modules-no-structured-attrs
- pkgConfigCheckHook.tests.check-propagated-requires
- pkgConfigCheckHook.tests.dont-check-version
- pkgConfigCheckHook.tests.fail-empty-modules
- pkgConfigCheckHook.tests.fail-missing-module
- pkgConfigCheckHook.tests.fail-version-mismatch
- lunasvg.tests.cmake-config (pkgConfigCheckHook.tests.lunasvg.tests.cmake-config)

  ✅ 6 packages built:

- pkgConfigCheckHook
- lunasvg (pkgConfigCheckHook.tests.lunasvg)
- clickhouse-cpp
- vtm
- feather-tk
- hyperhdr

---

tlrender
<pre>/build/source/bin/tlplay/App.cpp:135:45: warning: &#x27;std::filesystem::__cxx11::path std::filesystem::__cxx11::u8path(const _Source&amp;) [with _Source = std::__cxx11::basic_string&lt;char&gt;; _Require = path; _CharT = char]&#x27; is deprecated: use &#x27;path((const char8_t*)&amp;*source)&#x27; instead [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  135 |                 open(std::filesystem::u8path(input));
      |                      ~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~
In file included from /nix/store/rp1zq1p0rjfdg99rb2cfs14871y6cqaj-gcc-16.2.0/include/c++/16.2.0/filesystem:55,
                 from /nix/store/zdamv2zjy287634642hsmkwjjs9xkj93-nlohmann_json-3.12.0/include/nlohmann/detail/meta/std_fs.hpp:22,
                 from /nix/store/zdamv2zjy287634642hsmkwjjs9xkj93-nlohmann_json-3.12.0/include/nlohmann/detail/conversions/from_json.hpp:30,
                 from /nix/store/zdamv2zjy287634642hsmkwjjs9xkj93-nlohmann_json-3.12.0/include/nlohmann/adl_serializer.hpp:14,
                 from /nix/store/zdamv2zjy287634642hsmkwjjs9xkj93-nlohmann_json-3.12.0/include/nlohmann/json.hpp:34,
                 from /build/source/lib/tlCore/Time.h:12,
                 from /build/source/lib/tlTimeline/TimeUnits.h:7,
                 from /build/source/bin/tlplay/App.h:7,
                 from /build/source/bin/tlplay/App.cpp:5:
/nix/store/rp1zq1p0rjfdg99rb2cfs14871y6cqaj-gcc-16.2.0/include/c++/16.2.0/bits/fs_path.h:847:5: note: declared here
  847 |     u8path(const _Source&amp; __source)
      |     ^~~~~~
make[2]: *** [bin/tlplay/CMakeFiles/tlplay.dir/build.make:121: bin/tlplay/CMakeFiles/tlplay.dir/FilesModel.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [bin/tlplay/CMakeFiles/tlplay.dir/build.make:149: bin/tlplay/CMakeFiles/tlplay.dir/MenuBar.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:690: bin/tlplay/CMakeFiles/tlplay.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>
