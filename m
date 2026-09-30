From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: perfetto
Date: Wed, 30 Sep 2026 08:49:04 +0000
Message-ID: <568538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/568538
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

`nix-build -A perfetto <nixpkgs>`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/347373772

### Relevant log output
```console
structuredAttrs is enabled
Using versionCheckHook
Running phase: unpackPhase
unpacking source archive /nix/store/wn374vhkj38mky6lmpwmcv64ns09vbz0-source
source root is source
Running phase: patchPhase
applying patch /nix/store/rn9wa9dm1xk12drdrmjm6mnwqwbagl88-e698e3903870da0317511334ee21d3ae830ecd66.patch?full_index=1
patching file gn/BUILD.gn
patching file gn/perfetto.gni
applying patch /nix/store/p46a7hz3f8bwvj1fkxq9b7cg6jbna6fz-5739344741e4b881952a2786f67355eefe0a2c8d.patch?full_index=1
patching file gn/BUILD.gn
patching file gn/perfetto.gni
applying patch /nix/store/lpj8fm4a1ma1hiij5w1lw2xcg3mnjz4c-25f6c94bf1321f61e63c7cd8d50b3b997b176ccb.patch?full_index=1
patching file src/traceconv/utils.h
applying patch /nix/store/ri57cjmnr8bssk8k9s19qqvk5nmv3j2x-38a4e881bec05dbf51a3defb66d7b201c2fd1ea1.patch?full_index=1
patching file gn/BUILD.gn
patching file gn/perfetto.gni
Hunk #1 succeeded at 479 (offset 6 lines).
applying patch /nix/store/qzldbsynn4qfw90sx7ljbkpq7n4f9whs-782904b123a369e8c16b91c6eeab093fd3b9343e.patch?full_index=1
patching file gn/BUILD.gn
patching file gn/perfetto.gni
Hunk #1 succeeded at 479 (offset 6 lines).
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
gn flags: enable_perfetto_etm_importer=false enable_perfetto_llvm_demangle=false enable_perfetto_trace_processor_percentile=false extra_ldflags=\"-Wl\,-rpath\,/nix/store/yp3phn0jncq9r0fgh4ivr96n6ylx4p2x-perfetto-58.3/lib\" is_clang=false is_debug=false is_system_compiler=true monolithic_binaries=false perfetto_use_pkgconfig=true perfetto_use_system_expat=true perfetto_use_system_linenoise=true perfetto_use_system_protobuf=true perfetto_use_system_re2=true perfetto_use_system_sqlite=true perfetto_use_system_zlib=true perfetto_use_system_zstd=true use_custom_libcxx=false
[32mDone. [0mMade 2420 targets from 376 files in 862ms
Running phase: buildPhase
build flags: -j2 perfetto traced_probes traced trace_processor_shell tracebox traceconv
[1/1287] ACTION //gn/standalone:check_build_deps(//gn/standalone/toolchain:gcc_like)
[2/1287] ACTION //gn:gen_buildflags(//gn/standalone/toolchain:gcc_like)
[3/1287] ACTION //src/base:version_gen_h(//gn/standalone/toolchain:gcc_like)
[4/1287] compile ../../src/base/base64.cc
[5/1287] compile ../../src/base/android_utils.cc
[6/1287] compile ../../src/base/crash_keys.cc
[7/1287] compile ../../src/base/ctrl_c_handler.cc
[8/1287] compile ../../src/base/cpu_info.cc
[9/1287] compile ../../src/base/dynamic_string_writer.cc
[10/1287] compile ../../src/base/event_fd.cc
[11/1287] compile ../../src/base/getopt_compat.cc
[12/1287] compile ../../src/base/intrusive_list.cc
[13/1287] compile ../../src/base/intrusive_tree.cc
[14/1287] compile ../../src/base/logging.cc
[15/1287] compile ../../src/base/file_utils.cc
[16/1287] compile ../../src/base/metatrace.cc
[17/1287] compile ../../src/base/paged_memory.cc
[18/1287] compile ../../src/base/pipe.cc
[19/1287] compile ../../src/base/rt_mutex.cc
[20/1287] compile ../../src/base/periodic_task.cc
[21/1287] compile ../../src/base/scoped_mmap.cc
[22/1287] compile ../../src/base/scoped_sched_boost.cc
[23/1287] compile ../../src/base/status.cc
[24/1287] compile ../../src/base/string_splitter.cc
[25/1287] compile ../../src/base/string_view.cc
[26/1287] compile ../../src/base/string_utils.cc
[27/1287] compile ../../src/base/string_view_splitter.cc
[28/1287] compile ../../src/base/thread_checker.cc
[29/1287] compile ../../src/base/temp_file.cc
[30/1287] compile ../../src/base/thread_utils.cc
[31/1287] compile ../../src/base/time.cc
[32/1287] compile ../../src/base/utils.cc
[33/1287] compile ../../src/base/uuid.cc
[34/1287] compile ../../src/base/virtual_destructors.cc
[35/1287] compile ../../src/base/waitable_event.cc
[36/1287] compile ../../src/base/weak_runner.cc
[37/1287] compile ../../src/base/watchdog_posix.cc
[38/1287] compile ../../src/base/thread_task_runner.cc
[39/1287] compile ../../src/base/lock_free_task_runner.cc
[40/1287] compile ../../src/base/subprocess.cc
[41/1287] compile ../../src/base/unix_task_runner.cc
[42/1287] compile ../../src/base/subprocess_windows.cc
[43/1287] compile ../../src/base/check_cpu_optimizations.cc
[44/1287] compile ../../src/base/default_platform.cc
[45/1287] compile ../../src/base/subprocess_posix.cc
[46/1287] compile ../../src/protozero/field.cc
[47/1287] compile ../../src/protozero/gen_field_helpers.cc
[48/1287] compile ../../src/protozero/message.cc
[49/1287] compile ../../src/protozero/message_arena.cc
[50/1287] compile ../../src/protozero/packed_repeated_fields.cc
[51/1287] compile ../../src/protozero/protoc_plugin/protozero_plugin.cc
FAILED: [code=1] obj/src/protozero/protoc_plugin/protozero_plugin.protozero_plugin.o 
g++ -MMD -MF obj/src/protozero/protoc_plugin/protozero_plugin.protozero_plugin.o.d -DNDEBUG -DPERFETTO_IMPLEMENTATION -DGOOGLE_PROTOBUF_NO_RTTI -DGOOGLE_PROTOBUF_NO_STATIC_INITIALIZER -I../.. -I../../src/profiling/memory/include -I../../include -Igen/build_config -Igen -fstrict-aliasing -Wformat -g -fPIC -fstack-protector-strong -fno-omit-frame-pointer -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -mbmi -mbmi2 -mavx2 -mpopcnt -mlzcnt -msse4.2 -Wall -Wextra -Wpedantic -fvisibility=hidden -O3 -fdata-sections -ffunction-sections -fPIE -DPROTOBUF_USE_DLLS -DNOMINMAX -I/nix/store/bkg6mg13fwkvqgrg4r18afqb610459h5-protobuf-36.2-dev/include -I/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include -Wno-deprecated-declarations -Wno-redundant-move -Wno-use-after-free -Wno-maybe-uninitialized -Wno-infinite-recursion -Wno-nonnull -fno-exceptions -fno-rtti -std=c++17      -c ../../src/protozero/protoc_plugin/protozero_plugin.cc -o obj/src/protozero/protoc_plugin/protozero_plugin.protozero_plugin.o
In file included from /nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/numeric/int128.h:41,
                 from /nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/strings/internal/str_format/arg.h:36,
                 from /nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/strings/str_format.h:84,
                 from /nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/crc/crc32c.h:32,
                 from /nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/crc/internal/crc_cord_state.h:23,
                 from /nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/strings/cord.h:82,
                 from /nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/status/internal/status_internal.h:32,
                 from /nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/status/status.h:68,
                 from /nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/status/internal/statusor_internal.h:24,
                 from /nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/status/statusor.h:52,
                 from /nix/store/bkg6mg13fwkvqgrg4r18afqb610459h5-protobuf-36.2-dev/include/google/protobuf/compiler/code_generator.h:23,
                 from ../../src/protozero/protoc_plugin/protozero_plugin.cc:25:
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/types/compare.h:60:12: error: 'partial_ordering' has not been declared in 'std'
   60 | using std::partial_ordering;
      |            ^~~~~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/types/compare.h:61:12: error: 'strong_ordering' has not been declared in 'std'
   61 | using std::strong_ordering;
      |            ^~~~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/types/compare.h:62:12: error: 'weak_ordering' has not been declared in 'std'
   62 | using std::weak_ordering;
      |            ^~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/types/compare.h:455:56: error: 'weak_ordering' in namespace 'absl' does not name a type
  455 | constexpr bool compare_result_as_less_than(const absl::weak_ordering r) {
      |                                                        ^~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/types/compare.h:469:17: error: 'weak_ordering' in namespace 'absl' does not name a type
  469 | constexpr absl::weak_ordering compare_result_as_ordering(const Int c) {
      |                 ^~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/types/compare.h:474:17: error: 'weak_ordering' in namespace 'absl' does not name a type
  474 | constexpr absl::weak_ordering compare_result_as_ordering(
      |                 ^~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/types/compare.h:484:17: error: 'weak_ordering' in namespace 'absl' does not name a type
  484 | constexpr absl::weak_ordering do_three_way_comparison(const Compare& compare,
      |                 ^~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/types/compare.h:493:17: error: 'weak_ordering' in namespace 'absl' does not name a type
  493 | constexpr absl::weak_ordering do_three_way_comparison(const Compare& compare,
      |                 ^~~~~~~~~~~~~
In file included from /nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:66,
                 from /nix/store/bkg6mg13fwkvqgrg4r18afqb610459h5-protobuf-36.2-dev/include/google/protobuf/extension_set.h:36,
                 from /nix/store/bkg6mg13fwkvqgrg4r18afqb610459h5-protobuf-36.2-dev/include/google/protobuf/descriptor.h:60,
                 from /nix/store/bkg6mg13fwkvqgrg4r18afqb610459h5-protobuf-36.2-dev/include/google/protobuf/compiler/code_generator_lite.h:17,
                 from /nix/store/bkg6mg13fwkvqgrg4r18afqb610459h5-protobuf-36.2-dev/include/google/protobuf/compiler/code_generator.h:25:
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:106:64: error: 'weak_ordering' is not a member of 'absl'
  106 |     std::is_convertible<compare_result_t<Compare, T, T>, absl::weak_ordering>;
      |                                                                ^~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:106:77: error: template argument 2 is invalid
  106 |     std::is_convertible<compare_result_t<Compare, T, T>, absl::weak_ordering>;
      |                                                                             ^
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:122:9: error: 'weak_ordering' in namespace 'absl' does not name a type
  122 |   absl::weak_ordering operator()(absl::string_view lhs,
      |         ^~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:127:9: error: 'weak_ordering' in namespace 'absl' does not name a type
  127 |   absl::weak_ordering operator()(const absl::Cord &lhs,
      |         ^~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:131:9: error: 'weak_ordering' in namespace 'absl' does not name a type
  131 |   absl::weak_ordering operator()(const absl::Cord &lhs,
      |         ^~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:135:9: error: 'weak_ordering' in namespace 'absl' does not name a type
  135 |   absl::weak_ordering operator()(absl::string_view lhs,
      |         ^~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:154:9: error: 'weak_ordering' in namespace 'absl' does not name a type
  154 |   absl::weak_ordering operator()(absl::string_view lhs,
      |         ^~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:159:9: error: 'weak_ordering' in namespace 'absl' does not name a type
  159 |   absl::weak_ordering operator()(const absl::Cord &lhs,
      |         ^~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:163:9: error: 'weak_ordering' in namespace 'absl' does not name a type
  163 |   absl::weak_ordering operator()(const absl::Cord &lhs,
      |         ^~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:167:9: error: 'weak_ordering' in namespace 'absl' does not name a type
  167 |   absl::weak_ordering operator()(absl::string_view lhs,
      |         ^~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:253:54: error: 'weak_ordering' is not a member of 'absl' [-Wtemplate-body]
  253 |                                                absl::weak_ordering>,
      |                                                      ^~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:253:67: error: template argument 2 is invalid [-Wtemplate-body]
  253 |                                                absl::weak_ordering>,
      |                                                                   ^
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:254:29: error: template argument 1 is invalid [-Wtemplate-body]
  254 |                          int> = 0>
      |                             ^
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:255:11: error: 'weak_ordering' in namespace 'absl' does not name a type [-Wtemplate-body]
  255 |     absl::weak_ordering operator()(const T& lhs, const U& rhs) const {
      |           ^~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h: In function 'constexpr bool absl::lts_20260817::container_internal::compare_has_valid_result_type()':
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:346:59: error: 'weak_ordering' is not a member of 'absl' [-Wtemplate-body]
  346 |          std::is_convertible_v<compare_result_type, absl::weak_ordering>;
      |                                                           ^~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:346:72: error: template argument 2 is invalid [-Wtemplate-body]
  346 |          std::is_convertible_v<compare_result_type, absl::weak_ordering>;
      |                                                                        ^
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h: At global scope:
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:394:29: error: 'btree_is_key_compare_to' does not name a type [-Wtemplate-body]
  394 |   using is_key_compare_to = btree_is_key_compare_to<key_compare, Key>;
      |                             ^~~~~~~~~~~~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:791:27: error: 'btree_is_key_compare_to' was not declared in this scope; did you mean 'is_key_compare_to'? [-Wtemplate-body]
  791 |   SearchResult<size_type, btree_is_key_compare_to<Compare, key_type>::value>
      |                           ^~~~~~~~~~~~~~~~~~~~~~~
      |                           is_key_compare_to
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:791:68: error: wrong number of template arguments (3, should be 2) [-Wtemplate-body]
  791 |   SearchResult<size_type, btree_is_key_compare_to<Compare, key_type>::value>
      |                                                                    ^
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:468:8: note: provided for 'template<class V, bool IsCompareTo> struct absl::lts_20260817::container_internal::SearchResult'
  468 | struct SearchResult {
      |        ^~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:791:76: error: expected initializer before '>' token [-Wtemplate-body]
  791 |   SearchResult<size_type, btree_is_key_compare_to<Compare, key_type>::value>
      |                                                                            ^
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:798:27: error: 'btree_is_key_compare_to' was not declared in this scope; did you mean 'is_key_compare_to'? [-Wtemplate-body]
  798 |   SearchResult<size_type, btree_is_key_compare_to<Compare, key_type>::value>
      |                           ^~~~~~~~~~~~~~~~~~~~~~~
      |                           is_key_compare_to
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:798:68: error: wrong number of template arguments (3, should be 2) [-Wtemplate-body]
  798 |   SearchResult<size_type, btree_is_key_compare_to<Compare, key_type>::value>
      |                                                                    ^
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:468:8: note: provided for 'template<class V, bool IsCompareTo> struct absl::lts_20260817::container_internal::SearchResult'
  468 | struct SearchResult {
      |        ^~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:798:76: error: expected initializer before '>' token [-Wtemplate-body]
  798 |   SearchResult<size_type, btree_is_key_compare_to<Compare, key_type>::value>
      |                                                                            ^
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h: In member function 'absl::lts_20260817::container_internal::SearchResult<typename Params::size_type, true> absl::lts_20260817::container_internal::btree_node<Params>::linear_search_impl(const K&, size_type, size_type, const Compare&, std::true_type) const':
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:826:19: error: 'weak_ordering' in namespace 'absl' does not name a type [-Wtemplate-body]
  826 |       const absl::weak_ordering c = comp(key(s), k);
      |                   ^~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:827:11: error: 'c' was not declared in this scope [-Wtemplate-body]
  827 |       if (c == 0) {
      |           ^
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h: In member function 'absl::lts_20260817::container_internal::SearchResult<typename Params::size_type, true> absl::lts_20260817::container_internal::btree_node<Params>::binary_search_impl(const K&, size_type, size_type, const CompareTo&, std::true_type) const':
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:864:21: error: 'weak_ordering' in namespace 'absl' does not name a type [-Wtemplate-body]
  864 |         const absl::weak_ordering c = comp(key(mid), k);
      |                     ^~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:865:13: error: 'c' was not declared in this scope [-Wtemplate-body]
  865 |         if (c < 0) {
      |             ^
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:881:21: error: 'weak_ordering' in namespace 'absl' does not name a type [-Wtemplate-body]
  881 |         const absl::weak_ordering c = comp(key(mid), k);
      |                     ^~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:882:13: error: 'c' was not declared in this scope [-Wtemplate-body]
  882 |         if (c < 0) {
      |             ^
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h: In lambda function:
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:906:19: error: 'weak_ordering' in namespace 'absl' does not name a type [-Wtemplate-body]
  906 |       const absl::weak_ordering cmp =
      |                   ^~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:908:14: error: 'cmp' was not declared in this scope; did you mean 'comp'? [-Wtemplate-body]
  908 |       return cmp < 0 ? -1 : cmp > 0 ? 1 : 0;
      |              ^~~
      |              comp
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h: In instantiation of 'struct absl::lts_20260817::container_internal::common_params<int, std::less<int>, std::allocator<std::pair<const int, google::protobuf::internal::ExtensionSet::Extension> >, 256, false, true, absl::lts_20260817::container_internal::map_slot_policy<int, google::protobuf::internal::ExtensionSet::Extension> >':
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:885:8:   required from 'struct absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension>'
  885 | struct map_params_impl
      |        ^~~~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:1342:9:   required from 'class absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> >'
 1342 |   using is_key_compare_to = typename Params::is_key_compare_to;
      |         ^~~~~~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:41:9:   required from 'class absl::lts_20260817::container_internal::btree_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
   41 |   using params_type = typename Tree::params_type;
      |         ^~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:283:7:   required from 'class absl::lts_20260817::container_internal::btree_set_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  283 | class btree_set_container : public btree_container<Tree> {
      |       ^~~~~~~~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:447:7:   required from 'class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  447 | class btree_map_container : public btree_set_container<Tree> {
      |       ^~~~~~~~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:118:28:   required from 'class absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>'
  118 | class ABSL_ATTRIBUTE_OWNER btree_map
      |                            ^~~~~~~~~
/nix/store/bkg6mg13fwkvqgrg4r18afqb610459h5-protobuf-36.2-dev/include/google/protobuf/extension_set.h:922:55:   required from here
  922 |     return ABSL_PREDICT_FALSE(is_large()) ? map_.large->size() : flat_size_;
      |                                                       ^~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:382:70:   in 'constexpr' expansion of 'absl::lts_20260817::container_internal::compare_has_valid_result_type<std::less<int>, int>()'
  382 |       std::conditional_t<!compare_has_valid_result_type<Compare, Key>(),
      |                           ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:382:70: error: 'constexpr' call flows off the end of the function
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:382:70: note: in template argument for type 'bool'
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h: In instantiation of 'class absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> >':
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:41:9:   required from 'class absl::lts_20260817::container_internal::btree_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
   41 |   using params_type = typename Tree::params_type;
      |         ^~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:283:7:   required from 'class absl::lts_20260817::container_internal::btree_set_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  283 | class btree_set_container : public btree_container<Tree> {
      |       ^~~~~~~~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:447:7:   required from 'class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  447 | class btree_map_container : public btree_set_container<Tree> {
      |       ^~~~~~~~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:118:28:   required from 'class absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>'
  118 | class ABSL_ATTRIBUTE_OWNER btree_map
      |                            ^~~~~~~~~
/nix/store/bkg6mg13fwkvqgrg4r18afqb610459h5-protobuf-36.2-dev/include/google/protobuf/extension_set.h:922:55:   required from here
  922 |     return ABSL_PREDICT_FALSE(is_large()) ? map_.large->size() : flat_size_;
      |                                                       ^~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:1342:9: error: no type named 'is_key_compare_to' in 'struct absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension>'
 1342 |   using is_key_compare_to = typename Params::is_key_compare_to;
      |         ^~~~~~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h: In instantiation of 'class absl::lts_20260817::container_internal::btree_node<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> >':
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:1343:9:   required from 'class absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> >'
 1343 |   using field_type = typename node_type::field_type;
      |         ^~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:41:9:   required from 'class absl::lts_20260817::container_internal::btree_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
   41 |   using params_type = typename Tree::params_type;
      |         ^~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:283:7:   required from 'class absl::lts_20260817::container_internal::btree_set_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  283 | class btree_set_container : public btree_container<Tree> {
      |       ^~~~~~~~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:447:7:   required from 'class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  447 | class btree_map_container : public btree_set_container<Tree> {
      |       ^~~~~~~~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:118:28:   required from 'class absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>'
  118 | class ABSL_ATTRIBUTE_OWNER btree_map
      |                            ^~~~~~~~~
/nix/store/bkg6mg13fwkvqgrg4r18afqb610459h5-protobuf-36.2-dev/include/google/protobuf/extension_set.h:922:55:   required from here
  922 |     return ABSL_PREDICT_FALSE(is_large()) ? map_.large->size() : flat_size_;
      |                                                       ^~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:496:9: error: no type named 'is_key_compare_to' in 'struct absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension>'
  496 |   using is_key_compare_to = typename Params::is_key_compare_to;
      |         ^~~~~~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:777:53: error: no type named 'is_key_compare_to' in 'struct absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension>'
  777 |   SearchResult<size_type, is_key_compare_to::value> lower_bound(
      |                                                     ^~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h: In instantiation of 'class absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> >':
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:41:9:   required from 'class absl::lts_20260817::container_internal::btree_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
   41 |   using params_type = typename Tree::params_type;
      |         ^~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:283:7:   required from 'class absl::lts_20260817::container_internal::btree_set_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  283 | class btree_set_container : public btree_container<Tree> {
      |       ^~~~~~~~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:447:7:   required from 'class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  447 | class btree_map_container : public btree_set_container<Tree> {
      |       ^~~~~~~~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:118:28:   required from 'class absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>'
  118 | class ABSL_ATTRIBUTE_OWNER btree_map
      |                            ^~~~~~~~~
/nix/store/bkg6mg13fwkvqgrg4r18afqb610459h5-protobuf-36.2-dev/include/google/protobuf/extension_set.h:922:55:   required from here
  922 |     return ABSL_PREDICT_FALSE(is_large()) ? map_.large->size() : flat_size_;
      |                                                       ^~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:1776:52: error: no type named 'is_key_compare_to' in 'struct absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension>'
 1776 |   SearchResult<iterator, is_key_compare_to::value> internal_locate(
      |                                                    ^~~~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:1781:52: error: no type named 'is_key_compare_to' in 'struct absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension>'
 1781 |   SearchResult<iterator, is_key_compare_to::value> internal_lower_bound(
      |                                                    ^~~~~~~~~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h: In instantiation of 'constexpr const bool absl::lts_20260817::container_internal::common_params<int, std::less<int>, std::allocator<std::pair<const int, google::protobuf::internal::ExtensionSet::Extension> >, 256, false, true, absl::lts_20260817::container_internal::map_slot_policy<int, google::protobuf::internal::ExtensionSet::Extension> >::kIsKeyCompareStringAdapted':
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:390:53:   required from 'constexpr const bool absl::lts_20260817::container_internal::common_params<int, std::less<int>, std::allocator<std::pair<const int, google::protobuf::internal::ExtensionSet::Extension> >, 256, false, true, absl::lts_20260817::container_internal::map_slot_policy<int, google::protobuf::internal::ExtensionSet::Extension> >::kIsKeyCompareTransparent'
  390 |       IsTransparent<original_key_compare>::value || kIsKeyCompareStringAdapted;
      |                                                     ^~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:49:9:   required from 'class absl::lts_20260817::container_internal::btree_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
   49 |   using key_arg =
      |         ^~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:283:7:   required from 'class absl::lts_20260817::container_internal::btree_set_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  283 | class btree_set_container : public btree_container<Tree> {
      |       ^~~~~~~~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:447:7:   required from 'class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  447 | class btree_map_container : public btree_set_container<Tree> {
      |       ^~~~~~~~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:118:28:   required from 'class absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>'
  118 | class ABSL_ATTRIBUTE_OWNER btree_map
      |                            ^~~~~~~~~
/nix/store/bkg6mg13fwkvqgrg4r18afqb610459h5-protobuf-36.2-dev/include/google/protobuf/extension_set.h:922:55:   required from here
  922 |     return ABSL_PREDICT_FALSE(is_large()) ? map_.large->size() : flat_size_;
      |                                                       ^~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:382:70:   in 'constexpr' expansion of 'absl::lts_20260817::container_internal::compare_has_valid_result_type<std::less<int>, int>()'
  382 |       std::conditional_t<!compare_has_valid_result_type<Compare, Key>(),
      |                           ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:382:70: error: 'constexpr' call flows off the end of the function
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:382:70: note: in template argument for type 'bool'
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:382:70:   in 'constexpr' expansion of 'absl::lts_20260817::container_internal::compare_has_valid_result_type<std::less<int>, int>()'
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:382:70: error: 'constexpr' call flows off the end of the function
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree.h:382:70: note: in template argument for type 'bool'
In file included from /nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:67:
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h: In instantiation of 'class absl::lts_20260817::container_internal::btree_set_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >':
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:447:7:   required from 'class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  447 | class btree_map_container : public btree_set_container<Tree> {
      |       ^~~~~~~~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:118:28:   required from 'class absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>'
  118 | class ABSL_ATTRIBUTE_OWNER btree_map
      |                            ^~~~~~~~~
/nix/store/bkg6mg13fwkvqgrg4r18afqb610459h5-protobuf-36.2-dev/include/google/protobuf/extension_set.h:922:55:   required from here
  922 |     return ABSL_PREDICT_FALSE(is_large()) ? map_.large->size() : flat_size_;
      |                                                       ^~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/internal/btree_container.h:287:9: error: no type named 'is_key_compare_to' in 'using absl::lts_20260817::container_internal::btree_set_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >::params_type = using absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> >::params_type = struct absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension>' {aka 'struct absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension>'}
  287 |   using is_key_compare_to = typename params_type::is_key_compare_to;
      |         ^~~~~~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h: In instantiation of 'class absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>':
/nix/store/bkg6mg13fwkvqgrg4r18afqb610459h5-protobuf-36.2-dev/include/google/protobuf/extension_set.h:922:55:   required from here
  922 |     return ABSL_PREDICT_FALSE(is_large()) ? map_.large->size() : flat_size_;
      |                                                       ^~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:296:15: error: 'insert_or_assign' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  296 |   using Base::insert_or_assign;
      |               ^~~~~~~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:354:15: error: 'try_emplace' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  354 |   using Base::try_emplace;
      |               ^~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:421:15: error: 'at' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  421 |   using Base::at;
      |               ^~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:432:15: error: 'contains' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  432 |   using Base::contains;
      |               ^~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:444:15: error: 'count' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  444 |   using Base::count;
      |               ^~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:450:15: error: 'equal_range' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  450 |   using Base::equal_range;
      |               ^~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:461:15: error: 'find' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  461 |   using Base::find;
      |               ^~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:473:15: error: 'lower_bound' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  473 |   using Base::lower_bound;
      |               ^~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:485:15: error: 'upper_bound' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  485 |   using Base::upper_bound;
      |               ^~~~~~~~~~~
/nix/store/kdw9qqz0z8hb2i1sv5c629vjibibf4fh-abseil-cpp-20260817.0-dev/include/absl/container/btree_map.h:502:24: error: 'operator[]' has not been declared in 'using absl::lts_20260817::btree_map<int, google::protobuf::internal::ExtensionSet::Extension>::Base = class absl::lts_20260817::container_internal::btree_map_container<absl::lts_20260817::container_internal::btree<absl::lts_20260817::container_internal::map_params_impl<int, google::protobuf::internal::ExtensionSet::Extension> > >'
  502 |   using Base::operator[];
      |                        ^
[52/1287] compile ../../src/protozero/proto_decoder.cc
ninja: build stopped: subcommand failed.
```
### Additional context

The cause seems to be that we build `abseil-cpp` with C++20, but `perfetto` wants to use C++17.
perfetto depends on abseil-cpp through protobuf.
Maybe we should build abseil-cpp by default with C++17?

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.8, NixOS, 26.11 (Zokor), 26.11pre1080855.7a0f122f5090`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/marie/.config/nix/nix.conf:/home/marie/.config/kdedefaults/nix/nix.conf:/nix/store/5salzzvhhmmw2w542zmz4pjcl82bhjsi-plasma-workspace-6.7.5/etc/xdg/nix/nix.conf:/nix/store/68ij85fj7pszml1j9ffkzqrd61zymb8x-kglobalacceld-6.7.5/etc/xdg/nix/nix.conf:/nix/store/kqxp4vlk8y3z388cikhia6w4pd84zi3r-baloo-6.30.0/etc/xdg/nix/nix.conf:/home/marie/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/marie/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/marie/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/marie/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/cmjj2ss5jschdlmd9x0dgsdb9frrjgzp-lix-2.95.2/share`
 - channels(root): `""`
 - nixpkgs: `/nix/store/9kh22pi3a1ibfqbw79brcqc3qn257dp5-source`

### Notify maintainers

@aduh95

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/568538
