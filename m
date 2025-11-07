From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs on/for ppc64
Date: Fri, 07 Nov 2025 18:30:37 +0000
Message-ID: <458983.c3504147552@nixpkgs.nixlore.dev>
In-Reply-To: <458983@nixpkgs.nixlore.dev>
References: <458983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458983#issuecomment-3504147552
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Starting program: /nix/var/nix/builds/nix-build-nodejs-22.19.0.drv-742920-1710446377/build/node-v22.19.0/out/Release/mksnapshot --turbo_instruction_scheduling --stress-turbo-late-spilling --target_os=linux --target_arch=ppc64 --startup_src /dev/shm/snapshot.cc --embedded_variant Default --embedded_src /dev/shm/embedded.S --no-native-code-counters
warning: File "/nix/store/cig7c4r4rlazy95bdap50c01s92ky8ix-gcc-14.3.0-lib/lib/libstdc++.so.6.0.33-gdb.py" auto-loading has been declined by your `auto-load safe-path' set to "$debugdir:$datadir/auto-load".
To enable execution of this file add
        add-auto-load-safe-path /nix/store/cig7c4r4rlazy95bdap50c01s92ky8ix-gcc-14.3.0-lib/lib/libstdc++.so.6.0.33-gdb.py
line to your configuration file "/home/puna/.config/gdb/gdbinit".
To completely disable this security protection add
        set auto-load safe-path /
line to your configuration file "/home/puna/.config/gdb/gdbinit".
For more information about this security protection see the
"Auto-loading safe path" section in the GDB manual.  E.g., run from the shell:
        info "(gdb)Auto-loading safe path"
warning: File "/nix/store/81qg5q1d71kz6vlk04i4miczwbjkj4x7-glibc-2.40-66/lib/libthread_db.so.1" auto-loading has been declined by your `auto-load safe-path' set to "$debugdir:$datadir/auto-load".
warning: Unable to find libthread_db matching inferior's thread library, thread debugging will not be available.
[New LWP 749776]

Thread 1 "mksnapshot" received signal SIGSEGV, Segmentation fault.
0x00000000135c9048 in void heap::base::Stack::SetMarkerAndCallbackImpl<v8::internal::Heap::CollectGarbage(v8::internal::AllocationSpace, v8::internal::GarbageCollectionReason, v8::GCCallbackFlags)::{lambda()#2}>(heap::base::Stack*, void*, void const*) ()
(gdb) bt
#0  0x00000000135c9048 in void heap::base::Stack::SetMarkerAndCallbackImpl<v8::internal::Heap::CollectGarbage(v8::internal::AllocationSpace, v8::internal::GarbageCollectionReason, v8::GCCallbackFlags)::{lambda()#2}>(heap::base::Stack*, void*, void const*) ()
#1  0x0000000011309cb8 in PushAllRegistersAndIterateStack ()
#2  0x0000000011309b08 in heap::base::Stack::TrampolineCallbackHelper (this=0x13841260, argument=argument@entry=0x3ffffffe35b8, callback=0x3ffffffe33b0, 
    callback@entry=@0x135c9048: 0x10bff794 <heap::base::Stack::SetMarkerAndCallbackImpl<v8::internal::Heap::CollectGarbage(v8::internal::AllocationSpace, v8::internal::GarbageCollectionReason, v8::GCCallbackFlags)::<lambda()> >(heap::base::Stack *, void *, const void *)>)
    at ../../deps/v8/src/heap/base/stack.cc:232
#3  0x0000000010bfd458 in heap::base::Stack::SetMarkerIfNeededAndCallback<v8::internal::Heap::CollectGarbage(v8::internal::AllocationSpace, v8::internal::GarbageCollectionReason, v8::GCCallbackFlags)::<lambda()> > (this=<optimized out>, callback=...)
    at ../../deps/v8/src/heap/base/stack.h:69
#4  v8::internal::Heap::CollectGarbage (this=this@entry=0x3ffff3bdde90, space=space@entry=v8::internal::OLD_SPACE, gc_reason=gc_reason@entry=v8::internal::GarbageCollectionReason::kSnapshotCreator, gc_callback_flags=gc_callback_flags@entry=v8::kNoGCCallbackFlags)
    at ../../deps/v8/src/heap/heap.cc:1845
#5  0x0000000010bfe66c in v8::internal::Heap::CollectAllAvailableGarbage (this=0x3ffff3bdde90, gc_reason=gc_reason@entry=v8::internal::GarbageCollectionReason::kSnapshotCreator) at ../../deps/v8/src/heap/heap.cc:1623
#6  0x00000000110b6718 in v8::internal::SnapshotCreatorImpl::CreateBlob (this=this@entry=0x1380ffe0, function_code_handling=function_code_handling@entry=v8::SnapshotCreator::FunctionCodeHandling::kClear, serializer_flags=serializer_flags@entry=...)
    at ../../deps/v8/src/snapshot/snapshot.cc:1087
#7  0x00000000110b71ac in v8::internal::CreateSnapshotDataBlobInternal (function_code_handling=function_code_handling@entry=v8::SnapshotCreator::FunctionCodeHandling::kClear, embedded_source=embedded_source@entry=0x0, snapshot_creator=..., 
    serializer_flags=serializer_flags@entry=...) at ../../deps/v8/src/snapshot/snapshot.cc:801
#8  0x0000000010a3c030 in (anonymous namespace)::CreateSnapshotDataBlob (snapshot_creator=..., embedded_source=0x0) at ../../deps/v8/src/snapshot/mksnapshot.cc:162
#9  main (argc=<optimized out>, argv=<optimized out>) at ../../deps/v8/src/snapshot/mksnapshot.cc:295
```
