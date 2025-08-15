From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcamera: 0.5.1 -> 0.5.2
Date: Fri, 15 Aug 2025 17:03:44 +0000
Message-ID: <431897.c3192194602@nixpkgs.nixlore.dev>
In-Reply-To: <431897@nixpkgs.nixlore.dev>
References: <431897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431897#issuecomment-3192194602
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to fix an annoying wireplumber crash seen on my ThinkPad X1 Carbon Gen 11:
```
(gdb) thread apply all bt full

Thread 11 (Thread 0x7fd7b37fe6c0 (LWP 174846)):
#0  0x00007fd7cdb20c3d in syscall () from /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libc.so.6
No symbol table info available.
#1  0x00007fd7c49683ae in ust_listener_thread () from /nix/store/7187cnjpbl3bkq5r75nxikyif82drv7p-lttng-ust-2.14.0/lib/liblttng-ust.so.1
No symbol table info available.
#2  0x00007fd7cda9af08 in start_thread () from /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libc.so.6
No symbol table info available.
#3  0x00007fd7cdb230ac in __clone3 () from /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libc.so.6
No symbol table info available.

Thread 10 (Thread 0x7fd7cd0ae6c0 (LWP 174830)):
#0  0x00007fd7cdb2357a in epoll_wait () from /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libc.so.6
No symbol table info available.
#1  0x00007fd7cdc550a2 in impl_pollfd_wait () from /nix/store/8cvcp6j894ah8z3wk6kzbhfvla6zjl7g-pipewire-1.4.6/lib/spa-0.2/support/libspa-support.so
No symbol table info available.
#2  0x00007fd7cdc3ef5f in loop_iterate () from /nix/store/8cvcp6j894ah8z3wk6kzbhfvla6zjl7g-pipewire-1.4.6/lib/spa-0.2/support/libspa-support.so
No symbol table info available.
#3  0x00007fd7cdeb3827 in do_loop () from /nix/store/8cvcp6j894ah8z3wk6kzbhfvla6zjl7g-pipewire-1.4.6/lib/libpipewire-0.3.so.0
No symbol table info available.
#4  0x00007fd7cda9af08 in start_thread () from /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libc.so.6
No symbol table info available.
#5  0x00007fd7cdb230ac in __clone3 () from /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libc.so.6
No symbol table info available.

--Type <RET> for more, q to quit, c to continue without paging--
Thread 9 (Thread 0x7fd7c773f6c0 (LWP 174833)):
#0  0x00007fd7cdb20c3d in syscall () from /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libc.so.6
No symbol table info available.
#1  0x00007fd7cdf84aa0 in g_cond_wait_until () from /nix/store/kww24b3s330m61gy3n7fdl6517vpayv6-glib-2.84.3/lib/libglib-2.0.so.0
No symbol table info available.
#2  0x00007fd7cdf15b3b in g_async_queue_pop_intern_unlocked () from /nix/store/kww24b3s330m61gy3n7fdl6517vpayv6-glib-2.84.3/lib/libglib-2.0.so.0
No symbol table info available.
#3  0x00007fd7cdf853ca in g_thread_pool_thread_proxy () from /nix/store/kww24b3s330m61gy3n7fdl6517vpayv6-glib-2.84.3/lib/libglib-2.0.so.0
No symbol table info available.
#4  0x00007fd7cdf84d2d in g_thread_proxy () from /nix/store/kww24b3s330m61gy3n7fdl6517vpayv6-glib-2.84.3/lib/libglib-2.0.so.0
No symbol table info available.
#5  0x00007fd7cda9af08 in start_thread () from /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libc.so.6
No symbol table info available.
#6  0x00007fd7cdb230ac in __clone3 () from /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libc.so.6
No symbol table info available.

Thread 8 (Thread 0x7fd7c673d6c0 (LWP 174835)):
#0  0x00007fd7cdb2357a in epoll_wait () from /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libc.so.6
No symbol table info available.
#1  0x00007fd7cdc550a2 in impl_pollfd_wait () from /nix/store/8cvcp6j894ah8z3wk6kzbhfvla6zjl7g-pipewire-1.4.6/lib/spa-0.2/support/libspa-support.so
No symbol table info available.
#2  0x00007fd7cdc3ef5f in loop_iterate () from /nix/store/8cvcp6j894ah8z3wk6kzbhfvla6zjl7g-pipewire-1.4.6/lib/spa-0.2/support/libspa-support.so
No symbol table info available.
#3  0x00007fd7cde35d46 in do_loop () from /nix/store/8cvcp6j894ah8z3wk6kzbhfvla6zjl7g-pipewire-1.4.6/lib/libpipewir--Type <RET> for more, q to quit, c to continue without paging--
e-0.3.so.0
No symbol table info available.
#4  0x00007fd7cda9af08 in start_thread () from /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libc.so.6
No symbol table info available.
#5  0x00007fd7cdb230ac in __clone3 () from /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libc.so.6
No symbol table info available.

Thread 7 (Thread 0x7fd7cdc5ec40 (LWP 174829)):
#0  0x00007fd7cda97249 in __futex_abstimed_wait_common () from /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libc.so.6
No symbol table info available.
#1  0x00007fd7cda99f89 in pthread_cond_wait@@GLIBC_2.3.2 () from /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libc.so.6
No symbol table info available.
#2  0x00007fd7c4e1b223 in libcamera::CameraManager::Private::start() () from /nix/store/i51ips5j8q89q1r2lrn7fzhppbamvplh-libcamera-0.5.1/lib/libcamera.so.0.5
No symbol table info available.
#3  0x00007fd7c4e1b338 in libcamera::CameraManager::start() () from /nix/store/i51ips5j8q89q1r2lrn7fzhppbamvplh-libcamera-0.5.1/lib/libcamera.so.0.5
No symbol table info available.
#4  0x00007fd7c4f3a036 in libcamera_manager_acquire(int&) () from /nix/store/8cvcp6j894ah8z3wk6kzbhfvla6zjl7g-pipewire-1.4.6/lib/spa-0.2/libcamera/libspa-libcamera.so
No symbol table info available.
#5  0x00007fd7c4f3b38e in impl_device_add_listener(void*, spa_hook*, spa_device_events const*, void*) () from /nix/store/8cvcp6j894ah8z3wk6kzbhfvla6zjl7g-pipewire-1.4.6/lib/spa-0.2/libcamera/libspa-libcamera.so
No symbol table info available.
#6  0x00007fd7ce0dbee5 in wp_spa_device_activate_execute_step () from /nix/store/yv426q9404f0vvbw0388wr56m30si4fx-wireplumber-0.5.10/lib/libwireplumber-0.5.so.0
No symbol table info available.
#7  0x00007fd7ce110edc in wp_transition_advance () from /nix/store/yv426q9404f0vvbw0388wr56m30si4fx-wireplumber-0.5.10/lib/libwireplumber-0.5.so.0
--Type <RET> for more, q to quit, c to continue without paging--
No symbol table info available.
#8  0x00007fd7ce0ed57c in wp_object_advance_transitions () from /nix/store/yv426q9404f0vvbw0388wr56m30si4fx-wireplumber-0.5.10/lib/libwireplumber-0.5.so.0
No symbol table info available.
#9  0x00007fd7cdf4c249 in g_idle_dispatch () from /nix/store/kww24b3s330m61gy3n7fdl6517vpayv6-glib-2.84.3/lib/libglib-2.0.so.0
No symbol table info available.
#10 0x00007fd7cdf4ef6d in g_main_context_dispatch_unlocked () from /nix/store/kww24b3s330m61gy3n7fdl6517vpayv6-glib-2.84.3/lib/libglib-2.0.so.0
No symbol table info available.
#11 0x00007fd7cdf512b8 in g_main_context_iterate_unlocked.isra () from /nix/store/kww24b3s330m61gy3n7fdl6517vpayv6-glib-2.84.3/lib/libglib-2.0.so.0
No symbol table info available.
#12 0x00007fd7cdf51da7 in g_main_loop_run () from /nix/store/kww24b3s330m61gy3n7fdl6517vpayv6-glib-2.84.3/lib/libglib-2.0.so.0
No symbol table info available.
#13 0x000000000040270a in main ()
No symbol table info available.

Thread 6 (Thread 0x7fd7b3fff6c0 (LWP 174845)):
#0  0x00007fd7cdb20c3d in syscall () from /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libc.so.6
No symbol table info available.
#1  0x00007fd7c49683ae in ust_listener_thread () from /nix/store/7187cnjpbl3bkq5r75nxikyif82drv7p-lttng-ust-2.14.0/lib/liblttng-ust.so.1
No symbol table info available.
#2  0x00007fd7cda9af08 in start_thread () from /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libc.so.6
No symbol table info available.
#3  0x00007fd7cdb230ac in __clone3 () from /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libc.so.6
No symbol table info available.

Thread 5 (Thread 0x7fd7c57dc6c0 (LWP 174836)):
--Type <RET> for more, q to quit, c to continue without paging--
#0  0x00007fd7cdb20c3d in syscall () from /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libc.so.6
No symbol table info available.
#1  0x00007fd7cdf84aa0 in g_cond_wait_until () from /nix/store/kww24b3s330m61gy3n7fdl6517vpayv6-glib-2.84.3/lib/libglib-2.0.so.0
No symbol table info available.
#2  0x00007fd7cdf15b3b in g_async_queue_pop_intern_unlocked () from /nix/store/kww24b3s330m61gy3n7fdl6517vpayv6-glib-2.84.3/lib/libglib-2.0.so.0
No symbol table info available.
#3  0x00007fd7cdf853ca in g_thread_pool_thread_proxy () from /nix/store/kww24b3s330m61gy3n7fdl6517vpayv6-glib-2.84.3/lib/libglib-2.0.so.0
No symbol table info available.
#4  0x00007fd7cdf84d2d in g_thread_proxy () from /nix/store/kww24b3s330m61gy3n7fdl6517vpayv6-glib-2.84.3/lib/libglib-2.0.so.0
No symbol table info available.
#5  0x00007fd7cda9af08 in start_thread () from /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libc.so.6
No symbol table info available.
#6  0x00007fd7cdb230ac in __clone3 () from /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libc.so.6
No symbol table info available.

Thread 4 (Thread 0x7fd7c6f3e6c0 (LWP 174834)):
#0  0x00007fd7cdb14d90 in ppoll () from /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libc.so.6
No symbol table info available.
#1  0x00007fd7cdf513a8 in g_main_context_iterate_unlocked.isra () from /nix/store/kww24b3s330m61gy3n7fdl6517vpayv6-glib-2.84.3/lib/libglib-2.0.so.0
No symbol table info available.
#2  0x00007fd7cdf51da7 in g_main_loop_run () from /nix/store/kww24b3s330m61gy3n7fdl6517vpayv6-glib-2.84.3/lib/libglib-2.0.so.0
No symbol table info available.
#3  0x00007fd7cd73f64e in gdbus_shared_thread_func () from /nix/store/kww24b3s330m61gy3n7fdl6517vpayv6-glib-2.84.3/lib/libgio-2.0.so.0
No symbol table info available.
--Type <RET> for more, q to quit, c to continue without paging--c
#4  0x00007fd7cdf84d2d in g_thread_proxy () from /nix/store/kww24b3s330m61gy3n7fdl6517vpayv6-glib-2.84.3/lib/libglib-2.0.so.0
No symbol table info available.
#5  0x00007fd7cda9af08 in start_thread () from /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libc.so.6
No symbol table info available.
#6  0x00007fd7cdb230ac in __clone3 () from /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libc.so.6
No symbol table info available.

Thread 3 (Thread 0x7fd7c7fff6c0 (LWP 174832)):
#0  0x00007fd7cdb20c3d in syscall () from /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libc.so.6
No symbol table info available.
#1  0x00007fd7cdf845b9 in g_cond_wait () from /nix/store/kww24b3s330m61gy3n7fdl6517vpayv6-glib-2.84.3/lib/libglib-2.0.so.0
No symbol table info available.
#2  0x00007fd7cdf15b7b in g_async_queue_pop_intern_unlocked () from /nix/store/kww24b3s330m61gy3n7fdl6517vpayv6-glib-2.84.3/lib/libglib-2.0.so.0
No symbol table info available.
#3  0x00007fd7cdf8501f in g_thread_pool_spawn_thread () from /nix/store/kww24b3s330m61gy3n7fdl6517vpayv6-glib-2.84.3/lib/libglib-2.0.so.0
No symbol table info available.
#4  0x00007fd7cdf84d2d in g_thread_proxy () from /nix/store/kww24b3s330m61gy3n7fdl6517vpayv6-glib-2.84.3/lib/libglib-2.0.so.0
No symbol table info available.
#5  0x00007fd7cda9af08 in start_thread () from /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libc.so.6
No symbol table info available.
#6  0x00007fd7cdb230ac in __clone3 () from /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libc.so.6
No symbol table info available.

Thread 2 (Thread 0x7fd7cc8ad6c0 (LWP 174831)):
#0  0x00007fd7cdb14d90 in ppoll () from /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libc.so.6
No symbol table info available.
#1  0x00007fd7cdf513a8 in g_main_context_iterate_unlocked.isra () from /nix/store/kww24b3s330m61gy3n7fdl6517vpayv6-glib-2.84.3/lib/libglib-2.0.so.0
No symbol table info available.
#2  0x00007fd7cdf51b4f in g_main_context_iteration () from /nix/store/kww24b3s330m61gy3n7fdl6517vpayv6-glib-2.84.3/lib/libglib-2.0.so.0
No symbol table info available.
#3  0x00007fd7cdf51ba1 in glib_worker_main () from /nix/store/kww24b3s330m61gy3n7fdl6517vpayv6-glib-2.84.3/lib/libglib-2.0.so.0
No symbol table info available.
#4  0x00007fd7cdf84d2d in g_thread_proxy () from /nix/store/kww24b3s330m61gy3n7fdl6517vpayv6-glib-2.84.3/lib/libglib-2.0.so.0
No symbol table info available.
#5  0x00007fd7cda9af08 in start_thread () from /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libc.so.6
No symbol table info available.
#6  0x00007fd7cdb230ac in __clone3 () from /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libc.so.6
No symbol table info available.

Thread 1 (Thread 0x7fd7b2ffd6c0 (LWP 174847)):
#0  0x00007fd7c4e10c1b in libcamera::ipa::soft::IPAProxySoft::~IPAProxySoft() () from /nix/store/i51ips5j8q89q1r2lrn7fzhppbamvplh-libcamera-0.5.1/lib/libcamera.so.0.5
No symbol table info available.
#1  0x00007fd7c4e10cc1 in libcamera::ipa::soft::IPAProxySoft::~IPAProxySoft() () from /nix/store/i51ips5j8q89q1r2lrn7fzhppbamvplh-libcamera-0.5.1/lib/libcamera.so.0.5
No symbol table info available.
#2  0x00007fd7c4ed749e in libcamera::SoftwareIsp::SoftwareIsp(libcamera::PipelineHandler*, libcamera::CameraSensor const*, libcamera::ControlInfoMap*) () from /nix/store/i51ips5j8q89q1r2lrn7fzhppbamvplh-libcamera-0.5.1/lib/libcamera.so.0.5
No symbol table info available.
#3  0x00007fd7c4eafbc0 in libcamera::SimpleCameraData::init() () from /nix/store/i51ips5j8q89q1r2lrn7fzhppbamvplh-libcamera-0.5.1/lib/libcamera.so.0.5
No symbol table info available.
#4  0x00007fd7c4eb090d in libcamera::SimplePipelineHandler::match(libcamera::DeviceEnumerator*) () from /nix/store/i51ips5j8q89q1r2lrn7fzhppbamvplh-libcamera-0.5.1/lib/libcamera.so.0.5
No symbol table info available.
#5  0x00007fd7c4e1aff2 in libcamera::CameraManager::Private::pipelineFactoryMatch(libcamera::PipelineHandlerFactoryBase const*) () from /nix/store/i51ips5j8q89q1r2lrn7fzhppbamvplh-libcamera-0.5.1/lib/libcamera.so.0.5
No symbol table info available.
#6  0x00007fd7c4e1b9b2 in libcamera::CameraManager::Private::createPipelineHandlers() () from /nix/store/i51ips5j8q89q1r2lrn7fzhppbamvplh-libcamera-0.5.1/lib/libcamera.so.0.5
No symbol table info available.
#7  0x00007fd7c4e1ba86 in libcamera::CameraManager::Private::init() () from /nix/store/i51ips5j8q89q1r2lrn7fzhppbamvplh-libcamera-0.5.1/lib/libcamera.so.0.5
No symbol table info available.
#8  0x00007fd7c4e1bb7e in libcamera::CameraManager::Private::run() () from /nix/store/i51ips5j8q89q1r2lrn7fzhppbamvplh-libcamera-0.5.1/lib/libcamera.so.0.5
No symbol table info available.
#9  0x00007fd7c4aed064 in execute_native_thread_routine () from /nix/store/fkw48vh7ivlvlmhp4j30hy2gvg00jgin-gcc-14.3.0-lib/lib/libstdc++.so.6
No symbol table info available.
#10 0x00007fd7cda9af08 in start_thread () from /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libc.so.6
No symbol table info available.
#11 0x00007fd7cdb230ac in __clone3 () from /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libc.so.6
No symbol table info available.
```
I tested it by applying this in my overlay, and the crashes seem to be gone.

@vcunat, do you think this is ok to cherry-pick into staging-next?
