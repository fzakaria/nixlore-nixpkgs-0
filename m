From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_7: fix bazelDeps hash
Date: Wed, 31 Dec 2025 17:03:58 +0000
Message-ID: <475668.c3702524471@nixpkgs.nixlore.dev>
In-Reply-To: <475668@nixpkgs.nixlore.dev>
References: <475668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475668#issuecomment-3702524471
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that even with this change, at least one package that depends on it seem broken (on master only, not on unstable):
```
      |                   ^~~~~~~~~~~~~~
external/zlib/deflate.c: In function 'deflate_fast':
external/zlib/deflate.c:1877:19: warning: old-style function definition [-Wold-style-definition]
 1877 | local block_state deflate_fast(s, flush)
      |                   ^~~~~~~~~~~~
external/zlib/deflate.c: In function 'deflate_slow':
external/zlib/deflate.c:1979:19: warning: old-style function definition [-Wold-style-definition]
 1979 | local block_state deflate_slow(s, flush)
      |                   ^~~~~~~~~~~~
external/zlib/deflate.c: In function 'deflate_rle':
external/zlib/deflate.c:2110:19: warning: old-style function definition [-Wold-style-definition]
 2110 | local block_state deflate_rle(s, flush)
      |                   ^~~~~~~~~~~
external/zlib/deflate.c: In function 'deflate_huff':
external/zlib/deflate.c:2184:19: warning: old-style function definition [-Wold-style-definition]
 2184 | local block_state deflate_huff(s, flush)
      |                   ^~~~~~~~~~~~
[630 / 1,198] Compiling absl/time/internal/cctz/src/time_zone_info.cc [for tool]; 1s linux-sandbox ... (25 actions, 23 running)
[653 / 1,198] Compiling absl/time/internal/cctz/src/time_zone_info.cc; 2s linux-sandbox ... (24 actions, 23 running)
[680 / 1,198] Compiling absl/strings/internal/charconv_bigint.cc [for tool]; 1s linux-sandbox ... (24 actions, 23 running)
[701 / 1,198] Compiling absl/strings/internal/str_format/float_conversion.cc [for tool]; 1s linux-sandbox ... (24 actions, 23 running)
[725 / 1,198] Compiling absl/strings/internal/cord_rep_btree.cc [for tool]; 2s linux-sandbox ... (25 actions, 24 running)
[749 / 1,198] Compiling absl/log/internal/vlog_config.cc; 1s linux-sandbox ... (24 actions, 23 running)
[769 / 1,198] Compiling absl/container/internal/raw_hash_set.cc [for tool]; 1s linux-sandbox ... (25 actions, 23 running)
[783 / 1,198] Compiling absl/strings/cord.cc [for tool]; 1s linux-sandbox ... (24 actions, 23 running)
INFO: From Compiling src/google/protobuf/compiler/rust/relative_path.cc:
external/com_google_protobuf/src/google/protobuf/compiler/rust/relative_path.cc: In member function 'std::string google::protobuf::compiler::rust::RelativePath::Relative(const google::protobuf::compiler::rust::RelativePath&) const':
external/com_google_protobuf/src/google/protobuf/compiler/rust/relative_path.cc:66:21: warning: comparison of integer expressions of different signedness: 'int' and 'std::vector<std::basic_string_view<char> >::size_type' {aka 'long unsigned int'} [-Wsign-compare]
   66 |   for (int i = 0; i < current_segments.size(); ++i) {
      |                   ~~^~~~~~~~~~~~~~~~~~~~~~~~~
ERROR: /build/output/external/com_google_absl/absl/flags/BUILD.bazel:175:11: Compiling absl/flags/reflection.cc failed: (Exit 1): gcc failed: error executing CppCompile command (from target @@com_google_absl//absl/flags:reflection) /nix/store/r9wbjib6xxjkyb9yvjvrkl4sq61i2lyn-gcc-wrapper-15.2.0/bin/gcc -U_FORTIFY_SOURCE -fstack-protector -Wall -Wunused-but-set-parameter -Wno-free-nonheap-object -fno-omit-frame-pointer '-std=c++14' ... (remaining 35 arguments skipped)

Use --sandbox_debug to see verbose messages from the sandbox and retain the sandbox build root for debugging
In file included from /nix/store/qarrb8yfby1yyypm32vabzgxgq3w41ma-gcc-15.2.0/include/c++/15.2.0/cassert:46,
                 from external/com_google_absl/absl/container/internal/container_memory.h:18,
                 from external/com_google_absl/absl/container/flat_hash_map.h:40,
                 from external/com_google_absl/absl/flags/reflection.h:29,
                 from external/com_google_absl/absl/flags/reflection.cc:16:
external/com_google_absl/absl/container/internal/container_memory.h: In function 'void* absl::lts_20240116::container_internal::Allocate(Alloc*, size_t)':
external/com_google_absl/absl/container/internal/container_memory.h:66:27: error: 'uintptr_t' does not name a type [-Wtemplate-body]
   66 |   assert(reinterpret_cast<uintptr_t>(p) % Alignment == 0 &&
      |                           ^~~~~~~~~
external/com_google_absl/absl/container/internal/container_memory.h:31:1: note: 'uintptr_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
   30 | #include "absl/utility/utility.h"
  +++ |+#include <cstdint>
   31 | 
[800 / 1,198] Compiling absl/strings/cord.cc [for tool]; 2s linux-sandbox ... (21 actions running)
Target //generator:protoc-gen-js failed to build
Use --verbose_failures to see the command lines of failed build steps.
INFO: Elapsed time: 16.753s, Critical Path: 2.69s
INFO: 821 processes: 534 internal, 287 linux-sandbox.
ERROR: Build did NOT complete successfully

error: Cannot build '/nix/store/xmn8h3s30dpy4fpn0aax4gy239v3mcny-protoc-gen-js-3.21.4.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/qm6cx3wn97jy1j2cwxryqj72qixzcp0k-protoc-gen-js-3.21.4
       Last 25 log lines:
       >    66 |   for (int i = 0; i < current_segments.size(); ++i) {
       >       |                   ~~^~~~~~~~~~~~~~~~~~~~~~~~~
       > ERROR: /build/output/external/com_google_absl/absl/flags/BUILD.bazel:175:11: Compiling absl/flags/reflection.cc failed: (Exit 1): gcc failed: error executing CppCompile command (from target @@com_google_absl//absl/flags:reflection) /nix/store/r9wbjib6xxjkyb9yvjvrkl4sq61i2lyn-gcc-wrapper-15.2.0/bin/gcc -U_FORTIFY_SOURCE -fstack-protector -Wall -Wunused-but-set-parameter -Wno-free-nonheap-object -fno-omit-frame-pointer '-std=c++14' ... (remaining 35 arguments skipped)
       >
       > Use --sandbox_debug to see verbose messages from the sandbox and retain the sandbox build root for debugging
       > In file included from /nix/store/qarrb8yfby1yyypm32vabzgxgq3w41ma-gcc-15.2.0/include/c++/15.2.0/cassert:46,
       >                  from external/com_google_absl/absl/container/internal/container_memory.h:18,
       >                  from external/com_google_absl/absl/container/flat_hash_map.h:40,
       >                  from external/com_google_absl/absl/flags/reflection.h:29,
       >                  from external/com_google_absl/absl/flags/reflection.cc:16:
       > external/com_google_absl/absl/container/internal/container_memory.h: In function 'void* absl::lts_20240116::container_internal::Allocate(Alloc*, size_t)':
       > external/com_google_absl/absl/container/internal/container_memory.h:66:27: error: 'uintptr_t' does not name a type [-Wtemplate-body]
       >    66 |   assert(reinterpret_cast<uintptr_t>(p) % Alignment == 0 &&
       >       |                           ^~~~~~~~~
       > external/com_google_absl/absl/container/internal/container_memory.h:31:1: note: 'uintptr_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
       >    30 | #include "absl/utility/utility.h"
       >   +++ |+#include <cstdint>
       >    31 |
       > [800 / 1,198] Compiling absl/strings/cord.cc [for tool]; 2s linux-sandbox ... (21 actions running)
       > Target //generator:protoc-gen-js failed to build
       > Use --verbose_failures to see the command lines of failed build steps.
       > INFO: Elapsed time: 16.753s, Critical Path: 2.69s
       > INFO: 821 processes: 534 internal, 287 linux-sandbox.
       > ERROR: Build did NOT complete successfully
       > 
       For full logs, run:
         nix log /nix/store/xmn8h3s30dpy4fpn0aax4gy239v3mcny-protoc-gen-js-3.21.4.drv

```
