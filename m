From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrct2: 0.4.26 -> 0.4.28
Date: Fri, 10 Oct 2025 01:35:12 +0000
Message-ID: <448537.c3387989976@nixpkgs.nixlore.dev>
In-Reply-To: <448537@nixpkgs.nixlore.dev>
References: <448537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448537#issuecomment-3387989976
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also failing on latest unstable commit https://github.com/keenanweaver/nixpkgs/commit/2e1338b2ea19bbc9c275d1b8a0916c3aa616a071. Wonder what changed.
```
└─>nix build github:keenanweaver/nixpkgs/openrct2-test-fix#openrct2 --impure
error: builder for '/nix/store/7zr7f1386vgfldk175lfk42h0ry34l1j-openrct2-0.4.27.drv' failed with exit code 2;
       last 50 log lines:
       >       |                                                                wchar_t
       > /nix/store/j7nvp5651w4ibr4i2gl4dfx1gmjnvp1x-nlohmann_json-3.12.0/include/nlohmann/detail/conversions/from_json.hpp:544:21: error: expected primary-expression before '(' token
       >   544 |     p = std_fs::path(std::u8string_view(reinterpret_cast<const char8_t*>(s.data()), s.size()));
       >       |                     ^
       > /nix/store/j7nvp5651w4ibr4i2gl4dfx1gmjnvp1x-nlohmann_json-3.12.0/include/nlohmann/detail/conversions/from_json.hpp:544:27: error: 'u8string_view' is not a member of 'std'; did you mean 'wstring_view'?
       >   544 |     p = std_fs::path(std::u8string_view(reinterpret_cast<const char8_t*>(s.data()), s.size()));
       >       |                           ^~~~~~~~~~~~~
       >       |                           wstring_view
       > /nix/store/j7nvp5651w4ibr4i2gl4dfx1gmjnvp1x-nlohmann_json-3.12.0/include/nlohmann/detail/conversions/from_json.hpp:544:64: error: expected '>' before 'char8_t'
       >   544 |     p = std_fs::path(std::u8string_view(reinterpret_cast<const char8_t*>(s.data()), s.size()));
       >       |                                                                ^~~~~~~
       > /nix/store/j7nvp5651w4ibr4i2gl4dfx1gmjnvp1x-nlohmann_json-3.12.0/include/nlohmann/detail/conversions/from_json.hpp:544:64: error: expected '(' before 'char8_t'
       >   544 |     p = std_fs::path(std::u8string_view(reinterpret_cast<const char8_t*>(s.data()), s.size()));
       >       |                                                                ^~~~~~~
       >       |                                                                (
       > /nix/store/j7nvp5651w4ibr4i2gl4dfx1gmjnvp1x-nlohmann_json-3.12.0/include/nlohmann/detail/conversions/from_json.hpp:544:72: error: expected primary-expression before '>' token
       >   544 |     p = std_fs::path(std::u8string_view(reinterpret_cast<const char8_t*>(s.data()), s.size()));
       >       |                                                                        ^
       > [  6%] Building CXX object CMakeFiles/libopenrct2.dir/src/openrct2/actions/LandRaiseAction.cpp.o
       > In file included from /nix/store/j7nvp5651w4ibr4i2gl4dfx1gmjnvp1x-nlohmann_json-3.12.0/include/nlohmann/adl_serializer.hpp:15:
       > /nix/store/j7nvp5651w4ibr4i2gl4dfx1gmjnvp1x-nlohmann_json-3.12.0/include/nlohmann/detail/conversions/to_json.hpp: In function 'void nlohmann::json_abi_v3_12_0::detail::to_json(BasicJsonType&, const std::filesystem::__cxx11::path&)':
       > /nix/store/j7nvp5651w4ibr4i2gl4dfx1gmjnvp1x-nlohmann_json-3.12.0/include/nlohmann/detail/conversions/to_json.hpp:447:16: error: 'u8string' in namespace 'std' does not name a type
       >   447 |     const std::u8string s = p.u8string();
       >       |                ^~~~~~~~
       > /nix/store/j7nvp5651w4ibr4i2gl4dfx1gmjnvp1x-nlohmann_json-3.12.0/include/nlohmann/detail/conversions/to_json.hpp:26:1: note: 'std::u8string' is defined in header '<string>'; this is probably fixable by adding '#include <string>'
       >    25 | #include <nlohmann/detail/iterators/iteration_proxy.hpp>
       >   +++ |+#include <string>
       >    26 | #include <nlohmann/detail/meta/cpp_future.hpp>
       > /nix/store/j7nvp5651w4ibr4i2gl4dfx1gmjnvp1x-nlohmann_json-3.12.0/include/nlohmann/detail/conversions/to_json.hpp:448:21: error: 's' was not declared in this scope
       >   448 |     j = std::string(s.begin(), s.end());
       >       |                     ^
       > [  7%] Building CXX object CMakeFiles/libopenrct2.dir/src/openrct2/actions/LandSetHeightAction.cpp.o
       > [  7%] Building CXX object CMakeFiles/libopenrct2.dir/src/openrct2/actions/LandSetRightsAction.cpp.o
       > [  7%] Building CXX object CMakeFiles/libopenrct2.dir/src/openrct2/actions/LandSmoothAction.cpp.o
       > [  7%] Building CXX object CMakeFiles/libopenrct2.dir/src/openrct2/actions/LargeSceneryPlaceAction.cpp.o
       > [  7%] Building CXX object CMakeFiles/libopenrct2.dir/src/openrct2/actions/LargeSceneryRemoveAction.cpp.o
       > [  7%] Building CXX object CMakeFiles/libopenrct2.dir/src/openrct2/actions/LargeScenerySetColourAction.cpp.o
       > [  8%] Building CXX object CMakeFiles/libopenrct2.dir/src/openrct2/actions/LoadOrQuitAction.cpp.o
       > [  8%] Building CXX object CMakeFiles/libopenrct2.dir/src/openrct2/actions/MapChangeSizeAction.cpp.o
       > [  8%] Building CXX object CMakeFiles/libopenrct2.dir/src/openrct2/actions/MazePlaceTrackAction.cpp.o
       > [  8%] Building CXX object CMakeFiles/libopenrct2.dir/src/openrct2/actions/MazeSetTrackAction.cpp.o
       > [  8%] Building CXX object CMakeFiles/libopenrct2.dir/src/openrct2/actions/NetworkModifyGroupAction.cpp.o
       > [  8%] Building CXX object CMakeFiles/libopenrct2.dir/src/openrct2/actions/ParkEntrancePlaceAction.cpp.o
       > [  8%] Building CXX object CMakeFiles/libopenrct2.dir/src/openrct2/actions/ParkEntranceRemoveAction.cpp.o
       > [  9%] Building CXX object CMakeFiles/libopenrct2.dir/src/openrct2/actions/ParkMarketingAction.cpp.o
       > make[2]: *** [CMakeFiles/libopenrct2.dir/build.make:79: CMakeFiles/libopenrct2.dir/src/openrct2/AssetPack.cpp.o] Error 1
       > make[2]: *** Waiting for unfinished jobs....
       > make[2]: *** [CMakeFiles/libopenrct2.dir/build.make:331: CMakeFiles/libopenrct2.dir/src/openrct2/Version.cpp.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:95: CMakeFiles/libopenrct2.dir/all] Error 2
       > make: *** [Makefile:136: all] Error 2
       For full logs, run:
         nix log /nix/store/7zr7f1386vgfldk175lfk42h0ry34l1j-openrct2-0.4.27.drv
```
