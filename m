From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hiredis: 1.2.0 -> 1.3.0, adopt
Date: Fri, 15 May 2026 13:41:18 +0000
Message-ID: <517392.r4298549938@nixpkgs.nixlore.dev>
In-Reply-To: <517392@nixpkgs.nixlore.dev>
References: <517392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517392#pullrequestreview-4298549938
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Build failure of libjson-rpc-cpp is unrelated, because the [same error](https://hydra.nixos.org/build/327027322) appears already on Hydra.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 517392`
Commit: `1bb4c6be164ea1aa78987c7bf41605508a95d553`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- oven-media-engine

  :x: 1 package failed to build:

- libjson-rpc-cpp

  :white_check_mark: 34 packages built:

- alive2
- ccache
- ccache.man
- ccacheStdenv
- ccacheWrapper
- collectd
- gawk-with-extensions
- gawkextlib.redis
- gvm-libs
- hiredis
- luanti
- luanti-server
- ntopng
- ollama-vulkan
- opensmtpd-table-redis
- openvas-scanner
- php82Extensions.relay
- php83Extensions.relay
- php84Extensions.relay
- php85Extensions.relay
- postgresql14Packages.pg-gvm
- postgresql15Packages.pg-gvm
- postgresql16Packages.pg-gvm
- postgresql17Packages.pg-gvm
- postgresql18Packages.pg-gvm
- redis-plus-plus
- rsyslog
- suricata
- syslogng
- syslogng.man
- unbound-full
- unbound-full.lib
- unbound-full.man
- webdis

---

Error logs: `x86_64-linux`

libjson-rpc-cpp
<pre>[ 38%] Building CXX object src/stubgenerator/CMakeFiles/libjsonrpcstub.dir/client/pyclientstubgenerator.cpp.o
[ 39%] Building CXX object src/stubgenerator/CMakeFiles/libjsonrpcstub.dir/codegenerator.cpp.o
[ 41%] Building CXX object src/stubgenerator/CMakeFiles/libjsonrpcstub.dir/helper/cpphelper.cpp.o
[ 42%] Building CXX object src/stubgenerator/CMakeFiles/libjsonrpcstub.dir/server/cppserverstubgenerator.cpp.o
[ 43%] Building CXX object src/stubgenerator/CMakeFiles/libjsonrpcstub.dir/stubgenerator.cpp.o
[ 45%] Building CXX object src/stubgenerator/CMakeFiles/libjsonrpcstub.dir/stubgeneratorfactory.cpp.o
[ 46%] Linking CXX shared library ../../lib/libjsonrpccpp-stub.so
[ 46%] Built target libjsonrpcstub
[ 46%] Built target manpage
[ 47%] Building CXX object src/stubgenerator/CMakeFiles/jsonrpcstub.dir/main.cpp.o
[ 49%] Linking CXX executable ../../bin/jsonrpcstub
/nix/store/p2vkw5s89ff1fs2d2rxqxiqil9s0jpcm-binutils-2.46/bin/ld.bfd: ../../lib/libjsonrpccpp-common.so.1.4.1: undefined reference to `Json::Value::operator[](char const*)&#x27;
/nix/store/p2vkw5s89ff1fs2d2rxqxiqil9s0jpcm-binutils-2.46/bin/ld.bfd: ../../lib/libjsonrpccpp-common.so.1.4.1: undefined reference to `Json::Value::isMember(char const*) const&#x27;
/nix/store/p2vkw5s89ff1fs2d2rxqxiqil9s0jpcm-binutils-2.46/bin/ld.bfd: ../../lib/libjsonrpccpp-common.so.1.4.1: undefined reference to `Json::Value::operator[](std::__cxx11::basic_string&lt;char, std::char_traits&lt;char&gt;, std::allocator&lt;char&gt; &gt; const&amp;) const&#x27;
/nix/store/p2vkw5s89ff1fs2d2rxqxiqil9s0jpcm-binutils-2.46/bin/ld.bfd: ../../lib/libjsonrpccpp-common.so.1.4.1: undefined reference to `Json::Value::isMember(std::__cxx11::basic_string&lt;char, std::char_traits&lt;char&gt;, std::allocator&lt;char&gt; &gt; const&amp;) const&#x27;
/nix/store/p2vkw5s89ff1fs2d2rxqxiqil9s0jpcm-binutils-2.46/bin/ld.bfd: ../../lib/libjsonrpccpp-common.so.1.4.1: undefined reference to `Json::Value::operator[](std::__cxx11::basic_string&lt;char, std::char_traits&lt;char&gt;, std::allocator&lt;char&gt; &gt; const&amp;)&#x27;
collect2: error: ld returned 1 exit status
make[2]: *** [src/stubgenerator/CMakeFiles/jsonrpcstub.dir/build.make:105: bin/jsonrpcstub] Error 1
make[1]: *** [CMakeFiles/Makefile2:402: src/stubgenerator/CMakeFiles/jsonrpcstub.dir/all] Error 2
make: *** [Makefile:166: all] Error 2</pre>

Reviewed-by: panicgh <panicgh@users.noreply.github.com>
