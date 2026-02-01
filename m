From: "lisanna-dettwyler" <lisanna-dettwyler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS crashed when going to sleep
Date: Sun, 01 Feb 2026 20:23:55 +0000
Message-ID: <468957.c3831923222@nixpkgs.nixlore.dev>
In-Reply-To: <468957@nixpkgs.nixlore.dev>
References: <468957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468957#issuecomment-3831923222
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In your logs I noticed huge memory consumption by the kernel.
```
déc. 08 12:07:18 bestosprec kernel: Memory allocations:
déc. 08 12:07:18 bestosprec kernel:     12.4 GiB   655535 mm/slub.c:2463 func:alloc_slab_page
déc. 08 12:07:18 bestosprec kernel:     6.84 GiB  7860490 /build/source/module/os/linux/spl/spl-kmem-cache.c:1224 [spl] func:spl_kmem_cache_alloc
déc. 08 12:07:18 bestosprec kernel:     5.75 GiB   376848 /build/source/module/os/linux/zfs/abd_os.c:298 [zfs] func:abd_alloc_chunks
déc. 08 12:07:18 bestosprec kernel:     5.42 GiB  1420491 mm/memory.c:1063 func:folio_prealloc
déc. 08 12:07:18 bestosprec kernel:     2.16 GiB  1868206 /build/source/module/os/linux/spl/spl-kmem.c:185 [spl] func:spl_kvmalloc
déc. 08 12:07:18 bestosprec kernel:     1.91 GiB   501966 mm/swap_state.c:477 func:__read_swap_cache_async
déc. 08 12:07:18 bestosprec kernel:     1.75 GiB        0 mm/compaction.c:1881 func:compaction_alloc
déc. 08 12:07:18 bestosprec kernel:     1.49 GiB   379572 mm/shmem.c:1773 func:shmem_alloc_folio
déc. 08 12:07:18 bestosprec kernel:      729 MiB   186915 /build/source/module/os/linux/spl/spl-kmem-cache.c:147 [spl] func:kv_alloc
déc. 08 12:07:18 bestosprec kernel:      685 MiB   175472 mm/filemap.c:1953 func:__filemap_get_folio
```
I've recently run into an issue where I ran NixOS (from nixpkgs `b3e63c463300afff27cf4a1c6c81d4a6d41eb9b3`) in a VM and the kernel consumed all available memory causing a crash. `folio_prealloc` in both of our cases is consuming a lot of memory.
```
submit # [ 1843.917346] gdb invoked oom-killer: gfp_mask=0x140cca(GFP_HIGHUSER_MOVABLE|__GFP_COMP), order=0, oom_score_adj=0
submit # [ 1843.918327] CPU: 0 UID: 0 PID: 1126 Comm: gdb Not tainted 6.12.63 #1-NixOS
submit # [ 1843.918330] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS rel-1.17.0-0-gb52ca86e094d-prebuilt.qemu.org 04/01/2014
submit # [ 1843.918331] Call Trace:
submit # [ 1843.918332]  <TASK>
submit # [ 1843.918333]  dump_stack_lvl+0x5d/0x80
submit # [ 1843.918337]  dump_header+0x43/0x1aa
submit # [ 1843.918339]  out_of_memory.cold+0x35/0x78
submit # [ 1843.918341]  __alloc_pages_noprof+0xc53/0x1170
submit # [ 1843.918345]  alloc_pages_mpol_noprof+0xd7/0x1c0
submit # [ 1843.918347]  folio_alloc_noprof+0x5b/0xa0
submit # [ 1843.918348]  __filemap_get_folio+0x1e2/0x340
submit # [ 1843.918349]  filemap_fault+0x1fb/0xd60
submit # [ 1843.918351]  __do_fault+0x30/0x170
submit # [ 1843.918352]  do_fault+0x375/0x540
submit # [ 1843.918353]  __handle_mm_fault+0x7ba/0xfb0
submit # [ 1843.918354]  handle_mm_fault+0xe2/0x2c0
submit # [ 1843.918356]  do_user_addr_fault+0x217/0x630
submit # [ 1843.918357]  exc_page_fault+0x71/0x150
submit # [ 1843.918358]  asm_exc_page_fault+0x26/0x30
submit # [ 1843.918359] RIP: 0033:0x562e26e2b730
submit # [ 1843.918371] Code: Unable to access opcode bytes at 0x562e26e2b706.
submit # [ 1843.918372] RSP: 002b:00007ffdc6a97400 EFLAGS: 00010246
submit # [ 1843.918373] RAX: 0000562eb4393720 RBX: 0000000000000fe0 RCX: 0000000000000000
submit # [ 1843.918374] RDX: 0000000000000000 RSI: 0000000000000000 RDI: 0000000000000000
submit # [ 1843.918374] RBP: 00007ffdc6a97410 R08: 0000000000000000 R09: 0000000000000000
submit # [ 1843.918374] R10: 0000000000000000 R11: 0000000000000000 R12: 0000000000000000
submit # [ 1843.918374] R13: 0000000000000fe0 R14: 0000562eb4392730 R15: 0000000000000001
submit # [ 1843.918375]  </TASK>
submit # [ 1843.918375] Mem-Info:
submit # [ 1843.932114] active_anon:557850 inactive_anon:400806 isolated_anon:0
submit # [ 1843.932114]  active_file:25 inactive_file:66 isolated_file:0
submit # [ 1843.932114]  unevictable:0 dirty:0 writeback:0
submit # [ 1843.932114]  slab_reclaimable:2015 slab_unreclaimable:7375
submit # [ 1843.932114]  mapped:16 shmem:1036 pagetables:2612
submit # [ 1843.932114]  sec_pagetables:0 bounce:0
submit # [ 1843.932114]  kernel_misc_reclaimable:0
submit # [ 1843.932114]  free:21357 free_pcp:189 free_cma:0
submit # [ 1843.935705] Node 0 active_anon:2231400kB inactive_anon:1603224kB active_file:100kB inactive_file:264kB unevictable:0kB isolated(anon):0kB isolated(file):0kB mapped:64kB dirty:0kB writeback:0kB shmem:4144kB shmem_thp:0kB shmem_pmdmapped:0kB anon_thp:0kB writeback_tmp:0kB kernel_stack:1680kB pagetables:10448kB sec_pagetables:0kB all_unreclaimable? yes
submit # [ 1843.938603] Node 0 DMA free:14784kB boost:0kB min:256kB low:320kB high:384kB reserved_highatomic:0KB active_anon:0kB inactive_anon:0kB active_file:0kB inactive_file:0kB unevictable:0kB writepending:0kB present:15992kB managed:15360kB mlocked:0kB bounce:0kB free_pcp:0kB local_pcp:0kB free_cma:0kB
submit # [ 1843.940984] lowmem_reserve[]: 0 2935 3886 3886 3886
submit # [ 1843.941438] Node 0 DMA32 free:54380kB boost:0kB min:50856kB low:63568kB high:76280kB reserved_highatomic:0KB active_anon:1497708kB inactive_anon:1464296kB active_file:16kB inactive_file:28kB unevictable:0kB writepending:0kB present:3129196kB managed:3025768kB mlocked:0kB bounce:0kB free_pcp:504kB local_pcp:504kB free_cma:0kB
submit # [ 1843.944424] lowmem_reserve[]: 0 0 950 950 950
submit # [ 1843.945048] Node 0 Normal free:16264kB boost:0kB min:16464kB low:20580kB high:24696kB reserved_highatomic:0KB active_anon:733692kB inactive_anon:138928kB active_file:84kB inactive_file:264kB unevictable:0kB writepending:0kB present:1048576kB managed:973216kB mlocked:0kB bounce:0kB free_pcp:252kB local_pcp:252kB free_cma:0kB
submit # [ 1843.947957] lowmem_reserve[]: 0 0 0 0 0
submit # [ 1843.948436] Node 0 DMA: 0*4kB 0*8kB 0*16kB 0*32kB 1*64kB (U) 1*128kB (U) 1*256kB (U) 0*512kB 0*1024kB 1*2048kB (M) 3*4096kB (M) = 14784kB
submit # [ 1843.949724] Node 0 DMA32: 3*4kB (ME) 4*8kB (UME) 1*16kB (E) 7*32kB (UE) 7*64kB (UE) 3*128kB (UE) 2*256kB (ME) 3*512kB (UM) 2*1024kB (ME) 2*2048kB (UE) 11*4096kB (UM) = 54364kB
submit # [ 1843.951428] Node 0 Normal: 128*4kB (UME) 165*8kB (UME) 122*16kB (UME) 86*32kB (UME) 18*64kB (UME) 13*128kB (UME) 3*256kB (M) 2*512kB (UM) 3*1024kB (M) 1*2048kB (M) 0*4096kB = 16264kB
submit # [ 1843.953191] Node 0 hugepages_total=0 hugepages_free=0 hugepages_surp=0 hugepages_size=1048576kB
submit # [ 1843.954158] Node 0 hugepages_total=0 hugepages_free=0 hugepages_surp=0 hugepages_size=2048kB
submit # [ 1843.955092] 1135 total pagecache pages
submit # [ 1843.955595] 0 pages in swap cache
submit # [ 1843.956096] Free swap  = 0kB
submit # [ 1843.956497] Total swap = 0kB
submit # [ 1843.956942] 1048441 pages RAM
submit # [ 1843.957347] 0 pages HighMem/MovableOnly
submit # [ 1843.957867] 44855 pages reserved
submit # [ 1843.958295] 0 pages cma reserved
submit # [ 1843.958758] 0 pages hwpoisoned
submit # [ 1843.959228] Memory allocations:
submit # [ 1843.959686]     3.59 GiB   940737 mm/memory.c:1063 func:folio_prealloc
submit # [ 1843.960436]     65.9 MiB    16883 mm/memory.c:1065 func:folio_prealloc
submit # [ 1843.961196]     28.6 MiB     4474 mm/slub.c:2463 func:alloc_slab_page
submit # [ 1843.962048]     13.0 MiB     3743 mm/execmem.c:31 func:__execmem_alloc
submit # [ 1843.962796]     9.29 MiB     2379 arch/x86/mm/pgtable.c:33 func:pte_alloc_one
submit # [ 1843.963596]     8.16 MiB     2093 mm/percpu.c:512 func:pcpu_mem_zalloc
submit # [ 1843.964322]     4.24 MiB    32692 fs/kernfs/dir.c:624 func:__kernfs_new_node
submit # [ 1843.965129]     4.05 MiB     1036 mm/shmem.c:1773 func:shmem_alloc_folio
submit # [ 1843.965907]     3.91 MiB     1003 drivers/gpu/drm/drm_fbdev_ttm.c:211 [drm_ttm_helper] func:drm_fbdev_ttm_driver_fbdev_probe
submit # [ 1843.967087]     3.67 MiB      602 mm/slub.c:2465 func:alloc_slab_page
submit # [ 1843.967902] Tasks state (memory values in pages):
submit # [ 1843.968465] [  pid  ]   uid  tgid total_vm      rss rss_anon rss_file rss_shmem pgtables_bytes swapents oom_score_adj name
submit # [ 1843.969681] [    393]     0   393    12511      346      320       24         2    90112        0          -250 systemd-journal
submit # [ 1843.970885] [    395]   996   395     4379      272      256       16         0    69632        0          -900 systemd-oomd
submit # [ 1843.972071] [    419]     0   419     9977      712      704        8         0    98304        0         -1000 systemd-udevd
submit # [ 1843.973303] [    657]     0   657     1695      102       96        6         0    53248        0             0 bash
submit # [ 1843.974425] [    658]     4   658     4229      290      288        2         0    65536        0          -900 dbus-daemon
submit # [ 1843.975633] [    684]     0   684     5091      350      320       30         0    77824        0             0 systemd-logind
submit # [ 1843.976880] [    734]   998   734   140859      423      416        7         0   155648        0             0 nsncd
submit # [ 1843.978057] [    807]   999   807     1135      136      106       30         0    45056        0             0 dhcpcd
submit # [ 1843.979189] [    862]     0   862     2185       44       32       12         0    57344        0             0 agetty
submit # [ 1843.980317] [    870]     0   870     3075      291      288        3         0    65536        0         -1000 sshd
submit # [ 1843.981424] [   1005]     0  1005     5054      440      416       24         0    81920        0             0 sshd-session
submit # [ 1843.982643] [   1013]     0  1013     5513      510      480       30         0    81920        0           100 systemd
submit # [ 1843.983816] [   1015]     0  1015     6286      468      440       28         0    73728        0           100 (sd-pam)
submit # [ 1843.984950] [   1025]     0  1025     5119      487      483        4         0    81920        0             0 sshd-session
submit # [ 1843.986127] [   1026]     0  1026     2244      429      416       13         0    61440        0             0 bash
submit # [ 1843.987225] [   1032]     0  1032     5054      432      416       16         0    86016        0             0 sshd-session
submit # [ 1843.988399] [   1039]     0  1039     5119      500      483       17         0    81920        0             0 sshd-session
submit # [ 1843.989640] [   1040]     0  1040     2244      448      416       32         0    57344        0             0 bash
submit # [ 1843.990731] [   1052]     0  1052     5054      435      416       19         0    73728        0             0 sshd-session
submit # [ 1843.991885] [   1058]     0  1058     5119      501      483       18         0    73728        0             0 sshd-session
submit # [ 1843.993044] [   1059]     0  1059     2244      434      416       18         0    53248        0             0 bash
submit # [ 1843.994197] [   1126]     0  1126   653098   601840   601838        2         0  5066752        0             0 gdb
submit # [ 1843.995284] [   1129]     0  1129   129144     1382     1376        6         0   176128        0             0 nix-build
submit # [ 1843.996402] [   1136]     0  1136   124654    86203    86179       24         0   880640        0             0 gdb
submit # [ 1843.997472] [   1139]     0  1139    48785     5834     5814       20         0   180224        0             0 gdb
submit # [ 1843.998578] [   1143]     0  1143   304984   259175   259170        5         0  2293760        0             0 gdb
submit # [ 1843.999707] [   1146]     0  1146    48785     5845     5814       31         0   163840        0             0 gdb
submit # [ 1844.000779] Kernel panic - not syncing: Out of memory: compulsory panic_on_oom is enabled
submit # [ 1844.001625] CPU: 0 UID: 0 PID: 1126 Comm: gdb Not tainted 6.12.63 #1-NixOS
submit # [ 1844.002343] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS rel-1.17.0-0-gb52ca86e094d-prebuilt.qemu.org 04/01/2014
submit # [ 1844.003474] Call Trace:
submit # [ 1844.003812]  <TASK>
submit # [ 1844.004147]  dump_stack_lvl+0x5d/0x80
submit # [ 1844.004631]  panic+0x118/0x2db
submit # [ 1844.005037]  out_of_memory.cold+0x58/0x78
submit # [ 1844.005504]  __alloc_pages_noprof+0xc53/0x1170
submit # [ 1844.006043]  alloc_pages_mpol_noprof+0xd7/0x1c0
submit # [ 1844.006567]  folio_alloc_noprof+0x5b/0xa0
submit # [ 1844.007041]  __filemap_get_folio+0x1e2/0x340
submit # [ 1844.007535]  filemap_fault+0x1fb/0xd60
submit # [ 1844.007999]  __do_fault+0x30/0x170
submit # [ 1844.008414]  do_fault+0x375/0x540
submit # [ 1844.008828]  __handle_mm_fault+0x7ba/0xfb0
submit # [ 1844.009371]  handle_mm_fault+0xe2/0x2c0
submit # [ 1844.009828]  do_user_addr_fault+0x217/0x630
submit # [ 1844.010305]  exc_page_fault+0x71/0x150
submit # [ 1844.010770]  asm_exc_page_fault+0x26/0x30
submit # [ 1844.011231] RIP: 0033:0x562e26e2b730
submit # [ 1844.011671] Code: Unable to access opcode bytes at 0x562e26e2b706.
submit # [ 1844.012326] RSP: 002b:00007ffdc6a97400 EFLAGS: 00010246
submit # [ 1844.012902] RAX: 0000562eb4393720 RBX: 0000000000000fe0 RCX: 0000000000000000
submit # [ 1844.013638] RDX: 0000000000000000 RSI: 0000000000000000 RDI: 0000000000000000
submit # [ 1844.014446] RBP: 00007ffdc6a97410 R08: 0000000000000000 R09: 0000000000000000
submit # [ 1844.015191] R10: 0000000000000000 R11: 0000000000000000 R12: 0000000000000000
submit # [ 1844.015937] R13: 0000000000000fe0 R14: 0000562eb4392730 R15: 0000000000000001
submit # [ 1844.016671]  </TASK>
submit # [ 1844.017054] Kernel Offset: 0x29600000 from 0xffffffff81000000 (relocation range: 0xffffffff80000000-0xffffffffbfffffff)
submit # [ 1844.018133] Rebooting in 1 seconds..
```
