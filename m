From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stalwart_0_16: segfaults since last staging merge
Date: Fri, 24 Jul 2026 12:14:37 +0000
Message-ID: <545218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545218
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

stalwart 0.16 segfaults when starting and RocksDB store is used.

### Steps to reproduce

`stalwart --config config.json`

There is no official module, but even if you launch it directly in the terminal this issue should be observable.
It doesn't segfault if you just do `stalwart --version`, need to actually make it so it tries to loads rocksdb store.

### Expected behaviour

worked before

### Screenshots

_No response_

### Relevant log output
```console
Thread 6 "rocksdb:low" received signal SIGSEGV, Segmentation fault.
[Switching to Thread 0x7fffdd2686c0 (LWP 2595)]
0x00007ffff68afead in malloc_usable_size () from /nix/store/l8si8gnvvq93yzms1jsgh5aixyf9rl5x-glibc-2.42-67/lib/libc.so.6
(gdb) bt
#0  0x00007ffff68afead in malloc_usable_size ()
   from /nix/store/l8si8gnvvq93yzms1jsgh5aixyf9rl5x-glibc-2.42-67/lib/libc.so.6
#1  0x00007ffff754f690 in rocksdb::Block::ApproximateMemoryUsage() const ()
   from /nix/store/j04j0rxjmvli9cprwsr8m54gs5wdiy2z-rocksdb-10.10.1/lib/librocksdb.so.10
#2  0x00007ffff7585765 in rocksdb::DataBlockIter* rocksdb::BlockBasedTable::NewDataBlockIterator<rocksdb::DataBlockIter>(rocksdb::ReadOptions const&, rocksdb::BlockHandle const&, rocksdb::DataBlockIter*, rocksdb::BlockType, rocksdb::GetContext*, rocksdb::BlockCacheLookupContext*, rocksdb::FilePrefetchBuffer*, bool, bool, rocksdb::Status&, bool) const [clone .isra.0] ()
   from /nix/store/j04j0rxjmvli9cprwsr8m54gs5wdiy2z-rocksdb-10.10.1/lib/librocksdb.so.10
#3  0x00007ffff758608a in rocksdb::BlockBasedTableIterator::InitDataBlock() ()
   from /nix/store/j04j0rxjmvli9cprwsr8m54gs5wdiy2z-rocksdb-10.10.1/lib/librocksdb.so.10
#4  0x00007ffff758985b in rocksdb::BlockBasedTableIterator::SeekImpl(rocksdb::Slice const*, bool) ()
   from /nix/store/j04j0rxjmvli9cprwsr8m54gs5wdiy2z-rocksdb-10.10.1/lib/librocksdb.so.10
#5  0x00007ffff763fe49 in rocksdb::CompactionMergingIterator::SeekToFirst() ()
   from /nix/store/j04j0rxjmvli9cprwsr8m54gs5wdiy2z-rocksdb-10.10.1/lib/librocksdb.so.10
#6  0x00007ffff7134d86 in rocksdb::CompactionJob::ProcessKeyValueCompaction(rocksdb::SubcompactionState*) () from /nix/store/j04j0rxjmvli9cprwsr8m54gs5wdiy2z-rocksdb-10.10.1/lib/librocksdb.so.10
#7  0x00007ffff71350e8 in rocksdb::CompactionJob::RunSubcompactions() ()
   from /nix/store/j04j0rxjmvli9cprwsr8m54gs5wdiy2z-rocksdb-10.10.1/lib/librocksdb.so.10
#8  0x00007ffff7135ec9 in rocksdb::CompactionJob::Run() ()
   from /nix/store/j04j0rxjmvli9cprwsr8m54gs5wdiy2z-rocksdb-10.10.1/lib/librocksdb.so.10
#9  0x00007ffff721f8f7 in rocksdb::DBImpl::BackgroundCompaction(bool*, rocksdb::JobContext*, rocksdb::LogBuffer*, rocksdb::DBImpl::PrepickedCompaction*, rocksdb::Env::Priority) ()
   from /nix/store/j04j0rxjmvli9cprwsr8m54gs5wdiy2z-rocksdb-10.10.1/lib/librocksdb.so.10
#10 0x00007ffff7222a6e in rocksdb::DBImpl::BackgroundCallCompaction(rocksdb::DBImpl::PrepickedCompaction*, rocksdb::Env::Priority) ()
   from /nix/store/j04j0rxjmvli9cprwsr8m54gs5wdiy2z-rocksdb-10.10.1/lib/librocksdb.so.10
#11 0x00007ffff72235d8 in rocksdb::DBImpl::BGWorkCompaction(void*) ()
   from /nix/store/j04j0rxjmvli9cprwsr8m54gs5wdiy2z-rocksdb-10.10.1/lib/librocksdb.so.10
#12 0x00007ffff776b851 in rocksdb::ThreadPoolImpl::Impl::BGThread(unsigned long) ()
   from /nix/store/j04j0rxjmvli9cprwsr8m54gs5wdiy2z-rocksdb-10.10.1/lib/librocksdb.so.10
#13 0x00007ffff776ba13 in rocksdb::ThreadPoolImpl::Impl::BGThreadWrapper(void*) ()
   from /nix/store/j04j0rxjmvli9cprwsr8m54gs5wdiy2z-rocksdb-10.10.1/lib/librocksdb.so.10
#14 0x00007ffff64f2ea4 in execute_native_thread_routine ()
   from /nix/store/0iv8glcslgfcgn371lbjr5jjw5a6cqir-gcc-15.3.0-lib/lib/libstdc++.so.6
#15 0x00007ffff689ce53 in start_thread ()
   from /nix/store/l8si8gnvvq93yzms1jsgh5aixyf9rl5x-glibc-2.42-67/lib/libc.so.6
#16 0x00007ffff692407c in __clone3 ()
   from /nix/store/l8si8gnvvq93yzms1jsgh5aixyf9rl5x-glibc-2.42-67/lib/libc.so.6
```
### Additional context

It seems very similar to the previous similar bug https://github.com/NixOS/nixpkgs/issues/411146

Also what is interesting is when I try to launch it using an ld preloaded jemalloc, I get this log:
```
! LD_PRELOAD=$PWD/result/lib/libjemalloc.so /nix/store/k7pnl5dql1baxrlxpcw7gynykakdn6rw-stalwart-0.16.14/bin/stalwart --config /etc/stalwart/config.json 
/nix/store/k7pnl5dql1baxrlxpcw7gynykakdn6rw-stalwart-0.16.14/bin/stalwart: symbol lookup error: /nix/store/k7pnl5dql1baxrlxpcw7gynykakdn6rw-stalwart-0.16.14/bin/stalwart: undefined symbol: _rjem_realloc
```
Not sure if related.

It does launch with ld preloaded mimalloc though. So for anyone who stumbles upon this, it is a solution.
`environment.memoryAllocator.provider = "mimalloc";`

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.39, NixOS, 26.11 (Zokor), 26.11.20260724.10061cf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.1`
 - nixpkgs: `/nix/store/779jsai41az27m5gl1d5dws21iv5vnzq-source`

### Notify maintainers

@happysalada @onny @oddlama @Pandapip1 @norpol @debtquity

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/545218
