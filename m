From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.05] nodejs_24: 24.18.1 -> 24.19.0
Date: Tue, 25 Aug 2026 19:50:07 +0000
Message-ID: <548839.c5415871323@nixpkgs.nixlore.dev>
In-Reply-To: <548839@nixpkgs.nixlore.dev>
References: <548839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548839#issuecomment-5415871323
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update likely broke Draupnir. Rolled back to 24.18.1 and it is fine, 24.19.1 dumps core:
```gdb
#0  0x00007bb73decedcc in __pthread_kill_implementation () from /nix/store/m07h00fl6538s4gavrp66a20ka4hg7fy-glibc-2.42-67/lib/libc.so.6
No symbol table info available.
#1  0x00007bb73de7165e in raise () from /nix/store/m07h00fl6538s4gavrp66a20ka4hg7fy-glibc-2.42-67/lib/libc.so.6
No symbol table info available.
#2  0x00007bb73de58350 in abort () from /nix/store/m07h00fl6538s4gavrp66a20ka4hg7fy-glibc-2.42-67/lib/libc.so.6
No symbol table info available.
#3  0x00005c2c01175c88 in node::Assert(node::AssertionInfo const&) ()
No symbol table info available.
#4  0x00005c2c0104a3dd in node::RemoveEnvironmentCleanupHook(v8::Isolate*, void (*)(void*), void*) ()
No symbol table info available.
#5  0x00007bb6e036303a in Statement::~Statement() () from /nix/store/m64gxav4q1hf20fm1wk0x2l2n7qc81jq-draupnir-3.1.0/lib/node_modules/draupnir/node_modules/better-sqlite3/build/Release/better_sqlite3.node
No symbol table info available.
#6  0x00007bb6e0363211 in Statement::~Statement() () from /nix/store/m64gxav4q1hf20fm1wk0x2l2n7qc81jq-draupnir-3.1.0/lib/node_modules/draupnir/node_modules/better-sqlite3/build/Release/better_sqlite3.node
No symbol table info available.
#7  0x00005c2c01717373 in v8::internal::GlobalHandles::InvokeFirstPassWeakCallbacks() ()
No symbol table info available.
#8  0x00005c2c017dab44 in v8::internal::Heap::PerformGarbageCollection(v8::internal::GarbageCollector, v8::internal::GarbageCollectionReason, char const*) ()
No symbol table info available.
#9  0x00005c2c017dbd91 in v8::internal::Heap::CollectGarbage(v8::internal::AllocationSpace, v8::internal::GarbageCollectionReason, v8::GCCallbackFlags)::{lambda()#2}::operator()() const ()
No symbol table info available.
#10 0x00005c2c017e0170 in void heap::base::Stack::SetMarkerAndCallbackImpl<v8::internal::Heap::CollectGarbage(v8::internal::AllocationSpace, v8::internal::GarbageCollectionReason, v8::GCCallbackFlags)::{lambda()#2}>(heap::base::Stack*, void*, void const*) ()
No symbol table info available.
#11 0x00005c2c023f0433 in PushAllRegistersAndIterateStack ()
No symbol table info available.
#12 0x00005c2c017dc82f in v8::internal::Heap::CollectGarbage(v8::internal::AllocationSpace, v8::internal::GarbageCollectionReason, v8::GCCallbackFlags) ()
No symbol table info available.
#13 0x00005c2c017a9a1b in v8::internal::HeapAllocator::AllocateRawWithRetryOrFailSlowPath(int, v8::internal::AllocationType, v8::internal::AllocationOrigin, v8::internal::AllocationAlignment) ()
No symbol table info available.
#14 0x00005c2c0177b3ea in v8::internal::Factory::NewFillerObject(int, v8::internal::AllocationAlignment, v8::internal::AllocationType, v8::internal::AllocationOrigin) ()
No symbol table info available.
#15 0x00005c2c01d2717f in v8::internal::Runtime_AllocateInYoungGeneration(int, unsigned long*, v8::internal::Isolate*) ()
--Type <RET> for more, q to quit, c to continue without paging-- 
No symbol table info available.
#16 0x00007bb71be769b6 in ?? ()
No symbol table info available.
#17 0x000001086ee968c1 in ?? ()
No symbol table info available.
#18 0x00007ffdc2a678c0 in ?? ()
No symbol table info available.
#19 0x0000000000000006 in ?? ()
No symbol table info available.
#20 0x00007ffdc2a67988 in ?? ()
No symbol table info available.
#21 0x00007bb6fc1d0f71 in ?? ()
No symbol table info available.
#22 0x0000000000000000 in ?? ()
```
