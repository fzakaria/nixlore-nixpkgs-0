From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs on/for ppc64
Date: Fri, 07 Nov 2025 18:37:24 +0000
Message-ID: <458983.c3504184857@nixpkgs.nixlore.dev>
In-Reply-To: <458983@nixpkgs.nixlore.dev>
References: <458983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458983#issuecomment-3504184857
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And the assertion failure when building in debug mode, in case this is related:
```
/nix/var/nix/builds/nix-build-nodejs-22.19.0.drv-724781-518467776/build/node-v22.19.0/out/Debug/mksnapshot --turbo_instruction_scheduling --stress-turbo-late-spilling "--target_os=linux" "--target_arch=ppc64" --startup_src /dev/shm/snapshot.cc --embedded_variant Default --embedded_src /dev/shm/embedded.S --no-native-code-counters


#
# Fatal error in ../../deps/v8/src/heap/base/active-system-pages.cc, line 19
# Debug check failed: RoundUp(user_page_size, page_size) >> page_size_bits <= ActiveSystemPages::kMaxPages (128 vs. 64).
#
#
#
#FailureMessage Object: 0x3fffca4c87b8
==== C stack trace ===============================

    /nix/var/nix/builds/nix-build-nodejs-22.19.0.drv-724781-518467776/build/node-v22.19.0/out/Debug/mksnapshot(v8::base::debug::StackTrace::StackTrace()-0x1398414) [0x13d83034]
    /nix/var/nix/builds/nix-build-nodejs-22.19.0.drv-724781-518467776/build/node-v22.19.0/out/Debug/mksnapshot() [0x12144390]
    /nix/var/nix/builds/nix-build-nodejs-22.19.0.drv-724781-518467776/build/node-v22.19.0/out/Debug/mksnapshot(V8_Fatal(char const*, int, char const*, ...)-0x2f46d64) [0x1211c814]
    /nix/var/nix/builds/nix-build-nodejs-22.19.0.drv-724781-518467776/build/node-v22.19.0/out/Debug/mksnapshot() [0x1211c878]
    /nix/var/nix/builds/nix-build-nodejs-22.19.0.drv-724781-518467776/build/node-v22.19.0/out/Debug/mksnapshot(V8_Dcheck(char const*, int, char const*)-0x2f46ccc) [0x1211c8dc]
    /nix/var/nix/builds/nix-build-nodejs-22.19.0.drv-724781-518467776/build/node-v22.19.0/out/Debug/mksnapshot(heap::base::ActiveSystemPages::Init(unsigned long, unsigned long, unsigned long)-0x359e390) [0x11a99238]
    /nix/var/nix/builds/nix-build-nodejs-22.19.0.drv-724781-518467776/build/node-v22.19.0/out/Debug/mksnapshot(v8::internal::MutablePageMetadata::MutablePageMetadata(v8::internal::Heap*, v8::internal::BaseSpace*, unsigned long, unsigned long, unsigned long, v8::internal::VirtualMemory, v8::internal::Executability, v8::internal::PageSize)-0x40960f8) [0x10f43678]
    /nix/var/nix/builds/nix-build-nodejs-22.19.0.drv-724781-518467776/build/node-v22.19.0/out/Debug/mksnapshot(v8::internal::PageMetadata::PageMetadata(v8::internal::Heap*, v8::internal::BaseSpace*, unsigned long, unsigned long, unsigned long, v8::internal::VirtualMemory, v8::internal::Executability)-0x4075cb8) [0x10f64e98]
    /nix/var/nix/builds/nix-build-nodejs-22.19.0.drv-724781-518467776/build/node-v22.19.0/out/Debug/mksnapshot(v8::internal::MemoryAllocator::AllocatePage(v8::internal::MemoryAllocator::AllocationMode, v8::internal::Space*, v8::internal::Executability)-0x40c44b0) [0x10f13d90]
    /nix/var/nix/builds/nix-build-nodejs-22.19.0.drv-724781-518467776/build/node-v22.19.0/out/Debug/mksnapshot(v8::internal::SemiSpace::Commit()-0x408a904) [0x10f4fbd4]
    /nix/var/nix/builds/nix-build-nodejs-22.19.0.drv-724781-518467776/build/node-v22.19.0/out/Debug/mksnapshot(v8::internal::SemiSpaceNewSpace::SemiSpaceNewSpace(v8::internal::Heap*, unsigned long, unsigned long)-0x408a320) [0x10f501d0]
    /nix/var/nix/builds/nix-build-nodejs-22.19.0.drv-724781-518467776/build/node-v22.19.0/out/Debug/mksnapshot(v8::internal::Heap::SetUpSpaces(v8::internal::LinearAllocationArea&, v8::internal::LinearAllocationArea&)-0x4173008) [0x10e60150]
    /nix/var/nix/builds/nix-build-nodejs-22.19.0.drv-724781-518467776/build/node-v22.19.0/out/Debug/mksnapshot(v8::internal::Isolate::Init(v8::internal::SnapshotData*, v8::internal::SnapshotData*, v8::internal::SnapshotData*, bool)-0x42e6170) [0x10cda928]
    /nix/var/nix/builds/nix-build-nodejs-22.19.0.drv-724781-518467776/build/node-v22.19.0/out/Debug/mksnapshot(v8::internal::Isolate::InitWithoutSnapshot()-0x42e4948) [0x10cdc168]
    /nix/var/nix/builds/nix-build-nodejs-22.19.0.drv-724781-518467776/build/node-v22.19.0/out/Debug/mksnapshot(v8::internal::SnapshotCreatorImpl::InitInternal(v8::StartupData const*)-0x3947290) [0x116ccd88]
    /nix/var/nix/builds/nix-build-nodejs-22.19.0.drv-724781-518467776/build/node-v22.19.0/out/Debug/mksnapshot(v8::internal::SnapshotCreatorImpl::SnapshotCreatorImpl(v8::internal::Isolate*, v8::Isolate::CreateParams const&)-0x394688c) [0x116cd7d4]
    /nix/var/nix/builds/nix-build-nodejs-22.19.0.drv-724781-518467776/build/node-v22.19.0/out/Debug/mksnapshot(v8::SnapshotCreator::SnapshotCreator(v8::Isolate*, v8::Isolate::CreateParams const&)-0x4556efc) [0x10a514dc]
    /nix/var/nix/builds/nix-build-nodejs-22.19.0.drv-724781-518467776/build/node-v22.19.0/out/Debug/mksnapshot(main-0x456a694) [0x10a3d33c]
    /nix/store/81qg5q1d71kz6vlk04i4miczwbjkj4x7-glibc-2.40-66/lib/libc.so.6(+0x2b2cc) [0x3fff8c2db2cc]
    /nix/store/81qg5q1d71kz6vlk04i4miczwbjkj4x7-glibc-2.40-66/lib/libc.so.6(__libc_start_main-0x22e0e0) [0x3fff8c2db528]
fish: Job 1, '/nix/var/nix/builds/nix-build-n…' terminated by signal SIGTRAP (Trace or breakpoint trap)
```
