From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folly: fix ASAN detection (unbreaks aarch64-darwin)
Date: Sun, 24 May 2026 21:35:47 +0000
Message-ID: <523139.c4530023976@nixpkgs.nixlore.dev>
In-Reply-To: <523139@nixpkgs.nixlore.dev>
References: <523139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523139#issuecomment-4530023976
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 523139 --additional-package folly.passthru.tests`
Commit: `3698fdf92f2213721271f38b701eefd3dc0fe17c`

---
### `aarch64-darwin`

  :x: 8 packages failed to build:

- edencommon
- fb303
- fbthrift
- folly.passthru.tests.django
- python313Packages.pywatchman (folly.passthru.tests.pywatchman)
- watchman (folly.passthru.tests.watchman)
- python314Packages.pywatchman
- rs-git-fsmonitor

  :white_check_mark: 4 packages built:

- fizz
- folly
- mvfst
- wangle

---

fbthrift
<pre>[223/595] Building CXX object thrift/lib/cpp2/CMakeFiles/thriftmetadata.dir/__/thrift/gen-cpp2/metadata_types_serialization.cpp.o
[224/595] Building CXX object thrift/lib/cpp2/CMakeFiles/thriftmetadata.dir/__/thrift/gen-cpp2/metadata_metadata.cpp.o
[225/595] Building CXX object thrift/lib/cpp2/CMakeFiles/thriftmetadata.dir/__/thrift/gen-cpp2/metadata_types_compact.cpp.o
[226/595] Building CXX object thrift/lib/cpp2/CMakeFiles/thriftmetadata.dir/gen/module_types_cpp.cpp.o
[227/595] Building CXX object thrift/lib/cpp2/CMakeFiles/thriftmetadata.dir/detail/Enum.cpp.o
[228/595] Building CXX object thrift/lib/cpp2/CMakeFiles/thriftmetadata.dir/dynamic/SerializableRecord.cpp.o
[229/595] Building CXX object thrift/lib/cpp2/CMakeFiles/thriftmetadata.dir/dynamic/SerializableTypeSystemBuilder.cpp.o
[230/595] Building CXX object thrift/lib/cpp2/CMakeFiles/thriftmetadata.dir/dynamic/TypeId.cpp.o
[231/595] Building CXX object thrift/lib/cpp2/CMakeFiles/thriftmetadata.dir/dynamic/TypeSystem.cpp.o
[232/595] Building CXX object thrift/lib/cpp2/CMakeFiles/thriftmetadata.dir/dynamic/TypeSystemTraits.cpp.o
FAILED: [code=1] thrift/lib/cpp2/CMakeFiles/thriftmetadata.dir/dynamic/TypeSystemTraits.cpp.o
/nix/store/l32bv33wqwkj2l1y8dp5x6h9r3q9im77-clang-wrapper-21.1.8/bin/clang++ -DBOOST_ATOMIC_DYN_LINK -DBOOST_ATOMIC_NO_LIB -DBOOST_CONTEXT_DYN_LINK -DBOOST_CONTEXT_NO_LIB -DBOOST_FILESYSTEM_DYN_LINK -DBOOST_FILESYSTEM_NO_LIB -DBOOST_PROGRAM_OPTIONS_DYN_LINK -DBOOST_PROGRAM_OPTIONS_NO_LIB -DBOOST_REGEX_DYN_LINK -DBOOST_REGEX_NO_LIB -DFMT_SHARED -DGFLAGS_IS_A_DLL=0 -DGLOG_USE_GLOG_EXPORT -DTHRIFT_HAVE_LIBSNAPPY=0 -Dthriftmetadata_EXPORTS -I/nix/var/nix/builds/nix-58585-2790865445/source/. -I/nix/var/nix/builds/nix-58585-2790865445/source/build -isystem /nix/store/0kg39naxfnj9jm6b2ldl1gzjhihi7n9r-double-conversion-3.3.1-dev/include -isystem /nix/store/n2g5hr9iy6ibq1riii1bh6hh5xgkam0b-fast-float-8.2.5/include -isystem /nix/store/rhcb4qvzh6w5q1a4l2w93cfyz1gdi2wh-libevent-2.1.12-dev/include -isystem /nix/store/cjq00g46pb3h4bcha16v85cs16g609wf-xz-5.8.3-dev/include -isystem /nix/store/1g7165j4p8aw0207r24f4mq916rydj93-lz4-1.10.0-dev/include -isystem /nix/store/h67qgy4hp6720152dn1nlqyaby2jsrix-libiberty-15.2.0-dev/include/libiberty -O3 -DNDEBUG -std=c++20 -arch arm64 -isysroot /nix/store/0p9q77zfnr32pmql2j2qb1had4wkq06m-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -mmacosx-version-min=14.0 -fPIC -MD -MT thrift/lib/cpp2/CMakeFiles/thriftmetadata.dir/dynamic/TypeSystemTraits.cpp.o -MF thrift/lib/cpp2/CMakeFiles/thriftmetadata.dir/dynamic/TypeSystemTraits.cpp.o.d -o thrift/lib/cpp2/CMakeFiles/thriftmetadata.dir/dynamic/TypeSystemTraits.cpp.o -c /nix/var/nix/builds/nix-58585-2790865445/source/thrift/lib/cpp2/dynamic/TypeSystemTraits.cpp
In file included from /nix/var/nix/builds/nix-58585-2790865445/source/thrift/lib/cpp2/dynamic/TypeSystemTraits.cpp:18:
In file included from /nix/var/nix/builds/nix-58585-2790865445/source/./thrift/lib/cpp2/type/Any.h:26:
/nix/var/nix/builds/nix-58585-2790865445/source/build/thrift/lib/thrift/gen-cpp2/any_rep_types.h:11:10: fatal error: &#x27;thrift/lib/thrift/gen-cpp2/type_types.h&#x27; file not found
   11 | #include &quot;thrift/lib/thrift/gen-cpp2/type_types.h&quot;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
[233/595] Building CXX object thrift/lib/cpp2/CMakeFiles/thriftmetadata.dir/dynamic/TypeSystemBuilder.cpp.o
ninja: build stopped: subcommand failed.</pre>
