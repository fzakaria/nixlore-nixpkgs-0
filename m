From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] poco: 1.14.2 -> 1.15.1, adopt
Date: Fri, 20 Mar 2026 16:47:13 +0000
Message-ID: <501671.c4099524145@nixpkgs.nixlore.dev>
In-Reply-To: <501671@nixpkgs.nixlore.dev>
References: <501671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501671#issuecomment-4099524145
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 501671`
Commit: `befca2916c076d5d6216aeda85b29cac94f3d606`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- ioq3-scion
- murmur
- quake3arena
- quake3arena-hires

  :white_check_mark: 15 packages built:

- collabora-online
- craftos-pc
- ioquake3
- mumble
- mumble_overlay
- nixpkgs-manual
- poco
- poco.dev
- pothos
- projectm-sdl-cpp
- quake3demo
- quake3demo-hires
- sanjuuni
- vscode-extensions.jackmacwindows.craftos-pc
- wahay

---

Error logs: `x86_64-linux`

ioq3-scion
<pre>In file included from code/tools/lcc/src/dag.c:1:
code/tools/lcc/src/c.h:648:1: error: &#x27;constexpr&#x27; used with &#x27;extern&#x27;
  648 | extern Tree constexpr(int);
      | ^~~~~~
code/tools/lcc/src/c.h:648:23: error: expected identifier or &#x27;(&#x27; before &#x27;int&#x27;
  648 | extern Tree constexpr(int);
      |                       ^~~
make[2]: *** [Makefile:1791: build/release-linux-x86_64/tools/rcc/bytecode.o] Error 1
code/tools/lcc/src/dag.c: In function &#x27;emitcode&#x27;:
code/tools/lcc/src/dag.c:521:32: warning: this &#x27;if&#x27; clause does not guard... [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wmisleading-indentation-Wmisleading-indentation8;;]
  521 |                 case Label:    if (cp-&gt;u.forest)
      |                                ^~
code/tools/lcc/src/dag.c:522:60: note: ...this statement, but the latter is misleadingly indented as if it were guarded by the &#x27;if&#x27;
  522 |                                 (*IR-&gt;emit)(cp-&gt;u.forest); break;
      |                                                            ^~~~~
make[2]: *** [Makefile:1791: build/release-linux-x86_64/tools/rcc/dag.o] Error 1
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [Makefile:1639: targets] Error 2
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:1550: release] Error 2</pre>

murmur
<pre>[9/18] Automatic MOC for target shared
[10/18] Building CXX object src/CMakeFiles/shared.dir/MumbleUDP.pb.cc.o
[11/18] Building CXX object src/CMakeFiles/shared.dir/Mumble.pb.cc.o
[12/18] Building CXX object src/CMakeFiles/shared.dir/Unity/unity_0_cxx.cxx.o
FAILED: [code=1] src/CMakeFiles/shared.dir/Unity/unity_0_cxx.cxx.o
/nix/store/hb2bs5fg5wkm04x565737qd5nh2hy5nk-gcc-wrapper-15.2.0/bin/g++ -DMUMBLE_BUILD_YEAR=1980 -DMUMBLE_TARGET_ARCH=\&quot;x64\&quot; -DMUMBLE_TARGET_OS=\&quot;linux\&quot; -DMUMBLE_VERSION=1.5.857 -DMUMBLE_VERSION_MAJOR=1 -DMUMBLE_VERSION_MINOR=5 -DMUMBLE_VERSION_PATCH=857 -DPROTOBUF_USE_DLLS -DQT_CORE_LIB -DQT_NETWORK_LIB -DQT_NO_DEBUG -DQT_RESTRICTED_CAST_FROM_ASCII -DQT_USE_FAST_CONCATENATION -DQT_USE_FAST_OPERATOR_PLUS -DQT_XML_LIB -DTRACY_ON_DEMAND -DUSE_QSSLDIFFIEHELLMANPARAMETERS -D_USE_MATH_DEFINES -I/build/source/build/src/shared_autogen/include -I/build/source/build -I/build/source/src -I/build/source/build/src -I/build/source/3rdparty/arc4random -isystem /nix/store/p4528rg1paav0h16n82g238abqm1ss7w-qtbase-5.15.18-dev/include/QtCore -isystem /nix/store/p4528rg1paav0h16n82g238abqm1ss7w-qtbase-5.15.18-dev/./mkspecs/linux-g++ -isystem /nix/store/p4528rg1paav0h16n82g238abqm1ss7w-qtbase-5.15.18-dev/include/QtNetwork -isystem /nix/store/p4528rg1paav0h16n82g238abqm1ss7w-qtbase-5.15.18-dev/include/QtXml -isystem /build/source/3rdparty/tracy/public -O3 -DNDEBUG -std=c++17 -flto=auto -fno-fat-lto-objects -fPIC -fvisibility=hidden -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -Werror -Wall -Wpedantic -Wextra -Wconversion -Wsign-conversion -fsigned-char -O3 -fPIC -MD -MT src/CMakeFiles/shared.dir/Unity/unity_0_cxx.cxx.o -MF src/CMakeFiles/shared.dir/Unity/unity_0_cxx.cxx.o.d -o src/CMakeFiles/shared.dir/Unity/unity_0_cxx.cxx.o -c /build/source/build/src/CMakeFiles/shared.dir/Unity/unity_0_cxx.cxx
In file included from /build/source/build/src/CMakeFiles/shared.dir/Unity/unity_0_cxx.cxx:28:
/build/source/src/MumbleProtocol.cpp: In function &#x27;std::size_t Mumble::Protocol::encodeProtobuf(const google::protobuf::Message&amp;, std::vector&lt;unsigned char&gt;&amp;, std::size_t, std::size_t, bool)&#x27;:
/build/source/src/MumbleProtocol.cpp:57:48: error: ignoring return value of &#x27;bool google::protobuf::MessageLite::SerializePartialToArray(void*, int) const&#x27;, declared with attribute &#x27;nodiscard&#x27; [-Werror=unused-result]
   57 |                 message.SerializePartialToArray(buffer.data() + offset, static_cast&lt; int &gt;(serializedSize));
      |                 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/m6q48f6svqnfbvyqkis60a6vw5ww0v57-protobuf-34.0/include/google/protobuf/generated_message_tctable_decl.h:24,
                 from /build/source/build/src/MumbleUDP.pb.h:24,
                 from /build/source/src/MumbleProtocol.h:9,
                 from /build/source/src/MumbleProtocol.cpp:6:
/nix/store/m6q48f6svqnfbvyqkis60a6vw5ww0v57-protobuf-34.0/include/google/protobuf/message_lite.h:774:44: note: declared here
  774 |   PROTOBUF_FUTURE_ADD_EARLY_NODISCARD bool SerializePartialToArray(
      |                                            ^~~~~~~~~~~~~~~~~~~~~~~
cc1plus: all warnings being treated as errors
ninja: build stopped: subcommand failed.</pre>
