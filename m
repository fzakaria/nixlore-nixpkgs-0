From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: folly (x86_64-darwin)
Date: Mon, 29 Jun 2026 12:41:09 +0000
Message-ID: <490461.c4832685185@nixpkgs.nixlore.dev>
In-Reply-To: <490461@nixpkgs.nixlore.dev>
References: <490461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490461#issuecomment-4832685185
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also broken on aarch64-darwin now:
```
[709/1312] Building CXX object CMakeFiles/memory_uninitialized_memory_hacks_test.dir/folly/memory/test/UninitializedMemoryHacksTest.cpp.o
FAILED: [code=1] CMakeFiles/memory_uninitialized_memory_hacks_test.dir/folly/memory/test/UninitializedMemoryHacksTest.cpp.o
/nix/store/l32bv33wqwkj2l1y8dp5x6h9r3q9im77-clang-wrapper-21.1.8/bin/clang++ -DBOOST_ATOMIC_DYN_LINK -DBOOST_ATOMIC_NO_LIB -DBOOST_CHRONO_DYN_LINK -DBOOST_CHRONO_NO_LIB -DBOOST_CONTAINER_DYN_LINK -DBOOST_CONTAINER_NO_LIB -D>
In file included from /private/tmp/nix-build-folly-2026.01.19.00.drv-0/source/folly/memory/test/UninitializedMemoryHacksTest.cpp:17:
/private/tmp/nix-build-folly-2026.01.19.00.drv-0/source/folly/memory/UninitializedMemoryHacks.h:351:3: error: use of undeclared identifier '__sanitizer_annotate_contiguous_container'
  351 |   __sanitizer_annotate_contiguous_container(
      |   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/private/tmp/nix-build-folly-2026.01.19.00.drv-0/source/folly/memory/UninitializedMemoryHacks.h:149:13: note: in instantiation of function template specialization 'folly::detail::unsafeVectorSetLargerSize<char>' requested h>
  149 |     detail::unsafeVectorSetLargerSize(v, n);
      |             ^
/private/tmp/nix-build-folly-2026.01.19.00.drv-0/source/folly/memory/test/UninitializedMemoryHacksTest.cpp:79:10: note: in instantiation of function template specialization 'folly::resizeWithoutInitialization<char, void>' r>
   79 |   folly::resizeWithoutInitialization(target, newSize);
      |          ^
/private/tmp/nix-build-folly-2026.01.19.00.drv-0/source/folly/memory/test/UninitializedMemoryHacksTest.cpp:180:9: note: in instantiation of function template specialization 'doResizeWithoutInit<std::vector<char>>' requested>
  180 |         doResizeWithoutInit(target, valid, j);
      |         ^
/private/tmp/nix-build-folly-2026.01.19.00.drv-0/source/folly/memory/test/UninitializedMemoryHacksTest.cpp:290:3: note: in instantiation of function template specialization 'testSimple<std::vector<char>>' requested here
  290 |   testSimple<std::vector<char>>();
      |   ^
In file included from /private/tmp/nix-build-folly-2026.01.19.00.drv-0/source/folly/memory/test/UninitializedMemoryHacksTest.cpp:17:
/private/tmp/nix-build-folly-2026.01.19.00.drv-0/source/folly/memory/UninitializedMemoryHacks.h:351:3: error: use of undeclared identifier '__sanitizer_annotate_contiguous_container'
  351 |   __sanitizer_annotate_contiguous_container(
      |   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/private/tmp/nix-build-folly-2026.01.19.00.drv-0/source/folly/memory/UninitializedMemoryHacks.h:149:13: note: in instantiation of function template specialization 'folly::detail::unsafeVectorSetLargerSize<unsigned char>' re>
  149 |     detail::unsafeVectorSetLargerSize(v, n);
      |             ^
/private/tmp/nix-build-folly-2026.01.19.00.drv-0/source/folly/memory/test/UninitializedMemoryHacksTest.cpp:79:10: note: in instantiation of function template specialization 'folly::resizeWithoutInitialization<unsigned char,>
   79 |   folly::resizeWithoutInitialization(target, newSize);
      |          ^
/private/tmp/nix-build-folly-2026.01.19.00.drv-0/source/folly/memory/test/UninitializedMemoryHacksTest.cpp:180:9: note: in instantiation of function template specialization 'doResizeWithoutInit<std::vector<unsigned char>>' >
  180 |         doResizeWithoutInit(target, valid, j);
      |         ^
/private/tmp/nix-build-folly-2026.01.19.00.drv-0/source/folly/memory/test/UninitializedMemoryHacksTest.cpp:294:3: note: in instantiation of function template specialization 'testSimple<std::vector<unsigned char>>' requested>
  294 |   testSimple<std::vector<uint8_t>>();
      |   ^
In file included from /private/tmp/nix-build-folly-2026.01.19.00.drv-0/source/folly/memory/test/UninitializedMemoryHacksTest.cpp:17:
/private/tmp/nix-build-folly-2026.01.19.00.drv-0/source/folly/memory/UninitializedMemoryHacks.h:351:3: error: use of undeclared identifier '__sanitizer_annotate_contiguous_container'
  351 |   __sanitizer_annotate_contiguous_container(
      |   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/private/tmp/nix-build-folly-2026.01.19.00.drv-0/source/folly/memory/UninitializedMemoryHacks.h:149:13: note: in instantiation of function template specialization 'folly::detail::unsafeVectorSetLargerSize<int>' requested he>
  149 |     detail::unsafeVectorSetLargerSize(v, n);
      |             ^
/private/tmp/nix-build-folly-2026.01.19.00.drv-0/source/folly/memory/test/UninitializedMemoryHacksTest.cpp:79:10: note: in instantiation of function template specialization 'folly::resizeWithoutInitialization<int, void>' re>
   79 |   folly::resizeWithoutInitialization(target, newSize);
      |          ^
/private/tmp/nix-build-folly-2026.01.19.00.drv-0/source/folly/memory/test/UninitializedMemoryHacksTest.cpp:180:9: note: in instantiation of function template specialization 'doResizeWithoutInit<std::vector<int>>' requested >
  180 |         doResizeWithoutInit(target, valid, j);
      |         ^
/private/tmp/nix-build-folly-2026.01.19.00.drv-0/source/folly/memory/test/UninitializedMemoryHacksTest.cpp:298:3: note: in instantiation of function template specialization 'testSimple<std::vector<int>>' requested here
  298 |   testSimple<std::vector<int>>();
      |   ^
3 errors generated.
[710/1312] Building CXX object CMakeFiles/net_detail_socket_file_descriptor_map_test.dir/folly/net/detail/test/SocketFileDescriptorMapTest.cpp.o
[711/1312] Building CXX object CMakeFiles/memory_arena_test.dir/folly/memory/test/ArenaTest.cpp.o
[712/1312] Building CXX object CMakeFiles/portability_constexpr_test.dir/folly/portability/test/ConstexprTest.cpp.o
[713/1312] Building CXX object CMakeFiles/portability_libgen_test.dir/folly/portability/test/LibgenTest.cpp.o
[714/1312] Building CXX object CMakeFiles/portability_pthread_test.dir/folly/portability/test/PThreadTest.cpp.o
[715/1312] Building CXX object CMakeFiles/portability_filesystem_test.dir/folly/portability/test/FilesystemTest.cpp.o
[716/1312] Building CXX object CMakeFiles/memory_thread_cached_arena_test.dir/folly/memory/test/ThreadCachedArenaTest.cpp.o
[717/1312] Building CXX object CMakeFiles/portability_openssl_portability_test.dir/folly/portability/test/OpenSSLPortabilityTest.cpp.o
[718/1312] Building CXX object CMakeFiles/lang_to_ascii_benchmark.dir/folly/lang/test/ToAsciiBench.cpp.o
ninja: build stopped: subcommand failed.
```
