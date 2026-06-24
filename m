From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] singularity: 4.4.1 -> 4.4.2
Date: Wed, 24 Jun 2026 20:15:40 +0000
Message-ID: <528612.c4793252331@nixpkgs.nixlore.dev>
In-Reply-To: <528612@nixpkgs.nixlore.dev>
References: <528612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528612#issuecomment-4793252331
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my end, it keeps failing with:
```
Booting from ROM...
Probing EDD (edd=off to disable)... oloading kernel modules...
mounting Nix store...
mounting host's temporary directory...
starting stage 2 (/nix/store/nbzv487jb33971yzdfi82b4rsc96x7yw-vm-run-stage2)
structuredAttrs is enabled
structuredAttrs is enabled
mke2fs 1.47.3 (8-Jul-2025)
Discarding device blocks: done
Creating filesystem with 262144 4k blocks and 65536 inodes
Filesystem UUID: ca4e15df-6f8c-4b0f-9b81-88762b17391b
Superblock backups stored on blocks:
        32768, 98304, 163840, 229376

Allocating group tables: done
Writing inode tables: done
Creating journal (8192 blocks): done
Writing superblocks and filesystem accounting information: done

WARNING: Unable to get key server client configuration: error making request to server: Get "https://cloud.sylabs.io/assets/config/config.prod.json": dial tcp: lookup cloud.sylabs.io on [::1]:53: read udp [::1]:49667->[::1]:53: read: connection refused
INFO:    Starting build...
INFO:    Extracting local image...
INFO:    Inserting Singularity configuration...
INFO:    Creating SIF file...
FATAL:   While performing build: while creating squashfs: exec: "mksquashfs": executable file not found in $PATH
[    5.209698] Kernel panic - not syncing: Attempted to kill init! exitcode=0x0000ff00
[    5.211002] CPU: 2 UID: 0 PID: 1 Comm: nbzv487jb33971y Not tainted 6.18.35 #1-NixOS PREEMPT(lazy)
[    5.212478] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS rel-1.17.0-0-gb52ca86e094d-prebuilt.qemu.org 04/01/2014
[    5.218474] Call Trace:
[    5.221889]  <TASK>
[    5.222235]  dump_stack_lvl+0x5d/0x80
[    5.222842]  vpanic+0xdb/0x2d0
[    5.223555]  panic+0x6b/0x6b
[    5.224016]  ? srso_alias_return_thunk+0x5/0xfbef5
[    5.224889]  do_exit.cold+0x4b/0x58
[    5.225752]  ? srso_alias_return_thunk+0x5/0xfbef5
[    5.226988]  ? do_syscall_64+0x110/0x7c0
[    5.227983]  do_group_exit+0x2d/0xc0
[    5.229203]  __x64_sys_exit_group+0x18/0x20
[    5.230856]  x64_sys_call+0x14fa/0x1500
[    5.232358]  do_syscall_64+0xd6/0x7c0
[    5.233840]  ? srso_alias_return_thunk+0x5/0xfbef5
[    5.235618]  ? __lruvec_stat_mod_folio+0x85/0xd0
[    5.237338]  ? srso_alias_return_thunk+0x5/0xfbef5
[    5.239086]  ? folio_add_file_rmap_ptes+0x4b/0x1d0
[    5.240898]  ? srso_alias_return_thunk+0x5/0xfbef5
[    5.242714]  ? set_pte_range+0xcb/0x230
[    5.244176]  ? srso_alias_return_thunk+0x5/0xfbef5
[    5.245950]  ? next_uptodate_folio+0x89/0x2a0
[    5.247645]  ? srso_alias_return_thunk+0x5/0xfbef5
[    5.249427]  ? percpu_counter_add_batch+0x4a/0xb0
[    5.251243]  ? srso_alias_return_thunk+0x5/0xfbef5
[    5.253025]  ? srso_alias_return_thunk+0x5/0xfbef5
[    5.254951]  ? filemap_map_pages+0x4e3/0x770
[    5.256152]  ? srso_alias_return_thunk+0x5/0xfbef5
[    5.256983]  ? do_fault+0x311/0x580
[    5.258500]  ? srso_alias_return_thunk+0x5/0xfbef5
[    5.260378]  ? srso_alias_return_thunk+0x5/0xfbef5
[    5.262373]  ? __handle_mm_fault+0x8de/0xf60
[    5.264036]  ? srso_alias_return_thunk+0x5/0xfbef5
[    5.265900]  ? srso_alias_return_thunk+0x5/0xfbef5
[    5.267736]  ? count_memcg_events+0xc2/0x190
[    5.269433]  ? srso_alias_return_thunk+0x5/0xfbef5
[    5.271426]  ? handle_mm_fault+0x1d9/0x2e0
[    5.273155]  ? srso_alias_return_thunk+0x5/0xfbef5
[    5.274918]  ? do_user_addr_fault+0x21a/0x690
[    5.276151]  ? srso_alias_return_thunk+0x5/0xfbef5
[    5.277478]  ? srso_alias_return_thunk+0x5/0xfbef5
[    5.278829]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
[    5.280232] RIP: 0033:0x7fad2c2ee198
[    5.281230] Code: ff 64 89 02 eb b4 e8 97 4e 04 00 0f 1f 80 00 00 00 00 f3 0f 1e fa 48 8b 35 55 dc 10 00 eb 04 0f 1f 00 f4 b8 e7 00 00 00 0f 05 <48> 3d 00 f0 ff ff 76 f0 f7 d8 64 89 06 eb e9 66 0f 1f 84 00 00 00
[    5.286178] RSP: 002b:00007ffc88c08f88 EFLAGS: 00000246 ORIG_RAX: 00000000000000e7
[    5.288145] RAX: ffffffffffffffda RBX: 00007fad2c3fdfc8 RCX: 00007fad2c2ee198
[    5.289983] RDX: 0000000000000000 RSI: ffffffffffffffa0 RDI: 00000000000000ff
[    5.291853] RBP: 00007ffc88c08fe0 R08: 0000000000000000 R09: 0000000000000000
[    5.293655] R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000001
[    5.295527] R13: 00000000000000ff R14: 00007fad2c3fc680 R15: 00007fad2c3fdfe0
[    5.297384]  </TASK>
[    5.299601] Kernel Offset: 0xdc00000 from 0xffffffff81000000 (relocation range: 0xffffffff80000000-0xffffffffbfffffff)
[    5.302290] Rebooting in 1 seconds..
[2026-06-24T20:12:53Z INFO  virtiofsd] Client disconnected, shutting down
[2026-06-24T20:12:53Z INFO  virtiofsd] Client disconnected, shutting down
Virtual machine didn't produce an exit code.
```
