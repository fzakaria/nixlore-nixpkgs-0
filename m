From: "remdrivet" <remdrivet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: onetbb
Date: Sun, 19 Oct 2025 19:42:26 +0000
Message-ID: <453597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453597
X-GitHub-Login: remdrivet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

install nixos
add davinci-resolve-studio package
rebuild: nixos-rebuild switch
change from 25.05 to unstable with:
nix-channel --add .....nixos-unstable nixos
nix-channel --update
rebuild: nixos-rebuild switch --upgrade

Reults in this build error:
test/tbb/test_mutex.cpp:109: FATAL ERROR: REQUIRE( n_transactions_attempted.load(std::memory_order_relaxed) ) is NOT correct!

and fails to finish rebuilding.

The following tests FAILED:
         30 - test_mutex (Failed)
Errors while running CTest
error: Cannot build '/nix/store/wrfgidplqz519gkdzv55khvibdi6xddq-onetbb-2022.2.0.drv'.
       Reason: builder failed with exit code 8.
       Output paths:
         /nix/store/f3wlb3abwd8p5wy0r12mwyk1vrqklgyx-onetbb-2022.2.0
         /nix/store/yqzmvz890cndqq7v3vam0rldm3g9v0yc-onetbb-2022.2.0-dev
error: Cannot build '/nix/store/zrfax1v94zxg34mpkfnwj9vz59g8qqri-appimage-run-usr-multi.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/bj9x688xqwc00636hw23jmyz9dhjzh4l-appimage-run-usr-multi
error: Cannot build '/nix/store/n9x1223mawxgi8fzk2nq2fvx93myicww-appimage-run-fhs.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/idiqgsqjy89a9s345g0f4k19bkpmgkir-appimage-run-fhs
error: Cannot build '/nix/store/wkfvnihbm04g8xjbwixkm44gl1g5vg26-appimage-run-init.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/4lxhwqs7blgi8zxjd1j252r99z3wyqzl-appimage-run-init
error: Cannot build '/nix/store/v7l3mnfw7x6y8rkkvxibn58wfcw5nzmj-appimage-run.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/z011i0m8igx0r7w1r84cj5h7zz673kcf-appimage-run
error: Cannot build '/nix/store/c18gyw869941kmsinywrmsi6f17hhq0v-davinci-resolve-studio-20.2.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/6pd7np83w3c36vd7ndn5sj057bzm5h0n-davinci-resolve-studio-20.2.1
error: Cannot build '/nix/store/1h2z7519k4qyz3kl56gjh17llyq1hh9q-davinci-resolve-studio-20.2.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/adjvqszdmmcbiys7s2q54qrilxxcrzhv-davinci-resolve-studio-20.2.1
error: Cannot build '/nix/store/mj90f07m1qdgcamxhhp0q4wz6pwg9l08-davinci-resolve-studio-20.2.1_fish-completions.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/2hadp7h7c8y7ffh0qpixm453indgwjxw-davinci-resolve-studio-20.2.1_fish-completions
error: Cannot build '/nix/store/5dvk8j35z58x8g9gaml5sx90mrnnxw17-man-paths.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/29d8n8872vgrifqqv597aw8zqp2sr3kq-man-paths
error: Cannot build '/nix/store/wk9sn7wwvfyx4n8k30mjbxy8aipibcjh-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/l06vmz48nmxzl584mxjk6h02h7adh0b5-system-path
error: Cannot build '/nix/store/xa27nhxh1wi2sz3a5zm2g8h0lqdibylq-nixos-system-Hastur-25.11pre878042.544961dfcce8.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/j9d6dcqdyjnss2bw9ffj3nknzr9zjlnm-nixos-system-NixOS-25.11pre878042.544961dfcce8
Command 'nix-build '<nixpkgs/nixos>' --attr config.system.build.toplevel --no-out-link' returned non-zero exit status 100.

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output
```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/f3a6v1ya2871ikrwg0cm0hjhwl30wha2-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/2rwkhxxcjrdipv4znbjqqqhc4bvvvkik-fix-musl-build.patch
patching file src/tbbmalloc_proxy/proxy.h
applying patch /nix/store/a4v9sml06wzbw1752jwjdzvgl73k3ib0-fix-32-bit-powerpc-build.patch
patching file cmake/compilers/GNU.cmake
Hunk #1 succeeded at 75 with fuzz 2 (offset 31 lines).
applying patch /nix/store/ar5zwjl6xvd2s3fhjrzs4c34rsyw4dqz-fix-libtbbmalloc-dlopen.patch
patching file src/tbbmalloc/tbbmalloc.cpp
applying patch /nix/store/2ds68pl0lvnass2dngldd8zb1qijws4b-65d46656f56200a7e89168824c4dbe4943421ff9.patch?full_index=1
patching file cmake/compilers/GNU.cmake
Hunk #1 succeeded at 123 (offset 16 lines).
applying patch /nix/store/1s87ab67pbls1dz7mfnrqx7k2var1kz4-e57411968661ab1205322ba1c84fc1cd90a306c6.patch
patching file cmake/compilers/Clang.cmake
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_LOCALEDIR=/nix/store/f3wlb3abwd8p5wy0r12mwyk1vrqklgyx-onetbb-2022.2.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/f3wlb3abwd8p5wy0r12mwyk1vrqklgyx-onetbb-2022.2.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/f3wlb3abwd8p5wy0r12mwyk1vrqklgyx-onetbb-2022.2.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/f3wlb3abwd8p5wy0r12mwyk1vrqklgyx-onetbb-2022.2.0/share/doc/TBB -DCMAKE_INSTALL_INFODIR=/nix/store/f3wlb3abwd8p5wy0r12mwyk1vrqklgyx-onetbb-2022.2.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/f3wlb3abwd8p5wy0r12mwyk1vrqklgyx-onetbb-2022.2.0/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/yqzmvz890cndqq7v3vam0rldm3g9v0yc-onetbb-2022.2.0-dev/include -DCMAKE_INSTALL_SBINDIR=/nix/store/f3wlb3abwd8p5wy0r12mwyk1vrqklgyx-onetbb-2022.2.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/f3wlb3abwd8p5wy0r12mwyk1vrqklgyx-onetbb-2022.2.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/f3wlb3abwd8p5wy0r12mwyk1vrqklgyx-onetbb-2022.2.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/qndr8lrn3m0k8fnix1mqbqckmvmkwy7y-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/qndr8lrn3m0k8fnix1mqbqckmvmkwy7y-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/qndr8lrn3m0k8fnix1mqbqckmvmkwy7y-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/f3wlb3abwd8p5wy0r12mwyk1vrqklgyx-onetbb-2022.2.0
-- The CXX compiler identification is GNU 14.3.0
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/qndr8lrn3m0k8fnix1mqbqckmvmkwy7y-gcc-wrapper-14.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Looking for getcontext
-- Looking for getcontext - found
-- IPO enabled
-- GNU Assembler version: 2.44  (2044)
-- Performing Test TBB_BUILDS_WITHOUT_LIBATOMIC
-- Performing Test TBB_BUILDS_WITHOUT_LIBATOMIC - Success
-- The C compiler identification is GNU 14.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/qndr8lrn3m0k8fnix1mqbqckmvmkwy7y-gcc-wrapper-14.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- HWLOC target HWLOC::hwloc_static doesn't exist. The tbbbind target cannot be created
-- HWLOC target HWLOC::hwloc_2 doesn't exist. The tbbbind_2_0 target cannot be created
-- HWLOC target HWLOC::hwloc_2_5 doesn't exist. The tbbbind_2_5 target cannot be created
-- Performing Test LINKER_HAS_NO_AS_NEEDED
-- Performing Test LINKER_HAS_NO_AS_NEEDED - Success
-- Configuring done (1.2s)
-- Generating done (0.1s)
CMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025


-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j12
[1/332] Building CXX object src/tbbmalloc/CMakeFiles/tbbmalloc.dir/__/tbb/itt_notify.cpp.o
[2/332] Building CXX object src/tbbmalloc_proxy/CMakeFiles/tbbmalloc_proxy.dir/proxy.cpp.o
[3/332] Building CXX object src/tbbmalloc/CMakeFiles/tbbmalloc.dir/tbbmalloc.cpp.o
[4/332] Building CXX object src/tbbmalloc_proxy/CMakeFiles/tbbmalloc_proxy.dir/function_replacement.cpp.o
[5/332] Building CXX object src/tbb/CMakeFiles/tbb.dir/allocator.cpp.o
[6/332] Building CXX object src/tbbmalloc/CMakeFiles/tbbmalloc.dir/backref.cpp.o
[7/332] Building CXX object src/tbb/CMakeFiles/tbb.dir/address_waiter.cpp.o
[8/332] Building CXX object src/tbbmalloc/CMakeFiles/tbbmalloc.dir/large_objects.cpp.o
[9/332] Building CXX object src/tbbmalloc/CMakeFiles/tbbmalloc.dir/backend.cpp.o
[10/332] Building CXX object src/tbb/CMakeFiles/tbb.dir/arena_slot.cpp.o
[11/332] Building CXX object src/tbbmalloc/CMakeFiles/tbbmalloc.dir/frontend.cpp.o
[12/332] Building CXX object src/tbb/CMakeFiles/tbb.dir/itt_notify.cpp.o
[13/332] Building CXX object src/tbb/CMakeFiles/tbb.dir/concurrent_bounded_queue.cpp.o
[14/332] Building CXX object src/tbb/CMakeFiles/tbb.dir/arena.cpp.o
[15/332] Building CXX object src/tbb/CMakeFiles/tbb.dir/exception.cpp.o
[16/332] Building CXX object src/tbb/CMakeFiles/tbb.dir/dynamic_link.cpp.o
[17/332] Building CXX object src/tbb/CMakeFiles/tbb.dir/global_control.cpp.o
[18/332] Building CXX object src/tbb/CMakeFiles/tbb.dir/misc.cpp.o
[19/332] Building CXX object src/tbb/CMakeFiles/tbb.dir/governor.cpp.o
[20/332] Building CXX object src/tbb/CMakeFiles/tbb.dir/misc_ex.cpp.o
[21/332] Building CXX object src/tbb/CMakeFiles/tbb.dir/rml_tbb.cpp.o
[22/332] Building CXX object src/tbb/CMakeFiles/tbb.dir/tcm_adaptor.cpp.o
[23/332] Building CXX object src/tbb/CMakeFiles/tbb.dir/market.cpp.o
[24/332] Building CXX object src/tbb/CMakeFiles/tbb.dir/main.cpp.o
[25/332] Building CXX object src/tbb/CMakeFiles/tbb.dir/parallel_pipeline.cpp.o
[26/332] Building CXX object src/tbb/CMakeFiles/tbb.dir/observer_proxy.cpp.o
[27/332] Building CXX object src/tbb/CMakeFiles/tbb.dir/profiling.cpp.o
[28/332] Linking C shared library gnu_14.3_cxx11_32_release/libtbbmalloc.so.2.16
[29/332] Creating library symlink gnu_14.3_cxx11_32_release/libtbbmalloc.so.2 gnu_14.3_cxx11_32_release/libtbbmalloc.so
[30/332] Building CXX object src/tbb/CMakeFiles/tbb.dir/version.cpp.o
[31/332] Building CXX object src/tbb/CMakeFiles/tbb.dir/private_server.cpp.o
[32/332] Building CXX object src/tbb/CMakeFiles/tbb.dir/semaphore.cpp.o
[33/332] Building CXX object test/CMakeFiles/hwloc_stub.dir/stubhwloc.cpp.o
[34/332] Linking CXX shared library gnu_14.3_cxx11_32_release/libtbbmalloc_proxy.so.2.16
[35/332] Creating library symlink gnu_14.3_cxx11_32_release/libtbbmalloc_proxy.so.2 gnu_14.3_cxx11_32_release/libtbbmalloc_proxy.so
[36/332] Building CXX object src/tbb/CMakeFiles/tbb.dir/rtm_mutex.cpp.o
[37/332] Linking CXX shared library gnu_14.3_cxx11_32_release/libhwloc.so.15
[38/332] Building CXX object src/tbb/CMakeFiles/tbb.dir/rtm_rw_mutex.cpp.o
[39/332] Building CXX object test/CMakeFiles/_test_malloc_lib_unload.dir/tbbmalloc/test_malloc_lib_unload.cpp.o
[40/332] Building CXX object test/CMakeFiles/_test_malloc_atexit.dir/tbbmalloc/test_malloc_atexit.cpp.o
[41/332] Building CXX object src/tbb/CMakeFiles/tbb.dir/small_object_pool.cpp.o
[42/332] Building CXX object src/tbb/CMakeFiles/tbb.dir/task_group_context.cpp.o
[43/332] Building CXX object src/tbb/CMakeFiles/tbb.dir/thread_dispatcher.cpp.o
[44/332] Building CXX object src/tbb/CMakeFiles/tbb.dir/task.cpp.o
[45/332] Building CXX object src/tbb/CMakeFiles/tbb.dir/thread_request_serializer.cpp.o
[46/332] Building CXX object src/tbb/CMakeFiles/tbb.dir/task_dispatcher.cpp.o
[47/332] Building CXX object test/CMakeFiles/_test_malloc_used_by_lib.dir/tbbmalloc/test_malloc_used_by_lib.cpp.o
[48/332] Building CXX object src/tbb/CMakeFiles/tbb.dir/queuing_rw_mutex.cpp.o
[49/332] Building CXX object src/tbb/CMakeFiles/tbb.dir/threading_control.cpp.o
[50/332] Linking CXX shared library gnu_14.3_cxx11_32_release/libtbb.so.12.16
[51/332] Creating library symlink gnu_14.3_cxx11_32_release/libtbb.so.12 gnu_14.3_cxx11_32_release/libtbb.so
[52/332] Building CXX object test/CMakeFiles/test_dynamic_link.dir/tbb/test_dynamic_link.cpp.o
[53/332] Building CXX object test/CMakeFiles/test_tick_count.dir/tbb/test_tick_count.cpp.o
[54/332] Building CXX object test/CMakeFiles/test_arena_priorities.dir/tbb/test_arena_priorities.cpp.o
[55/332] Building CXX object test/CMakeFiles/test_allocators.dir/tbb/test_allocators.cpp.o
[56/332] Building CXX object test/CMakeFiles/test_concurrent_lru_cache.dir/tbb/test_concurrent_lru_cache.cpp.o
[57/332] Building CXX object test/CMakeFiles/test_collaborative_call_once.dir/tbb/test_collaborative_call_once.cpp.o
[58/332] Building CXX object test/CMakeFiles/test_partitioner.dir/tbb/test_partitioner.cpp.o
[59/332] Building CXX object test/CMakeFiles/test_concurrent_priority_queue.dir/tbb/test_concurrent_priority_queue.cpp.o
[60/332] Building CXX object test/CMakeFiles/test_parallel_invoke.dir/tbb/test_parallel_invoke.cpp.o
[61/332] Building CXX object test/CMakeFiles/test_parallel_for.dir/tbb/test_parallel_for.cpp.o
[62/332] Building CXX object test/CMakeFiles/test_parallel_sort.dir/tbb/test_parallel_sort.cpp.o
[63/332] Building CXX object test/CMakeFiles/test_parallel_scan.dir/tbb/test_parallel_scan.cpp.o
[64/332] Building CXX object test/CMakeFiles/test_parallel_reduce.dir/tbb/test_parallel_reduce.cpp.o
[65/332] Building CXX object test/CMakeFiles/test_parallel_for_each.dir/tbb/test_parallel_for_each.cpp.o
[66/332] Building CXX object test/CMakeFiles/test_blocked_range.dir/tbb/test_blocked_range.cpp.o
[67/332] Building CXX object test/CMakeFiles/test_task_group.dir/tbb/test_task_group.cpp.o
[68/332] Building CXX object test/CMakeFiles/test_parallel_phase.dir/tbb/test_parallel_phase.cpp.o
[69/332] Building CXX object test/CMakeFiles/test_eh_algorithms.dir/tbb/test_eh_algorithms.cpp.o
[70/332] Building CXX object test/CMakeFiles/test_enumerable_thread_specific.dir/tbb/test_enumerable_thread_specific.cpp.o
[71/332] Building CXX object test/CMakeFiles/test_task_arena.dir/tbb/test_task_arena.cpp.o
[72/332] Building CXX object test/CMakeFiles/test_concurrent_vector.dir/tbb/test_concurrent_vector.cpp.o
[73/332] Building CXX object test/CMakeFiles/test_resumable_tasks.dir/tbb/test_resumable_tasks.cpp.o
[74/332] Building CXX object test/CMakeFiles/test_concurrent_queue.dir/tbb/test_concurrent_queue.cpp.o
[75/332] Building CXX object test/CMakeFiles/test_mutex.dir/tbb/test_mutex.cpp.o
[76/332] Building CXX object test/CMakeFiles/test_broadcast_node.dir/tbb/test_broadcast_node.cpp.o
[77/332] Building CXX object test/CMakeFiles/test_composite_node.dir/tbb/test_composite_node.cpp.o
[78/332] Building CXX object test/CMakeFiles/test_buffer_node.dir/tbb/test_buffer_node.cpp.o
[79/332] Building CXX object test/CMakeFiles/test_continue_node.dir/tbb/test_continue_node.cpp.o
[80/332] Building CXX object test/CMakeFiles/test_function_node.dir/tbb/test_function_node.cpp.o
[81/332] Building CXX object test/CMakeFiles/test_parallel_pipeline.dir/tbb/test_parallel_pipeline.cpp.o
[82/332] Building CXX object test/CMakeFiles/test_multifunction_node.dir/tbb/test_multifunction_node.cpp.o
[83/332] Building CXX object test/CMakeFiles/test_concurrent_set.dir/tbb/test_concurrent_set.cpp.o
[84/332] Building CXX object test/CMakeFiles/test_concurrent_map.dir/tbb/test_concurrent_map.cpp.o
[85/332] Building CXX object test/CMakeFiles/test_flow_graph.dir/tbb/test_flow_graph.cpp.o
[86/332] Building CXX object test/CMakeFiles/test_flow_graph_priorities.dir/tbb/test_flow_graph_priorities.cpp.o
[87/332] Building CXX object test/CMakeFiles/test_concurrent_unordered_set.dir/tbb/test_concurrent_unordered_set.cpp.o
[88/332] Building CXX object test/CMakeFiles/test_concurrent_hash_map.dir/tbb/test_concurrent_hash_map.cpp.o
[89/332] Building CXX object test/CMakeFiles/test_concurrent_unordered_map.dir/tbb/test_concurrent_unordered_map.cpp.o
[90/332] Building CXX object test/CMakeFiles/test_flow_graph_whitebox.dir/tbb/test_flow_graph_whitebox.cpp.o
[91/332] Building CXX object test/CMakeFiles/test_indexer_node.dir/tbb/test_indexer_node.cpp.o
[92/332] Building CXX object test/CMakeFiles/test_limiter_node.dir/tbb/test_limiter_node.cpp.o
[93/332] Building CXX object test/CMakeFiles/test_priority_queue_node.dir/tbb/test_priority_queue_node.cpp.o
[94/332] Building CXX object test/CMakeFiles/test_sequencer_node.dir/tbb/test_sequencer_node.cpp.o
[95/332] Building CXX object test/CMakeFiles/test_join_node_key_matching.dir/tbb/test_join_node_key_matching.cpp.o
[96/332] Building CXX object test/CMakeFiles/test_queue_node.dir/tbb/test_queue_node.cpp.o
[97/332] Building CXX object test/CMakeFiles/test_tagged_msg.dir/tbb/test_tagged_msg.cpp.o
[98/332] Building CXX object test/CMakeFiles/test_join_node_msg_key_matching.dir/tbb/test_join_node_msg_key_matching.cpp.o
[99/332] Building CXX object test/CMakeFiles/test_join_node_preview.dir/tbb/test_join_node_preview.cpp.o
[100/332] Building CXX object test/CMakeFiles/test_overwrite_node.dir/tbb/test_overwrite_node.cpp.o
[101/332] Building CXX object test/CMakeFiles/test_write_once_node.dir/tbb/test_write_once_node.cpp.o
[102/332] Building CXX object test/CMakeFiles/test_concurrent_queue_whitebox.dir/tbb/test_concurrent_queue_whitebox.cpp.o
[103/332] Building CXX object test/CMakeFiles/test_split_node.dir/tbb/test_split_node.cpp.o
[104/332] Building CXX object test/CMakeFiles/test_intrusive_list.dir/tbb/test_intrusive_list.cpp.o
[105/332] Building CXX object test/CMakeFiles/test_input_node.dir/tbb/test_input_node.cpp.o
[106/332] Building CXX object test/CMakeFiles/test_profiling.dir/tbb/test_profiling.cpp.o
[107/332] Building CXX object test/CMakeFiles/test_semaphore.dir/tbb/test_semaphore.cpp.o
[108/332] Building CXX object test/CMakeFiles/test_environment_whitebox.dir/tbb/test_environment_whitebox.cpp.o
[109/332] Building CXX object test/CMakeFiles/test_async_node.dir/tbb/test_async_node.cpp.o
[110/332] Building CXX object test/CMakeFiles/test_eh_thread.dir/tbb/test_eh_thread.cpp.o
[111/332] Creating library symlink gnu_14.3_cxx11_32_release/libhwloc.so
[112/332] Building CXX object test/CMakeFiles/test_hw_concurrency.dir/tbb/test_hw_concurrency.cpp.o
[113/332] Building CXX object test/CMakeFiles/test_global_control.dir/tbb/test_global_control.cpp.o
[114/332] Building CXX object test/CMakeFiles/test_concurrent_monitor.dir/tbb/test_concurrent_monitor.cpp.o
In file included from /nix/store/rx70rwv8q6x6cpyl2969iykqhm77hm60-gcc-14.3.0/include/c++/14.3.0/atomic:50,
                 from /build/source/test/common/doctest.h:3223,
                 from /build/source/test/common/test.h:32,
                 from /build/source/test/tbb/test_concurrent_monitor.cpp:26:
In member function 'void std::__atomic_base<_IntTp>::store(__int_type, std::memory_order) [with _ITp = bool]',
    inlined from 'void std::atomic<bool>::store(bool, std::memory_order)' at /nix/store/rx70rwv8q6x6cpyl2969iykqhm77hm60-gcc-14.3.0/include/c++/14.3.0/atomic:109:20,
    inlined from 'void tbb::detail::r1::concurrent_monitor_base<Context>::abort_all_relaxed() [with Context = unsigned int]' at /build/source/test/tbb/../../src/tbb/concurrent_monitor.h:440:53:
/nix/store/rx70rwv8q6x6cpyl2969iykqhm77hm60-gcc-14.3.0/include/c++/14.3.0/bits/atomic_base.h:477:25: warning: 'void __atomic_store_1(volatile void*, unsigned char, int)' writing 1 byte into a region of size 0 overflows the destination [-Wstringop-overflow=]
  477 |         __atomic_store_n(&_M_i, __i, int(__m));
      |         ~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~
In member function 'void tbb::detail::r1::concurrent_monitor_base<Context>::abort_all_relaxed() [with Context = unsigned int]':
cc1plus: note: destination object is likely at address zero
In member function 'void std::__atomic_base<_IntTp>::store(__int_type, std::memory_order) [with _ITp = bool]',
    inlined from 'void std::atomic<bool>::store(bool, std::memory_order)' at /nix/store/rx70rwv8q6x6cpyl2969iykqhm77hm60-gcc-14.3.0/include/c++/14.3.0/atomic:109:20,
    inlined from 'void tbb::detail::r1::concurrent_monitor_base<Context>::notify_all_relaxed() [with Context = unsigned int]' at /build/source/test/tbb/../../src/tbb/concurrent_monitor.h:333:53,
    inlined from 'void tbb::detail::r1::concurrent_monitor_base<Context>::notify_all() [with Context = unsigned int]' at /build/source/test/tbb/../../src/tbb/concurrent_monitor.h:315:27,
    inlined from 'void DOCTEST_ANON_FUNC_41()' at /build/source/test/tbb/test_concurrent_monitor.cpp:92:44:
/nix/store/rx70rwv8q6x6cpyl2969iykqhm77hm60-gcc-14.3.0/include/c++/14.3.0/bits/atomic_base.h:477:25: warning: 'void __atomic_store_1(volatile void*, unsigned char, int)' writing 1 byte into a region of size 0 overflows the destination [-Wstringop-overflow=]
  477 |         __atomic_store_n(&_M_i, __i, int(__m));
      |         ~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~
In function 'void DOCTEST_ANON_FUNC_41()':
cc1plus: note: destination object is likely at address zero
In member function 'void std::__atomic_base<_IntTp>::store(__int_type, std::memory_order) [with _ITp = bool]',
    inlined from 'void std::atomic<bool>::store(bool, std::memory_order)' at /nix/store/rx70rwv8q6x6cpyl2969iykqhm77hm60-gcc-14.3.0/include/c++/14.3.0/atomic:109:20,
    inlined from 'void tbb::detail::r1::concurrent_monitor_base<Context>::abort_all_relaxed() [with Context = unsigned int]' at /build/source/test/tbb/../../src/tbb/concurrent_monitor.h:440:53,
    inlined from 'void tbb::detail::r1::concurrent_monitor_base<Context>::abort_all() [with Context = unsigned int]' at /build/source/test/tbb/../../src/tbb/concurrent_monitor.h:423:26,
    inlined from 'void tbb::detail::r1::concurrent_monitor_base<Context>::destroy() [with Context = unsigned int]' at /build/source/test/tbb/../../src/tbb/concurrent_monitor.h:456:24,
    inlined from 'tbb::detail::r1::concurrent_monitor::~concurrent_monitor()' at /build/source/test/tbb/../../src/tbb/concurrent_monitor.h:487:16,
    inlined from 'void DOCTEST_ANON_FUNC_41()' at /build/source/test/tbb/test_concurrent_monitor.cpp:100:1:
/nix/store/rx70rwv8q6x6cpyl2969iykqhm77hm60-gcc-14.3.0/include/c++/14.3.0/bits/atomic_base.h:477:25: warning: 'void __atomic_store_1(volatile void*, unsigned char, int)' writing 1 byte into a region of size 0 overflows the destination [-Wstringop-overflow=]
  477 |         __atomic_store_n(&_M_i, __i, int(__m));
      |         ~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~
In function 'void DOCTEST_ANON_FUNC_41()':
cc1plus: note: destination object is likely at address zero
[115/332] Building CXX object test/CMakeFiles/test_tbb_header.dir/tbb/test_tbb_header_secondary.cpp.o
[116/332] Building CXX object test/CMakeFiles/test_handle_perror.dir/tbb/test_handle_perror.cpp.o
[117/332] Building CXX object test/CMakeFiles/test_scheduler_mix.dir/tbb/test_scheduler_mix.cpp.o
[118/332] Building CXX object test/CMakeFiles/test_task.dir/tbb/test_task.cpp.o
[119/332] Building CXX object test/CMakeFiles/test_tbb_fork.dir/tbb/test_tbb_fork.cpp.o
[120/332] Building CXX object test/CMakeFiles/test_join_node_key_matching_n_args.dir/tbb/test_join_node_key_matching_n_args.cpp.o
[121/332] Building CXX object test/CMakeFiles/test_arena_constraints.dir/tbb/test_arena_constraints.cpp.o
[122/332] Building CXX object test/CMakeFiles/test_tbb_header.dir/tbb/test_tbb_header.cpp.o
[123/332] Building CXX object test/CMakeFiles/test_openmp.dir/tbb/test_openmp.cpp.o
[124/332] Building CXX object test/CMakeFiles/conformance_tick_count.dir/conformance/conformance_tick_count.cpp.o
[125/332] Building CXX object test/CMakeFiles/conformance_allocators.dir/conformance/conformance_allocators.cpp.o
[126/332] Building CXX object test/CMakeFiles/conformance_task_group_context.dir/conformance/conformance_task_group_context.cpp.o
[127/332] Building CXX object test/CMakeFiles/conformance_task_group.dir/conformance/conformance_task_group.cpp.o
[128/332] Building CXX object test/CMakeFiles/conformance_task_arena.dir/conformance/conformance_task_arena.cpp.o
[129/332] Building CXX object test/CMakeFiles/conformance_collaborative_call_once.dir/conformance/conformance_collaborative_call_once.cpp.o
[130/332] Building CXX object test/CMakeFiles/conformance_concurrent_lru_cache.dir/conformance/conformance_concurrent_lru_cache.cpp.o
[131/332] Building CXX object test/CMakeFiles/test_join_node_msg_key_matching_n_args.dir/tbb/test_join_node_msg_key_matching_n_args.cpp.o
[132/332] Building CXX object test/CMakeFiles/conformance_mutex.dir/conformance/conformance_mutex.cpp.o
[133/332] Building CXX object test/CMakeFiles/test_join_node.dir/tbb/test_join_node.cpp.o
[134/332] Building CXX object test/CMakeFiles/conformance_parallel_scan.dir/conformance/conformance_parallel_scan.cpp.o
[135/332] Building CXX object test/CMakeFiles/conformance_parallel_sort.dir/conformance/conformance_parallel_sort.cpp.o
[136/332] Building CXX object test/CMakeFiles/conformance_parallel_reduce.dir/conformance/conformance_parallel_reduce.cpp.o
[137/332] Building CXX object test/CMakeFiles/conformance_parallel_for_each.dir/conformance/conformance_parallel_for_each.cpp.o
[138/332] Building CXX object test/CMakeFiles/test_eh_flow_graph.dir/tbb/test_eh_flow_graph.cpp.o
[139/332] Building CXX object test/CMakeFiles/conformance_parallel_pipeline.dir/conformance/conformance_parallel_pipeline.cpp.o
[140/332] Building CXX object test/CMakeFiles/conformance_parallel_for.dir/conformance/conformance_parallel_for.cpp.o
[141/332] Building CXX object test/CMakeFiles/conformance_blocked_range.dir/conformance/conformance_blocked_range.cpp.o
[142/332] Building CXX object test/CMakeFiles/conformance_concurrent_priority_queue.dir/conformance/conformance_concurrent_priority_queue.cpp.o
[143/332] Building CXX object test/CMakeFiles/conformance_blocked_range2d.dir/conformance/conformance_blocked_range2d.cpp.o
[144/332] Building CXX object test/CMakeFiles/conformance_blocked_range3d.dir/conformance/conformance_blocked_range3d.cpp.o
[145/332] Building CXX object test/CMakeFiles/conformance_blocked_nd_range.dir/conformance/conformance_blocked_nd_range.cpp.o
[146/332] Building CXX object test/CMakeFiles/conformance_global_control.dir/conformance/conformance_global_control.cpp.o
[147/332] Building CXX object test/CMakeFiles/conformance_resumable_tasks.dir/conformance/conformance_resumable_tasks.cpp.o
[148/332] Building CXX object test/CMakeFiles/conformance_version.dir/conformance/conformance_version.cpp.o
[149/332] Building CXX object test/CMakeFiles/conformance_parallel_invoke.dir/conformance/conformance_parallel_invoke.cpp.o
[150/332] Building CXX object test/CMakeFiles/conformance_concurrent_set.dir/conformance/conformance_concurrent_set.cpp.o
[151/332] Building CXX object test/CMakeFiles/conformance_combinable.dir/conformance/conformance_combinable.cpp.o
[152/332] Building CXX object test/CMakeFiles/conformance_concurrent_unordered_set.dir/conformance/conformance_concurrent_unordered_set.cpp.o
[153/332] Building CXX object test/CMakeFiles/conformance_concurrent_unordered_map.dir/conformance/conformance_concurrent_unordered_map.cpp.o
[154/332] Building CXX object test/CMakeFiles/conformance_concurrent_map.dir/conformance/conformance_concurrent_map.cpp.o
[155/332] Building CXX object test/CMakeFiles/conformance_function_node.dir/conformance/conformance_function_node.cpp.o
[156/332] Building CXX object test/CMakeFiles/conformance_multifunction_node.dir/conformance/conformance_multifunction_node.cpp.o
[157/332] Building CXX object test/CMakeFiles/conformance_concurrent_hash_map.dir/conformance/conformance_concurrent_hash_map.cpp.o
[158/332] Building CXX object test/CMakeFiles/conformance_concurrent_vector.dir/conformance/conformance_concurrent_vector.cpp.o
[159/332] Building CXX object test/CMakeFiles/conformance_input_node.dir/conformance/conformance_input_node.cpp.o
[160/332] Building CXX object test/CMakeFiles/conformance_continue_node.dir/conformance/conformance_continue_node.cpp.o
[161/332] Building CXX object test/CMakeFiles/conformance_overwrite_node.dir/conformance/conformance_overwrite_node.cpp.o
[162/332] Building CXX object test/CMakeFiles/conformance_write_once_node.dir/conformance/conformance_write_once_node.cpp.o
[163/332] Building CXX object test/CMakeFiles/conformance_async_node.dir/conformance/conformance_async_node.cpp.o
[164/332] Building CXX object test/CMakeFiles/conformance_buffer_node.dir/conformance/conformance_buffer_node.cpp.o
[165/332] Building CXX object test/CMakeFiles/conformance_concurrent_queue.dir/conformance/conformance_concurrent_queue.cpp.o
[166/332] Building CXX object test/CMakeFiles/conformance_queue_node.dir/conformance/conformance_queue_node.cpp.o
[167/332] Building CXX object test/CMakeFiles/conformance_priority_queue_node.dir/conformance/conformance_priority_queue_node.cpp.o
[168/332] Building CXX object test/CMakeFiles/conformance_sequencer_node.dir/conformance/conformance_sequencer_node.cpp.o
[169/332] Building CXX object test/CMakeFiles/conformance_broadcast_node.dir/conformance/conformance_broadcast_node.cpp.o
[170/332] Building CXX object test/CMakeFiles/conformance_arena_constraints.dir/conformance/conformance_arena_constraints.cpp.o
[171/332] Building CXX object test/CMakeFiles/conformance_enumerable_thread_specific.dir/conformance/conformance_enumerable_thread_specific.cpp.o
[172/332] Building CXX object test/CMakeFiles/conformance_limiter_node.dir/conformance/conformance_limiter_node.cpp.o
[173/332] Building CXX object test/CMakeFiles/conformance_indexer_node.dir/conformance/conformance_indexer_node.cpp.o
[174/332] Linking CXX shared library gnu_14.3_cxx11_32_release/lib_test_malloc_used_by_lib.so
[175/332] Linking CXX shared library gnu_14.3_cxx11_32_release/lib_test_malloc_lib_unload.so
[176/332] Building CXX object test/CMakeFiles/conformance_composite_node.dir/conformance/conformance_composite_node.cpp.o
[177/332] Building C object test/CMakeFiles/test_malloc_pure_c.dir/tbbmalloc/test_malloc_pure_c.c.o
[178/332] Building CXX object test/CMakeFiles/conformance_split_node.dir/conformance/conformance_split_node.cpp.o
[179/332] Linking CXX shared library gnu_14.3_cxx11_32_release/lib_test_malloc_atexit.so
[180/332] Building CXX object test/CMakeFiles/test_malloc_init_shutdown.dir/tbbmalloc/test_malloc_init_shutdown.cpp.o
[181/332] Building CXX object test/CMakeFiles/conformance_graph.dir/conformance/conformance_graph.cpp.o
[182/332] Building CXX object test/CMakeFiles/test_malloc_regression.dir/tbbmalloc/test_malloc_regression.cpp.o
[183/332] Building CXX object test/CMakeFiles/test_malloc_shutdown_hang.dir/tbbmalloc/test_malloc_shutdown_hang.cpp.o
[184/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_tick_count
[185/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_allocators
[186/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_arena_priorities
[187/332] Building CXX object test/CMakeFiles/test_scalable_allocator.dir/tbbmalloc/test_scalable_allocator.cpp.o
[188/332] Building CXX object test/CMakeFiles/conformance_join_node.dir/conformance/conformance_join_node.cpp.o
[189/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_dynamic_link
[190/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_collaborative_call_once
[191/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_concurrent_lru_cache
[192/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_concurrent_map
[193/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_concurrent_unordered_map
[194/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_concurrent_unordered_set
[195/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_concurrent_priority_queue
[196/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_partitioner
[197/332] Building CXX object test/CMakeFiles/test_malloc_pools.dir/tbbmalloc/test_malloc_pools.cpp.o
[198/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_parallel_for
[199/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_concurrent_set
[200/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_parallel_reduce
[201/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_parallel_for_each
[202/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_parallel_sort
[203/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_parallel_invoke
[204/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_parallel_scan
[205/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_eh_algorithms
[206/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_blocked_range
[207/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_concurrent_vector
[208/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_task_group
[209/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_concurrent_hash_map
[210/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_parallel_phase
[211/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_task_arena
[212/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_parallel_pipeline
[213/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_concurrent_queue
[214/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_resumable_tasks
[215/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_enumerable_thread_specific
[216/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_mutex
[217/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_broadcast_node
[218/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_function_node
[219/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_multifunction_node
[220/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_composite_node
[221/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_buffer_node
[222/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_continue_node
[223/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_flow_graph
[224/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_flow_graph_priorities
[225/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_flow_graph_whitebox
[226/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_indexer_node
[227/332] Building CXX object test/CMakeFiles/test_malloc_used_by_lib.dir/tbbmalloc/test_malloc_used_by_lib.cpp.o
[228/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_join_node_key_matching
[229/332] Building CXX object test/CMakeFiles/test_malloc_lib_unload.dir/tbbmalloc/test_malloc_lib_unload.cpp.o
[230/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_eh_flow_graph
[231/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_join_node_msg_key_matching
[232/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_join_node_key_matching_n_args
[233/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_limiter_node
[234/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_join_node
[235/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_priority_queue_node
[236/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_join_node_preview
[237/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_queue_node
[238/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_sequencer_node
[239/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_tagged_msg
[240/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_join_node_msg_key_matching_n_args
[241/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_split_node
[242/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_overwrite_node
[243/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_write_once_node
[244/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_input_node
[245/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_async_node
[246/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_intrusive_list
[247/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_concurrent_queue_whitebox
[248/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_semaphore
[249/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_profiling
[250/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_environment_whitebox
[251/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_eh_thread
[252/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_global_control
[253/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_hw_concurrency
[254/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_task
[255/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_concurrent_monitor
[256/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_handle_perror
[257/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_scheduler_mix
[258/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_arena_constraints
[259/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_tbb_header
[260/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_openmp
[261/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_tbb_fork
[262/332] Linking CXX executable gnu_14.3_cxx11_32_release/conformance_allocators
[263/332] Linking CXX executable gnu_14.3_cxx11_32_release/conformance_tick_count
[264/332] Linking CXX executable gnu_14.3_cxx11_32_release/conformance_task_group
[265/332] Linking CXX executable gnu_14.3_cxx11_32_release/conformance_task_group_context
[266/332] Linking CXX executable gnu_14.3_cxx11_32_release/conformance_mutex
[267/332] Linking CXX executable gnu_14.3_cxx11_32_release/conformance_task_arena
[268/332] Linking CXX executable gnu_14.3_cxx11_32_release/conformance_collaborative_call_once
[269/332] Linking CXX executable gnu_14.3_cxx11_32_release/conformance_concurrent_lru_cache
[270/332] Linking CXX executable gnu_14.3_cxx11_32_release/conformance_parallel_for
[271/332] Linking CXX executable gnu_14.3_cxx11_32_release/conformance_concurrent_unordered_map
[272/332] Linking CXX executable gnu_14.3_cxx11_32_release/conformance_concurrent_unordered_set
[273/332] Linking CXX executable gnu_14.3_cxx11_32_release/conformance_concurrent_priority_queue
[274/332] Linking CXX executable gnu_14.3_cxx11_32_release/conformance_concurrent_map
[275/332] Linking CXX executable gnu_14.3_cxx11_32_release/conformance_concurrent_set
[276/332] Linking CXX executable gnu_14.3_cxx11_32_release/conformance_parallel_scan
[277/332] Linking CXX executable gnu_14.3_cxx11_32_release/conformance_parallel_sort
[278/332] Linking CXX executable gnu_14.3_cxx11_32_release/conformance_parallel_reduce
[279/332] Linking CXX executable gnu_14.3_cxx11_32_release/conformance_parallel_for_each
[280/332] Linking CXX executable gnu_14.3_cxx11_32_release/conformance_parallel_pipeline
[281/332] Building CXX object test/CMakeFiles/test_malloc_atexit.dir/tbbmalloc/test_malloc_atexit.cpp.o
[282/332] Linking CXX executable gnu_14.3_cxx11_32_release/conformance_blocked_nd_range
[283/332] Linking CXX executable gnu_14.3_cxx11_32_release/conformance_blocked_range
[284/332] Linking CXX executable gnu_14.3_cxx11_32_release/conformance_blocked_range2d
[285/332] Linking CXX executable gnu_14.3_cxx11_32_release/conformance_blocked_range3d
[286/332] Linking CXX executable gnu_14.3_cxx11_32_release/conformance_concurrent_vector
[287/332] Linking CXX executable gnu_14.3_cxx11_32_release/conformance_parallel_invoke
[288/332] Linking CXX executable gnu_14.3_cxx11_32_release/conformance_global_control
[289/332] Linking CXX executable gnu_14.3_cxx11_32_release/conformance_combinable
[290/332] Linking CXX executable gnu_14.3_cxx11_32_release/conformance_concurrent_hash_map
[291/332] Linking CXX executable gnu_14.3_cxx11_32_release/conformance_concurrent_queue
[292/332] Linking CXX executable gnu_14.3_cxx11_32_release/conformance_resumable_tasks
[293/332] Linking CXX executable gnu_14.3_cxx11_32_release/conformance_enumerable_thread_specific
[294/332] Linking CXX executable gnu_14.3_cxx11_32_release/conformance_version
[295/332] Linking CXX executable gnu_14.3_cxx11_32_release/conformance_function_node
[296/332] Linking CXX executable gnu_14.3_cxx11_32_release/conformance_multifunction_node
[297/332] Linking CXX executable gnu_14.3_cxx11_32_release/conformance_input_node
[298/332] Linking CXX executable gnu_14.3_cxx11_32_release/conformance_continue_node
[299/332] Linking CXX executable gnu_14.3_cxx11_32_release/conformance_overwrite_node
[300/332] Linking CXX executable gnu_14.3_cxx11_32_release/conformance_async_node
[301/332] Linking CXX executable gnu_14.3_cxx11_32_release/conformance_write_once_node
[302/332] Linking CXX executable gnu_14.3_cxx11_32_release/conformance_buffer_node
[303/332] Linking CXX executable gnu_14.3_cxx11_32_release/conformance_queue_node
[304/332] Linking CXX executable gnu_14.3_cxx11_32_release/conformance_priority_queue_node
[305/332] Linking CXX executable gnu_14.3_cxx11_32_release/conformance_sequencer_node
[306/332] Linking CXX executable gnu_14.3_cxx11_32_release/conformance_limiter_node
[307/332] Linking CXX executable gnu_14.3_cxx11_32_release/conformance_broadcast_node
[308/332] Linking CXX executable gnu_14.3_cxx11_32_release/conformance_indexer_node
[309/332] Linking CXX executable gnu_14.3_cxx11_32_release/conformance_split_node
[310/332] Linking CXX executable gnu_14.3_cxx11_32_release/conformance_composite_node
[311/332] Linking CXX executable gnu_14.3_cxx11_32_release/conformance_join_node
[312/332] Linking CXX executable gnu_14.3_cxx11_32_release/conformance_arena_constraints
[313/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_scalable_allocator
[314/332] Linking CXX executable gnu_14.3_cxx11_32_release/conformance_graph
[315/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_malloc_pools
[316/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_malloc_init_shutdown
[317/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_malloc_regression
[318/332] Linking C executable gnu_14.3_cxx11_32_release/test_malloc_pure_c
[319/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_malloc_used_by_lib
[320/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_malloc_shutdown_hang
[321/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_malloc_lib_unload
[322/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_malloc_atexit
[323/332] Building CXX object test/CMakeFiles/test_malloc_compliance.dir/tbbmalloc/test_malloc_compliance.cpp.o
[324/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_malloc_compliance
[325/332] Building CXX object test/CMakeFiles/test_malloc_overload_disable.dir/tbbmalloc/test_malloc_overload_disable.cpp.o
[326/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_malloc_overload_disable
[327/332] Building CXX object test/CMakeFiles/test_malloc_overload.dir/tbbmalloc/test_malloc_overload.cpp.o
[328/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_malloc_overload
[329/332] Building CXX object test/CMakeFiles/test_malloc_new_handler.dir/tbbmalloc/test_malloc_new_handler.cpp.o
[330/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_malloc_new_handler
[331/332] Building CXX object test/CMakeFiles/test_malloc_whitebox.dir/tbbmalloc/test_malloc_whitebox.cpp.o
[332/332] Linking CXX executable gnu_14.3_cxx11_32_release/test_malloc_whitebox
buildPhase completed in 8 minutes 1 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
Executing ctestCheckHook
ctest flags: -j12 --output-on-failure
Test project /build/source/build
        Start   1: test_tick_count
  1/138 Test   #1: test_tick_count ..........................   Passed    0.01 sec
        Start   2: test_allocators
  2/138 Test   #2: test_allocators ..........................   Passed    0.00 sec
        Start   3: test_arena_priorities
  3/138 Test   #3: test_arena_priorities ....................   Passed    0.01 sec
        Start   4: test_dynamic_link
  4/138 Test   #4: test_dynamic_link ........................   Passed    0.00 sec
        Start   5: test_collaborative_call_once
  5/138 Test   #5: test_collaborative_call_once .............   Passed    0.38 sec
        Start   6: test_concurrent_lru_cache
  6/138 Test   #6: test_concurrent_lru_cache ................   Passed    0.00 sec
        Start   7: test_concurrent_unordered_map
  7/138 Test   #7: test_concurrent_unordered_map ............   Passed    0.96 sec
        Start   8: test_concurrent_unordered_set
  8/138 Test   #8: test_concurrent_unordered_set ............   Passed    1.13 sec
        Start   9: test_concurrent_map
  9/138 Test   #9: test_concurrent_map ......................   Passed    0.33 sec
        Start  10: test_concurrent_set
 10/138 Test  #10: test_concurrent_set ......................   Passed    0.60 sec
        Start  11: test_concurrent_priority_queue
 11/138 Test  #11: test_concurrent_priority_queue ...........   Passed    0.07 sec
        Start  12: test_partitioner
 12/138 Test  #12: test_partitioner .........................   Passed    0.30 sec
        Start  13: test_parallel_for
 13/138 Test  #13: test_parallel_for ........................   Passed    3.35 sec
        Start  14: test_parallel_for_each
 14/138 Test  #14: test_parallel_for_each ...................   Passed    0.20 sec
        Start  15: test_parallel_reduce
 15/138 Test  #15: test_parallel_reduce .....................   Passed    1.25 sec
        Start  16: test_parallel_sort
 16/138 Test  #16: test_parallel_sort .......................   Passed    2.72 sec
        Start  17: test_parallel_invoke
 17/138 Test  #17: test_parallel_invoke .....................   Passed    0.18 sec
        Start  18: test_parallel_scan
 18/138 Test  #18: test_parallel_scan .......................   Passed    5.87 sec
        Start  19: test_parallel_pipeline
 19/138 Test  #19: test_parallel_pipeline ...................   Passed    2.42 sec
        Start  20: test_eh_algorithms
 20/138 Test  #20: test_eh_algorithms .......................   Passed    1.42 sec
        Start  21: test_blocked_range
 21/138 Test  #21: test_blocked_range .......................   Passed    0.00 sec
        Start  22: test_concurrent_vector
 22/138 Test  #22: test_concurrent_vector ...................   Passed    0.49 sec
        Start  23: test_task_group
 23/138 Test  #23: test_task_group ..........................   Passed    0.58 sec
        Start  24: test_concurrent_hash_map
 24/138 Test  #24: test_concurrent_hash_map .................   Passed    0.04 sec
        Start  25: test_task_arena
 25/138 Test  #25: test_task_arena ..........................   Passed    7.51 sec
        Start  26: test_parallel_phase
 26/138 Test  #26: test_parallel_phase ......................   Passed    5.90 sec
        Start  27: test_enumerable_thread_specific
 27/138 Test  #27: test_enumerable_thread_specific ..........   Passed    0.12 sec
        Start  28: test_concurrent_queue
 28/138 Test  #28: test_concurrent_queue ....................   Passed    0.45 sec
        Start  29: test_resumable_tasks
 29/138 Test  #29: test_resumable_tasks .....................   Passed    6.06 sec
        Start  30: test_mutex
 30/138 Test  #30: test_mutex ...............................***Failed    1.40 sec
[doctest] doctest version is "2.4.11"
[doctest] run with "--help" for options
===============================================================================
test/tbb/test_mutex.cpp:113:
TEST CASE:  Transaction test

test/tbb/test_mutex.cpp:109: FATAL ERROR: REQUIRE( n_transactions_attempted.load(std::memory_order_relaxed) ) is NOT correct!
  values: REQUIRE( 0 )
  logged: ERROR for 0x5659d632: transactions were never attempted

===============================================================================
[doctest] test cases:      12 |      11 passed | 1 failed | 0 skipped
[doctest] assertions: 2108613 | 2108612 passed | 1 failed |
[doctest] Status: FAILURE!

        Start  31: test_function_node
 31/138 Test  #31: test_function_node .......................   Passed    0.83 sec
        Start  32: test_multifunction_node
 32/138 Test  #32: test_multifunction_node ..................   Passed    0.82 sec
        Start  33: test_broadcast_node
 33/138 Test  #33: test_broadcast_node ......................   Passed    0.04 sec
        Start  34: test_buffer_node
 34/138 Test  #34: test_buffer_node .........................   Passed    0.03 sec
        Start  35: test_composite_node
 35/138 Test  #35: test_composite_node ......................   Passed    1.44 sec
        Start  36: test_continue_node
 36/138 Test  #36: test_continue_node .......................   Passed    1.13 sec
        Start  37: test_eh_flow_graph
 37/138 Test  #37: test_eh_flow_graph .......................   Passed    0.19 sec
        Start  38: test_flow_graph
 38/138 Test  #38: test_flow_graph ..........................   Passed    0.50 sec
        Start  39: test_flow_graph_priorities
 39/138 Test  #39: test_flow_graph_priorities ...............   Passed    0.50 sec
        Start  40: test_flow_graph_whitebox
 40/138 Test  #40: test_flow_graph_whitebox .................   Passed    0.01 sec
        Start  41: test_indexer_node
 41/138 Test  #41: test_indexer_node ........................   Passed    0.14 sec
        Start  42: test_join_node
 42/138 Test  #42: test_join_node ...........................   Passed    0.40 sec
        Start  43: test_join_node_key_matching
 43/138 Test  #43: test_join_node_key_matching ..............   Passed    0.04 sec
        Start  44: test_join_node_key_matching_n_args
 44/138 Test  #44: test_join_node_key_matching_n_args .......   Passed    0.20 sec
        Start  45: test_join_node_msg_key_matching
 45/138 Test  #45: test_join_node_msg_key_matching ..........   Passed    0.03 sec
        Start  46: test_join_node_msg_key_matching_n_args
 46/138 Test  #46: test_join_node_msg_key_matching_n_args ...   Passed    0.21 sec
        Start  47: test_join_node_preview
 47/138 Test  #47: test_join_node_preview ...................   Passed    0.00 sec
        Start  48: test_limiter_node
 48/138 Test  #48: test_limiter_node ........................   Passed    0.47 sec
        Start  49: test_priority_queue_node
 49/138 Test  #49: test_priority_queue_node .................   Passed    0.01 sec
        Start  50: test_queue_node
 50/138 Test  #50: test_queue_node ..........................   Passed    0.07 sec
        Start  51: test_sequencer_node
 51/138 Test  #51: test_sequencer_node ......................   Passed    0.02 sec
        Start  52: test_split_node
 52/138 Test  #52: test_split_node ..........................   Passed    0.07 sec
        Start  53: test_tagged_msg
 53/138 Test  #53: test_tagged_msg ..........................   Passed    0.00 sec
        Start  54: test_overwrite_node
 54/138 Test  #54: test_overwrite_node ......................   Passed    0.54 sec
        Start  55: test_write_once_node
 55/138 Test  #55: test_write_once_node .....................   Passed    0.54 sec
        Start  56: test_async_node
 56/138 Test  #56: test_async_node ..........................   Passed    6.68 sec
        Start  57: test_input_node
 57/138 Test  #57: test_input_node ..........................   Passed    0.02 sec
        Start  58: test_profiling
 58/138 Test  #58: test_profiling ...........................   Passed    0.00 sec
        Start  59: test_concurrent_queue_whitebox
 59/138 Test  #59: test_concurrent_queue_whitebox ...........   Passed    0.26 sec
        Start  60: test_intrusive_list
 60/138 Test  #60: test_intrusive_list ......................   Passed    0.39 sec
        Start  61: test_semaphore
 61/138 Test  #61: test_semaphore ...........................   Passed    3.24 sec
        Start  62: test_environment_whitebox
 62/138 Test  #62: test_environment_whitebox ................   Passed    0.04 sec
        Start  63: test_hw_concurrency
 63/138 Test  #63: test_hw_concurrency ......................   Passed    0.00 sec
        Start  64: test_eh_thread
 64/138 Test  #64: test_eh_thread ...........................   Passed    0.20 sec
        Start  65: test_global_control
 65/138 Test  #65: test_global_control ......................   Passed    0.19 sec
        Start  66: test_task
 66/138 Test  #66: test_task ................................   Passed    0.69 sec
        Start  67: test_concurrent_monitor
 67/138 Test  #67: test_concurrent_monitor ..................   Passed    0.09 sec
        Start  68: test_scheduler_mix
 68/138 Test  #68: test_scheduler_mix .......................   Passed    2.10 sec
        Start  69: test_handle_perror
 69/138 Test  #69: test_handle_perror .......................   Passed    0.00 sec
        Start  70: test_arena_constraints
 70/138 Test  #70: test_arena_constraints ...................   Passed    0.01 sec
        Start  71: test_tbb_fork
 71/138 Test  #71: test_tbb_fork ............................   Passed    0.68 sec
        Start  72: test_tbb_header
 72/138 Test  #72: test_tbb_header ..........................   Passed    0.00 sec
        Start  73: test_openmp
 73/138 Test  #73: test_openmp ..............................   Passed    0.02 sec
        Start  74: conformance_tick_count
 74/138 Test  #74: conformance_tick_count ...................   Passed    0.00 sec
        Start  75: conformance_allocators
 75/138 Test  #75: conformance_allocators ...................   Passed    1.54 sec
        Start  76: conformance_mutex
 76/138 Test  #76: conformance_mutex ........................   Passed    0.45 sec
        Start  77: conformance_task_group
 77/138 Test  #77: conformance_task_group ...................   Passed    0.00 sec
        Start  78: conformance_task_group_context
 78/138 Test  #78: conformance_task_group_context ...........   Passed    0.00 sec
        Start  79: conformance_task_arena
 79/138 Test  #79: conformance_task_arena ...................   Passed    0.01 sec
        Start  80: conformance_collaborative_call_once
 80/138 Test  #80: conformance_collaborative_call_once ......   Passed    0.01 sec
        Start  81: conformance_concurrent_lru_cache
 81/138 Test  #81: conformance_concurrent_lru_cache .........   Passed    0.01 sec
        Start  82: conformance_concurrent_unordered_map
 82/138 Test  #82: conformance_concurrent_unordered_map .....   Passed    0.09 sec
        Start  83: conformance_concurrent_unordered_set
 83/138 Test  #83: conformance_concurrent_unordered_set .....   Passed    0.07 sec
        Start  84: conformance_concurrent_map
 84/138 Test  #84: conformance_concurrent_map ...............   Passed    0.11 sec
        Start  85: conformance_concurrent_set
 85/138 Test  #85: conformance_concurrent_set ...............   Passed    0.11 sec
        Start  86: conformance_concurrent_priority_queue
 86/138 Test  #86: conformance_concurrent_priority_queue ....   Passed    0.11 sec
        Start  87: conformance_parallel_for
 87/138 Test  #87: conformance_parallel_for .................   Passed    2.32 sec
        Start  88: conformance_parallel_for_each
 88/138 Test  #88: conformance_parallel_for_each ............   Passed    0.04 sec
        Start  89: conformance_parallel_reduce
 89/138 Test  #89: conformance_parallel_reduce ..............   Passed    0.27 sec
        Start  90: conformance_parallel_scan
 90/138 Test  #90: conformance_parallel_scan ................   Passed    0.00 sec
        Start  91: conformance_parallel_sort
 91/138 Test  #91: conformance_parallel_sort ................   Passed    0.03 sec
        Start  92: conformance_parallel_pipeline
 92/138 Test  #92: conformance_parallel_pipeline ............   Passed    0.33 sec
        Start  93: conformance_parallel_invoke
 93/138 Test  #93: conformance_parallel_invoke ..............   Passed    0.17 sec
        Start  94: conformance_blocked_range
 94/138 Test  #94: conformance_blocked_range ................   Passed    0.31 sec
        Start  95: conformance_blocked_range2d
 95/138 Test  #95: conformance_blocked_range2d ..............   Passed    0.82 sec
        Start  96: conformance_blocked_range3d
 96/138 Test  #96: conformance_blocked_range3d ..............   Passed    0.21 sec
        Start  97: conformance_blocked_nd_range
 97/138 Test  #97: conformance_blocked_nd_range .............   Passed    0.16 sec
        Start  98: conformance_concurrent_vector
 98/138 Test  #98: conformance_concurrent_vector ............   Passed    1.40 sec
        Start  99: conformance_global_control
 99/138 Test  #99: conformance_global_control ...............   Passed    0.73 sec
        Start 100: conformance_concurrent_hash_map
100/138 Test #100: conformance_concurrent_hash_map ..........   Passed    1.03 sec
        Start 101: conformance_enumerable_thread_specific
101/138 Test #101: conformance_enumerable_thread_specific ...   Passed    0.77 sec
        Start 102: conformance_combinable
102/138 Test #102: conformance_combinable ...................   Passed    0.79 sec
        Start 103: conformance_concurrent_queue
103/138 Test #103: conformance_concurrent_queue .............   Passed    2.74 sec
        Start 104: conformance_resumable_tasks
104/138 Test #104: conformance_resumable_tasks ..............   Passed    0.00 sec
        Start 105: conformance_version
105/138 Test #105: conformance_version ......................   Passed    0.00 sec
        Start 106: conformance_function_node
106/138 Test #106: conformance_function_node ................   Passed    0.01 sec
        Start 107: conformance_multifunction_node
107/138 Test #107: conformance_multifunction_node ...........   Passed    0.01 sec
        Start 108: conformance_input_node
108/138 Test #108: conformance_input_node ...................   Passed    0.66 sec
        Start 109: conformance_continue_node
109/138 Test #109: conformance_continue_node ................   Passed    0.00 sec
        Start 110: conformance_async_node
110/138 Test #110: conformance_async_node ...................   Passed    0.01 sec
        Start 111: conformance_overwrite_node
111/138 Test #111: conformance_overwrite_node ...............   Passed    0.00 sec
        Start 112: conformance_write_once_node
112/138 Test #112: conformance_write_once_node ..............   Passed    0.00 sec
        Start 113: conformance_buffer_node
113/138 Test #113: conformance_buffer_node ..................   Passed    0.00 sec
        Start 114: conformance_queue_node
114/138 Test #114: conformance_queue_node ...................   Passed    0.00 sec
        Start 115: conformance_priority_queue_node
115/138 Test #115: conformance_priority_queue_node ..........   Passed    0.00 sec
        Start 116: conformance_sequencer_node
116/138 Test #116: conformance_sequencer_node ...............   Passed    0.00 sec
        Start 117: conformance_limiter_node
117/138 Test #117: conformance_limiter_node .................   Passed    0.00 sec
        Start 118: conformance_broadcast_node
118/138 Test #118: conformance_broadcast_node ...............   Passed    0.00 sec
        Start 119: conformance_composite_node
119/138 Test #119: conformance_composite_node ...............   Passed    0.00 sec
        Start 120: conformance_indexer_node
120/138 Test #120: conformance_indexer_node .................   Passed    0.00 sec
        Start 121: conformance_split_node
121/138 Test #121: conformance_split_node ...................   Passed    0.00 sec
        Start 122: conformance_join_node
122/138 Test #122: conformance_join_node ....................   Passed    0.00 sec
        Start 123: conformance_graph
123/138 Test #123: conformance_graph ........................   Passed    0.00 sec
        Start 124: conformance_arena_constraints
124/138 Test #124: conformance_arena_constraints ............   Passed    0.00 sec
        Start 125: test_scalable_allocator
125/138 Test #125: test_scalable_allocator ..................   Passed    0.88 sec
        Start 126: test_malloc_pools
126/138 Test #126: test_malloc_pools ........................   Passed    1.16 sec
        Start 127: test_malloc_init_shutdown
127/138 Test #127: test_malloc_init_shutdown ................   Passed    0.00 sec
        Start 128: test_malloc_regression
128/138 Test #128: test_malloc_regression ...................   Passed    0.02 sec
        Start 129: test_malloc_shutdown_hang
129/138 Test #129: test_malloc_shutdown_hang ................   Passed    0.54 sec
        Start 130: test_malloc_compliance
130/138 Test #130: test_malloc_compliance ...................   Passed    8.23 sec
        Start 131: test_malloc_used_by_lib
131/138 Test #131: test_malloc_used_by_lib ..................   Passed    0.00 sec
        Start 132: test_malloc_lib_unload
132/138 Test #132: test_malloc_lib_unload ...................   Passed    0.00 sec
        Start 133: test_malloc_pure_c
133/138 Test #133: test_malloc_pure_c .......................   Passed    0.03 sec
        Start 134: test_malloc_whitebox
134/138 Test #134: test_malloc_whitebox .....................   Passed    2.86 sec
        Start 135: test_malloc_atexit
135/138 Test #135: test_malloc_atexit .......................   Passed    0.00 sec
        Start 136: test_malloc_overload
136/138 Test #136: test_malloc_overload .....................   Passed    0.02 sec
        Start 137: test_malloc_overload_disable
137/138 Test #137: test_malloc_overload_disable .............   Passed    0.00 sec
        Start 138: test_malloc_new_handler
138/138 Test #138: test_malloc_new_handler ..................   Passed    0.01 sec

99% tests passed, 1 tests failed out of 138

Total Test time (real) =  95.81 sec

The following tests FAILED:
	30 - test_mutex (Failed)
Errors while running CTest
```
### Additional context

From Matrix chat, I ran these commands deducing its the 32-bit version of onetbb that's failing to build
it says: for full logs, see nix log /nix/store/wrfgidplqz519gkdzv55khvibdi6xddq-onetbb-2022.2.0.drv

nix --extra-experimental-features nix-command eval -f '<nixpkgs>' onetbb.drvPath
"/nix/store/3nh3nr6mq1c8b87zqqzgnd3h5x6khczp-onetbb-2022.2.0.drv"

 nix --extra-experimental-features nix-command eval -f '<nixpkgs>' lib.version
"25.11pre878042.544961dfcce8"

### System metadata

 nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.12, NixOS, 25.05 (Warbler), 25.05.811461.81b927b14b7b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos, nixos-hardware, nixpkgs"`
 - nixpkgs: `/nix/store/kwaxbb4p171vrmgncbvz5gq611y8jfjp-nixos/nixos`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/453597
