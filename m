From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stalwart_0_16: segfaults since last staging merge
Date: Fri, 24 Jul 2026 18:20:55 +0000
Message-ID: <545218.c5073100534@nixpkgs.nixlore.dev>
In-Reply-To: <545218@nixpkgs.nixlore.dev>
References: <545218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545218#issuecomment-5073100534
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did notice segfault if you try to re-run `stalwart` and the `path` was not cleaned:
```
[root@...:~/nixpkgs]# gdb --args result/bin/stalwart -c /root/config.json
...
Thread 473 "stalwart" received signal SIGSEGV, Segmentation fault.
[Switching to Thread 0x7fff1f1ff6c0 (LWP 16057)]
0x00007ffff68afead in malloc_usable_size ()
   from /nix/store/l8si8gnvvq93yzms1jsgh5aixyf9rl5x-glibc-2.42-67/lib/libc.so.6
(gdb) bt
#0  0x00007ffff68afead in malloc_usable_size ()
   from /nix/store/l8si8gnvvq93yzms1jsgh5aixyf9rl5x-glibc-2.42-67/lib/libc.so.6
#1  0x00007ffff754f690 in rocksdb::Block::ApproximateMemoryUsage() const ()
   from /nix/store/j04j0rxjmvli9cprwsr8m54gs5wdiy2z-rocksdb-10.10.1/lib/librocksdb.so.10
#2  0x00007ffff75b9d1e in std::enable_if<(rocksdb::Block_kData::kCacheEntryRole==((rocksdb::CacheEntryRole)13))||(true), rocksdb::Status>::type rocksdb::BlockBasedTable::PutDataBlockToCache<rocksdb::Block_kData>(rocksdb::Slice const&, rocksdb::FullTypedCacheInterface<rocksdb::Block_kData, rocksdb::BlockCreateContext, rocksdb::Block_kData::kCacheEntryRole, rocksdb::Cache*>, rocksdb::CachableEntry<rocksdb::Block_kData>*, rocksdb::BlockContents&&, rocksdb::BlockContents&&, rocksdb::CompressionType, rocksdb::UnownedPtr<rocksdb::Decompressor>, rocksdb::MemoryAllocator*, rocksdb::GetContext*) const ()
   from /nix/store/j04j0rxjmvli9cprwsr8m54gs5wdiy2z-rocksdb-10.10.1/lib/librocksdb.so.10
#3  0x00007ffff75bb64b in std::enable_if<(rocksdb::Block_kData::kCacheEntryRole==((rocksdb::CacheEntryRole)13))||(true), rocksdb::Status>::type rocksdb::BlockBasedTable::MaybeReadBlockAndLoadToCache<rocksdb::Block_kData>(rocksdb::FilePrefetchBuffer*, rocksdb::ReadOptions const&, rocksdb::BlockHandle const&, rocksdb::UnownedPtr<rocksdb::Decompressor>, bool, rocksdb::CachableEntry<rocksdb::Block_kData>*, rocksdb::GetContext*, rocksdb::BlockCacheLookupContext*, rocksdb::BlockContents*, bool, bool) const ()
   from /nix/store/j04j0rxjmvli9cprwsr8m54gs5wdiy2z-rocksdb-10.10.1/lib/librocksdb.so.10
#4  0x00007ffff75bbcf0 in std::enable_if<(rocksdb::Block_kData::kCacheEntryRole==((rocksdb::CacheEntryRole)13))||(true), rocksdb::Status>::type rocksdb::BlockBasedTable::RetrieveBlock<rocksdb::Block_kData>(rocksdb::FilePrefetchBuffer*, rocksdb::ReadOptions const&, rocksdb::BlockHandle const&, rocksdb::UnownedPtr<rocksdb::Decompressor>, rocksdb::CachableEntry<rocksdb::Block_kData>*, rocksdb::GetContext*, rocksdb::BlockCacheLookupContext*, bool, bool, bool, bool) const ()
   from /nix/store/j04j0rxjmvli9cprwsr8m54gs5wdiy2z-rocksdb-10.10.1/lib/librocksdb.so.10
#5  0x00007ffff758524c in rocksdb::DataBlockIter* rocksdb::BlockBasedTable::NewDataBlockIterator<rocksdb::DataBlockIter>(rocksdb::ReadOptions const&, rocksdb::BlockHandle const&, rocksdb::DataBlockIter*, rocksdb::BlockType, rocksdb::GetContext*, rocksdb::BlockCacheLookupContext*, rocksdb::FilePrefetchBuffer*, bool, bool, rocksdb::Status&, bool) const [clone .isra.0] ()
   from /nix/store/j04j0rxjmvli9cprwsr8m54gs5wdiy2z-rocksdb-10.10.1/lib/librocksdb.so.10
#6  0x00007ffff758608a in rocksdb::BlockBasedTableIterator::InitDataBlock() ()
   from /nix/store/j04j0rxjmvli9cprwsr8m54gs5wdiy2z-rocksdb-10.10.1/lib/librocksdb.so.10
#7  0x00007ffff758985b in rocksdb::BlockBasedTableIterator::SeekImpl(rocksdb::Slice const*, bool) ()
   from /nix/store/j04j0rxjmvli9cprwsr8m54gs5wdiy2z-rocksdb-10.10.1/lib/librocksdb.so.10
#8  0x00007ffff7635143 in rocksdb::MergingIterator::SeekImpl(rocksdb::Slice const&, unsigned long, bool) ()
   from /nix/store/j04j0rxjmvli9cprwsr8m54gs5wdiy2z-rocksdb-10.10.1/lib/librocksdb.so.10
#9  0x00007ffff763ca7f in rocksdb::MergingIterator::Seek(rocksdb::Slice const&) ()
   from /nix/store/j04j0rxjmvli9cprwsr8m54gs5wdiy2z-rocksdb-10.10.1/lib/librocksdb.so.10
#10 0x00007ffff72899f3 in rocksdb::DBIter::Seek(rocksdb::Slice const&) ()
   from /nix/store/j04j0rxjmvli9cprwsr8m54gs5wdiy2z-rocksdb-10.10.1/lib/librocksdb.so.10
#11 0x00007ffff70bfd8c in rocksdb_iter_seek ()
   from /nix/store/j04j0rxjmvli9cprwsr8m54gs5wdiy2z-rocksdb-10.10.1/lib/librocksdb.so.10
#12 0x0000555558f10298 in <rocksdb::db::DBCommon<rocksdb::db::MultiThreaded, rocksdb::transactions::optimistic_transaction_db::OptimisticTransactionDBInner>>::iterator_cf::<alloc::sync::Arc<rocksdb::column_family::BoundColumnFamily>> ()
#13 0x0000555556ba713f in <rayon_core::job::HeapJob<<rayon_core::scope::Scope>::spawn<<store::backend::rocksdb::RocksDbStore>::spawn_worker<<store::backend::rocksdb::RocksDbStore>::iterate<store::ValueKey<store::write::ValueClass>, <store::RegistryStore>::from_inner::{closure#0}::{closure#1}>::{closure#0}::{closure#0}, ()>::{closure#0}::{closure#0}::{closure#0}>::{closure#0}> as rayon_core::job::Job>::execute ()
#14 0x000055555584cc88 in <rayon_core::registry::WorkerThread>::wait_until_cold ()
#15 0x0000555555f6dfc2 in rayon_core::scope::scope::<<store::backend::rocksdb::RocksDbStore>::spawn_worker<<store::backend::rocksdb::RocksDbStore>::iterate<store::ValueKey<store::write::ValueClass>, <store::RegistryStore>::from_inner::{closure#0}::{closure#1}>::{closure#0}::{closure#0}, ()>::{closure#0}::{closure#0}, ()>::{closure#0}
    ()
#16 0x0000555556a9846e in <rayon_core::job::StackJob<rayon_core::latch::LatchRef<rayon_core::latch::LockLatch>, <rayon_core::registry::Registry>::in_worker_cold<<rayon_core::thread_pool::ThreadPool>::install<<rayon_core::thread_pool::ThreadPool>::scope<<store::backend::rocksdb::RocksDbStore>::spawn_worker<<store::backend::rocksdb::RocksDbStore>::iterate<store::ValueKey<store::write::ValueClass>, <store::RegistryStore>::from_inner::{closure#0}::{closure#1}>::{closure#0}::{closure#0}, ()>::{closure#0}::{closure#0}, ()>::{closure#0}, ()>::{closure#0}, ()>::{closure#0}::{closure#0}, ()> as rayon_core::job::Job>::execute ()
#17 0x000055555584d168 in <rayon_core::registry::WorkerThread>::wait_until_cold ()
#18 0x00005555578b3172 in std::sys::backtrace::__rust_begin_short_backtrace::<<rayon_core::registry::DefaultSpawn as rayon_core::registry::ThreadSpawn>::spawn::{closure#0}, ()> ()
--Type <RET> for more, q to quit, c to continue without paging--c
#19 0x00005555578b6f3e in <std::thread::lifecycle::spawn_unchecked<<rayon_core::registry::DefaultSpawn as rayon_core::registry::ThreadSpawn>::spawn::{closure#0}, ()>::{closure#1} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0} ()
#20 0x0000555559225676 in <std::sys::thread::unix::Thread>::new::thread_start ()
#21 0x00007ffff689ce53 in start_thread ()
   from /nix/store/l8si8gnvvq93yzms1jsgh5aixyf9rl5x-glibc-2.42-67/lib/libc.so.6
#22 0x00007ffff692407c in __clone3 ()
   from /nix/store/l8si8gnvvq93yzms1jsgh5aixyf9rl5x-glibc-2.42-67/lib/libc.so.6
(gdb) bt
#0  0x00007ffff68afead in malloc_usable_size ()
   from /nix/store/l8si8gnvvq93yzms1jsgh5aixyf9rl5x-glibc-2.42-67/lib/libc.so.6
#1  0x00007ffff754f690 in rocksdb::Block::ApproximateMemoryUsage() const ()
   from /nix/store/j04j0rxjmvli9cprwsr8m54gs5wdiy2z-rocksdb-10.10.1/lib/librocksdb.so.10
#2  0x00007ffff75b9d1e in std::enable_if<(rocksdb::Block_kData::kCacheEntryRole==((rocksdb::CacheEntryRole)13))||(true), rocksdb::Status>::type rocksdb::BlockBasedTable::PutDataBlockToCache<rocksdb::Block_kData>(rocksdb::Slice const&, rocksdb::FullTypedCacheInterface<rocksdb::Block_kData, rocksdb::BlockCreateContext, rocksdb::Block_kData::kCacheEntryRole, rocksdb::Cache*>, rocksdb::CachableEntry<rocksdb::Block_kData>*, rocksdb::BlockContents&&, rocksdb::BlockContents&&, rocksdb::CompressionType, rocksdb::UnownedPtr<rocksdb::Decompressor>, rocksdb::MemoryAllocator*, rocksdb::GetContext*) const ()
   from /nix/store/j04j0rxjmvli9cprwsr8m54gs5wdiy2z-rocksdb-10.10.1/lib/librocksdb.so.10
#3  0x00007ffff75bb64b in std::enable_if<(rocksdb::Block_kData::kCacheEntryRole==((rocksdb::CacheEntryRole)13))||(true), rocksdb::Status>::type rocksdb::BlockBasedTable::MaybeReadBlockAndLoadToCache<rocksdb::Block_kData>(rocksdb::FilePrefetchBuffer*, rocksdb::ReadOptions const&, rocksdb::BlockHandle const&, rocksdb::UnownedPtr<rocksdb::Decompressor>, bool, rocksdb::CachableEntry<rocksdb::Block_kData>*, rocksdb::GetContext*, rocksdb::BlockCacheLookupContext*, rocksdb::BlockContents*, bool, bool) const ()
   from /nix/store/j04j0rxjmvli9cprwsr8m54gs5wdiy2z-rocksdb-10.10.1/lib/librocksdb.so.10
#4  0x00007ffff75bbcf0 in std::enable_if<(rocksdb::Block_kData::kCacheEntryRole==((rocksdb::CacheEntryRole)13))||(true), rocksdb::Status>::type rocksdb::BlockBasedTable::RetrieveBlock<rocksdb::Block_kData>(rocksdb::FilePrefetchBuffer*, rocksdb::ReadOptions const&, rocksdb::BlockHandle const&, rocksdb::UnownedPtr<rocksdb::Decompressor>, rocksdb::CachableEntry<rocksdb::Block_kData>*, rocksdb::GetContext*, rocksdb::BlockCacheLookupContext*, bool, bool, bool, bool) const ()
   from /nix/store/j04j0rxjmvli9cprwsr8m54gs5wdiy2z-rocksdb-10.10.1/lib/librocksdb.so.10
#5  0x00007ffff758524c in rocksdb::DataBlockIter* rocksdb::BlockBasedTable::NewDataBlockIterator<rocksdb::DataBlockIter>(rocksdb::ReadOptions const&, rocksdb::BlockHandle const&, rocksdb::DataBlockIter*, rocksdb::BlockType, rocksdb::GetContext*, rocksdb::BlockCacheLookupContext*, rocksdb::FilePrefetchBuffer*, bool, bool, rocksdb::Status&, bool) const [clone .isra.0] ()
   from /nix/store/j04j0rxjmvli9cprwsr8m54gs5wdiy2z-rocksdb-10.10.1/lib/librocksdb.so.10
#6  0x00007ffff758608a in rocksdb::BlockBasedTableIterator::InitDataBlock() ()
   from /nix/store/j04j0rxjmvli9cprwsr8m54gs5wdiy2z-rocksdb-10.10.1/lib/librocksdb.so.10
#7  0x00007ffff758985b in rocksdb::BlockBasedTableIterator::SeekImpl(rocksdb::Slice const*, bool) ()
   from /nix/store/j04j0rxjmvli9cprwsr8m54gs5wdiy2z-rocksdb-10.10.1/lib/librocksdb.so.10
#8  0x00007ffff7635143 in rocksdb::MergingIterator::SeekImpl(rocksdb::Slice const&, unsigned long, bool) ()
   from /nix/store/j04j0rxjmvli9cprwsr8m54gs5wdiy2z-rocksdb-10.10.1/lib/librocksdb.so.10
#9  0x00007ffff763ca7f in rocksdb::MergingIterator::Seek(rocksdb::Slice const&) ()
   from /nix/store/j04j0rxjmvli9cprwsr8m54gs5wdiy2z-rocksdb-10.10.1/lib/librocksdb.so.10
#10 0x00007ffff72899f3 in rocksdb::DBIter::Seek(rocksdb::Slice const&) ()
   from /nix/store/j04j0rxjmvli9cprwsr8m54gs5wdiy2z-rocksdb-10.10.1/lib/librocksdb.so.10
#11 0x00007ffff70bfd8c in rocksdb_iter_seek ()
   from /nix/store/j04j0rxjmvli9cprwsr8m54gs5wdiy2z-rocksdb-10.10.1/lib/librocksdb.so.10
#12 0x0000555558f10298 in <rocksdb::db::DBCommon<rocksdb::db::MultiThreaded, rocksdb::transactions::optimistic_transaction_db::OptimisticTransactionDBInner>>::iterator_cf::<alloc::sync::Arc<rocksdb::column_family::BoundColumnFamily>> ()
#13 0x0000555556ba713f in <rayon_core::job::HeapJob<<rayon_core::scope::Scope>::spawn<<store::backend::rocksdb::RocksDbStore>::spawn_worker<<store::backend::rocksdb::RocksDbStore>::iterate<store::ValueKey<store::write::ValueClass>, <store::RegistryStore>::from_inner::{closure#0}::{closure#1}>::{closure#0}::{closure#0}, ()>::{closure#0}::{closure#0}::{closure#0}>::{closure#0}> as rayon_core::job::Job>::execute ()
#14 0x000055555584cc88 in <rayon_core::registry::WorkerThread>::wait_until_cold ()
#15 0x0000555555f6dfc2 in rayon_core::scope::scope::<<store::backend::rocksdb::RocksDbStore>::spawn_worker<<store::backend::rocksdb::RocksDbStore>::iterate<store::ValueKey<store::write::ValueClass>, <store::RegistryStore>::from_inner::{closure#0}::{closure#1}>::{closure#0}::{closure#0}, ()>::{closure#0}::{closure#0}, ()>::{closure#0}
    ()
#16 0x0000555556a9846e in <rayon_core::job::StackJob<rayon_core::latch::LatchRef<rayon_core::latch::LockLatch>, <rayon_core::registry::Registry>::in_worker_cold<<rayon_core::thread_pool::ThreadPool>::install<<rayon_core::thread_pool::ThreadPool>::scope<<store::backend::rocksdb::RocksDbStore>::spawn_worker<<store::backend::rocksdb::RocksDbStore>::iterate<store::ValueKey<store::write::ValueClass>, <store::RegistryStore>::from_inner::{closure#0}::{closure#1}>::{closure#0}::{closure#0}, ()>::{closure#0}::{closure#0}, ()>::{closure#0}, ()>::{closure#0}, ()>::{closure#0}::{closure#0}, ()> as rayon_core::job::Job>::execute ()
#17 0x000055555584d168 in <rayon_core::registry::WorkerThread>::wait_until_cold ()
#18 0x00005555578b3172 in std::sys::backtrace::__rust_begin_short_backtrace::<<rayon_core::registry::DefaultSpawn as rayon_core::registry::ThreadSpawn>::spawn::{closure#0}, ()> ()
--Type <RET> for more, q to quit, c to continue without paging--
#19 0x00005555578b6f3e in <std::thread::lifecycle::spawn_unchecked<<rayon_core::registry::DefaultSpawn as rayon_core::registry::ThreadSpawn>::spawn::{closure#0}, ()>::{closure#1} as core::ops::function::FnOnce<()>>::call_once::{shim:vtable#0} ()
#20 0x0000555559225676 in <std::sys::thread::unix::Thread>::new::thread_start ()
#21 0x00007ffff689ce53 in start_thread ()
   from /nix/store/l8si8gnvvq93yzms1jsgh5aixyf9rl5x-glibc-2.42-67/lib/libc.so.6
#22 0x00007ffff692407c in __clone3 ()
   from /nix/store/l8si8gnvvq93yzms1jsgh5aixyf9rl5x-glibc-2.42-67/lib/libc.so.6
```
But does not appear to be same issue you experienced
