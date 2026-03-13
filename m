From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] music-assistant: replace all pre-compiled binaries, music-assistant: bring back airplay support
Date: Fri, 13 Mar 2026 21:16:53 +0000
Message-ID: <492341.c4058037546@nixpkgs.nixlore.dev>
In-Reply-To: <492341@nixpkgs.nixlore.dev>
References: <492341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492341#issuecomment-4058037546
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A little more from the crash log:
```
Application Specific Information:
abort() called
Invalid dylib load. Clients should not load the unversioned libcrypto dylib as it does not have a stable ABI.


Thread 0 Crashed::  Dispatch queue: com.apple.main-thread
0   libsystem_kernel.dylib        	       0x1836a15b0 __pthread_kill + 8
1   libsystem_pthread.dylib       	       0x1836db888 pthread_kill + 296
2   libsystem_c.dylib             	       0x1835e0850 abort + 124
3   libcrypto.dylib               	       0x281befeac __report_load.cold.1 + 52
4   libcrypto.dylib               	       0x281befba4 __report_load + 356
5   dyld                          	       0x18332ec24 invocation function for block in dyld4::Loader::findAndRunAllInitializers(dyld4::RuntimeState&) const + 444
6   dyld                          	       0x18336ce48 invocation function for block in dyld3::MachOAnalyzer::forEachInitializer(Diagnostics&, dyld3::MachOAnalyzer::VMAddrConverter const&, void (unsigned int) block_pointer, void const*) const + 324
7   dyld                          	       0x18338bc44 invocation function for block in mach_o::Header::forEachSection(void (mach_o::Header::SectionInfo const&, bool&) block_pointer) const + 312
8   dyld                          	       0x183388868 mach_o::Header::forEachLoadCommand(void (load_command const*, bool&) block_pointer) const + 208
9   dyld                          	       0x18338a100 mach_o::Header::forEachSection(void (mach_o::Header::SectionInfo const&, bool&) block_pointer) const + 124
10  dyld                          	       0x18336c938 dyld3::MachOAnalyzer::forEachInitializer(Diagnostics&, dyld3::MachOAnalyzer::VMAddrConverter const&, void (unsigned int) block_pointer, void const*) const + 516
11  dyld                          	       0x18332e9dc dyld4::Loader::findAndRunAllInitializers(dyld4::RuntimeState&) const + 172
12  dyld                          	       0x18333a5ec dyld4::PrebuiltLoader::runInitializers(dyld4::RuntimeState&) const + 44
13  dyld                          	       0x18332f1d0 dyld4::Loader::runInitializersBottomUp(dyld4::RuntimeState&, lsl::Vector<dyld4::Loader const*>&, lsl::Vector<dyld4::Loader const*>&) const + 380
14  dyld                          	       0x183333d9c dyld4::Loader::runInitializersBottomUpPlusUpwardLinks(dyld4::RuntimeState&) const::$_0::operator()() const + 68
15  dyld                          	       0x18332f4b8 dyld4::Loader::runInitializersBottomUpPlusUpwardLinks(dyld4::RuntimeState&) const + 716
16  dyld                          	       0x18335399c dyld4::APIs::dlopen_from(char const*, int, void*)::$_0::operator()() const + 1740
17  dyld                          	       0x1833482ac dyld4::APIs::dlopen_from(char const*, int, void*) + 1104
18  dyld                          	       0x183347db0 dyld4::APIs::dlopen(char const*, int) + 128
19  cliraop                       	       0x1047fa71c cross_ssl_load + 44
20  cliraop                       	       0x104800418 main + 4616
21  dyld                          	       0x183311d54 start + 7184

Thread 1::  Dispatch queue: com.apple.CoreAnalytics::Client XPC Send
0   dyld                          	       0x183345468 dyld4::APIs::_dyld_get_image_uuid(mach_header const*, unsigned char*) + 60
1   libsystem_trace.dylib         	       0x183413f94 _os_activity_stream_reflect + 244
2   libsystem_trace.dylib         	       0x18341caa4 _os_log_impl_stream + 512
3   libsystem_trace.dylib         	       0x18340a3f8 _os_log_impl_flatten_and_send + 10192
4   libsystem_trace.dylib         	       0x183407c10 _os_log + 168
5   libsystem_trace.dylib         	       0x18340b008 _os_log_debug_impl + 28
6   CoreAnalytics                 	       0x18cf606d4 <deduplicated_symbol> + 52
7   CoreAnalytics                 	       0x18cf59498 invocation function for block in CoreAnalytics::Client::sendXpcMessage_sync(applesauce::xpc::dict, XPCMessagePriority, bool, bool) + 236
8   libdispatch.dylib             	       0x18352e4d0 _dispatch_block_async_invoke2 + 148
9   libdispatch.dylib             	       0x183538ad4 _dispatch_client_callout + 16
10  libdispatch.dylib             	       0x1835274e8 _dispatch_lane_serial_drain + 740
11  libdispatch.dylib             	       0x183527fc4 _dispatch_lane_invoke + 388
12  libdispatch.dylib             	       0x183532474 _dispatch_root_queue_drain_deferred_wlh + 292
13  libdispatch.dylib             	       0x183531d6c _dispatch_workloop_worker_thread + 692
14  libsystem_pthread.dylib       	       0x1836d7e4c _pthread_wqthread + 292
15  libsystem_pthread.dylib       	       0x1836d6b9c start_wqthread + 8


Thread 0 crashed with ARM Thread State (64-bit):
    x0: 0x0000000000000000   x1: 0x0000000000000000   x2: 0x0000000000000000   x3: 0x0000000000000000
    x4: 0x0000000281bf036f   x5: 0x000000016b604910   x6: 0x000000000000000a   x7: 0x0000000000000403
    x8: 0xdb83af65293f2864   x9: 0xdb83af64c6a6d964  x10: 0x0000000000000002  x11: 0x0000010000000000
   x12: 0x00000000fffffffd  x13: 0x0000000000000000  x14: 0x0000000000000000  x15: 0x0000000000000000
   x16: 0x0000000000000148  x17: 0x00000001f0f60fc0  x18: 0x0000000000000000  x19: 0x0000000000000006
   x20: 0x0000000000000103  x21: 0x00000001ef99f1e0  x22: 0x0000000295554f08  x23: 0x0000000281bef118
   x24: 0x0000000000000006  x25: 0x00000000000000a0  x26: 0x0000000281bef338  x27: 0x0000000281bef0c0
   x28: 0x0000000000000010   fp: 0x000000016b6048c0   lr: 0x00000001836db888
    sp: 0x000000016b6048a0   pc: 0x00000001836a15b0 cpsr: 0x40000000
   far: 0x0000000000000000  esr: 0x56000080 (Syscall)

Binary Images:
       0x1047f8000 -        0x104817fff cliraop (*) <f26d2b1f-3456-3c54-8263-4814306dd437> */cliraop
       0x10521c000 -        0x1055d7fff libcrypto.3.dylib (*) <dbdce8e8-8362-3521-a748-e9a9de109b98> /Volumes/VOLUME/*/libcrypto.3.dylib
       0x183698000 -        0x1836d449f libsystem_kernel.dylib (*) <78ec33a6-6330-3836-8900-eb90836936e8> /usr/lib/system/libsystem_kernel.dylib
       0x1836d5000 -        0x1836e1acb libsystem_pthread.dylib (*) <0596a7b6-bce2-3f06-a2e8-3eaab5371ed8> /usr/lib/system/libsystem_pthread.dylib
       0x183567000 -        0x1835e9047 libsystem_c.dylib (*) <eb569350-0696-3397-838e-0344948107c0> /usr/lib/system/libsystem_c.dylib
       0x281bef000 -        0x281bf057f libcrypto.dylib (*) <830c3b6f-0abf-3891-852b-493a1777acaf> /usr/lib/libcrypto.dylib
       0x183309000 -        0x1833a8713 dyld (*) <044cd67e-3a0a-3ca4-8bb3-a9687d5328fe> /usr/lib/dyld
               0x0 - 0xffffffffffffffff ??? (*) <00000000-0000-0000-0000-000000000000> ???
       0x183403000 -        0x18342395f libsystem_trace.dylib (*) <2ce5667a-97c5-35f3-8124-bb48185d0d3d> /usr/lib/system/libsystem_trace.dylib
       0x18cf3b000 -        0x18cf6ad5f com.apple.analyticsd (1.0) <5dc2d1d6-8eb5-36b9-981d-baea1e9476d9> /System/Library/PrivateFrameworks/CoreAnalytics.framework/Versions/A/CoreAnalytics
       0x18351d000 -        0x183563e5f libdispatch.dylib (*) <4c58ab31-f363-3e75-a8f8-302105812dbf> /usr/lib/system/libdispatch.dylib
```
