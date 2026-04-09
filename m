From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Thu, 09 Apr 2026 03:12:09 +0000
Message-ID: <494583.c4211183613@nixpkgs.nixlore.dev>
In-Reply-To: <494583@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#issuecomment-4211183613
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finished testing on my test cluster, it seems to work fine (I use only CephFS).

## Downgrading doesn't work:

@benaryorg We should mention in the release notes that a downgrade is not possible:

Attempting to downgrading Ceph 20.2.1 OSDs back to Ceph 19.2.2 fails with this in the logs:
```
   -18> 2026-04-09T02:59:05.927+0000 7f53d6087040  1 bluefs add_block_device bdev 1 path /var/lib/ceph/osd/ceph-0/block.db size 5 GiB
   -17> 2026-04-09T02:59:05.928+0000 7f53d6087040  1 bdev(0x7f53d56cd180 /var/lib/ceph/osd/ceph-0/block) open path /var/lib/ceph/osd/ceph-0/block
   -16> 2026-04-09T02:59:05.928+0000 7f53d6087040  0 bdev(0x7f53d56cd180 /var/lib/ceph/osd/ceph-0/block) ioctl(F_SET_FILE_RW_HINT) on /var/lib/ceph/osd/ceph-0/block failed: (22) Invalid argument
   -15> 2026-04-09T02:59:05.928+0000 7f53d6087040  1 bdev(0x7f53d56cd180 /var/lib/ceph/osd/ceph-0/block) open size 107374182400 (0x1900000000, 100 GiB) block_size 4096 (4 KiB) non-rotational device, discard not supported
   -14> 2026-04-09T02:59:05.928+0000 7f53d6087040  1 bluefs add_block_device bdev 2 path /var/lib/ceph/osd/ceph-0/block size 100 GiB
   -13> 2026-04-09T02:59:05.928+0000 7f53d6087040  1  set rocksdb option writable_file_max_buffer_size = 0
   -12> 2026-04-09T02:59:05.928+0000 7f53d6087040  1  set rocksdb option max_bytes_for_level_base = 1073741824
   -11> 2026-04-09T02:59:05.929+0000 7f53d6087040  1  set rocksdb option level0_file_num_compaction_trigger = 8
   -10> 2026-04-09T02:59:05.929+0000 7f53d6087040  1  set rocksdb option max_background_jobs = 4
    -9> 2026-04-09T02:59:05.929+0000 7f53d6087040  1  set rocksdb option write_buffer_size = 16777216
    -8> 2026-04-09T02:59:05.929+0000 7f53d6087040  1  set rocksdb option compaction_style = kCompactionStyleLevel
    -7> 2026-04-09T02:59:05.929+0000 7f53d6087040  1  set rocksdb option compaction_readahead_size = 2MB
    -6> 2026-04-09T02:59:05.929+0000 7f53d6087040  1  set rocksdb option max_bytes_for_level_multiplier = 8
    -5> 2026-04-09T02:59:05.929+0000 7f53d6087040  1  set rocksdb option max_write_buffer_number = 64
    -4> 2026-04-09T02:59:05.929+0000 7f53d6087040  1  set rocksdb option max_total_wal_size = 1073741824
    -3> 2026-04-09T02:59:05.929+0000 7f53d6087040  1  set rocksdb option min_write_buffer_number_to_merge = 6
    -2> 2026-04-09T02:59:05.929+0000 7f53d6087040  1  set rocksdb option compression = kLZ4Compression
    -1> 2026-04-09T02:59:05.929+0000 7f53d6087040  1 bluefs mount
     0> 2026-04-09T02:59:05.935+0000 7f53d6087040 -1 *** Caught signal (Aborted) **
 in thread 7f53d6087040 thread_name:ceph-osd

 ceph version 19.2.2 (0eceb0defba60152a8182f7bd87d164b639885b8) squid (stable)
 1: /nix/store/zdpby3l6azi78sl83cpad2qjpfj25aqx-glibc-2.40-66/lib/libc.so.6(+0x414b0) [0x7f53d5a414b0]
 2: /nix/store/zdpby3l6azi78sl83cpad2qjpfj25aqx-glibc-2.40-66/lib/libc.so.6(+0x99d1c) [0x7f53d5a99d1c]
 3: gsignal()
 4: abort()
 5: /nix/store/bmi5znnqk4kg2grkrhk6py0irc8phf6l-gcc-14.2.1.20250322-lib/lib/libstdc++.so.6(+0xadc3d) [0x7f53d5eadc3d]
 6: /nix/store/bmi5znnqk4kg2grkrhk6py0irc8phf6l-gcc-14.2.1.20250322-lib/lib/libstdc++.so.6(+0xbf1ca) [0x7f53d5ebf1ca]
 7: (std::unexpected()+0) [0x7f53d5ead7e9]
 8: /nix/store/bmi5znnqk4kg2grkrhk6py0irc8phf6l-gcc-14.2.1.20250322-lib/lib/libstdc++.so.6(+0xbf447) [0x7f53d5ebf447]
 9: /nix/store/s951ggl7ld9jdvinqpn089i8j2s6580s-ceph-19.2.2/bin/ceph-osd(+0x49c39c) [0x5591d0fae39c]
 10: (BlueFS::_open_super()+0xcb) [0x5591d1801c9b]
 11: (BlueFS::mount()+0xc9) [0x5591d182d2d9]
 12: (BlueStore::_open_bluefs(bool, bool)+0x4dc) [0x5591d170521c]
 13: (BlueStore::_prepare_db_environment(bool, bool, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >*, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >*)+0x24f) [0x5591d1705dcf]
 14: (BlueStore::_open_db(bool, bool, bool)+0x2bb) [0x5591d17402fb]
 15: (BlueStore::_open_db_and_around(bool, bool)+0x3d9) [0x5591d17912e9]
 16: (BlueStore::_mount()+0x21b) [0x5591d1793fdb]
 17: (OSD::init()+0x501) [0x5591d11331c1]
 18: main()
 19: /nix/store/zdpby3l6azi78sl83cpad2qjpfj25aqx-glibc-2.40-66/lib/libc.so.6(+0x2a47e) [0x7f53d5a2a47e]
 20: __libc_start_main()
 21: _start()
 NOTE: a copy of the executable, or `objdump -rdS <executable>` is needed to interpret this.
```
Probably not possible, see https://github.com/ceph/ceph/pull/65971#pullrequestreview-4079469614

However, the above is not a good error message (or at least I couldn't find one).
