From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidia: image frozen, stream sound keeps playing
Date: Wed, 09 Dec 2026 01:13:23 +0000
Message-ID: <599657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599657
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Describe the bug

I had a YouTube live stream playing and opened one more browser tab (1157 total). Then the image was frozen and i couldn't even move the cursor, but live audio was still playing in bluetooth heatphones.

### Steps to reproduce

1. Open 1157 Tabs in chrome

### Minimal reproducer
```nix

```
### Expected behaviour

Stable system. Actionable error message when i try to do something that is physically impossible.

### Screenshots

https://github.com/user-attachments/assets/8ea99249-b252-4b2a-a5d5-355e8328d0d0

### Relevant log output
```console
Dec 09 01:35:19 gaming com.google.Chrome.desktop[254719]: Warning: vkCreateInstance: Found no drivers!
Dec 09 01:35:19 gaming com.google.Chrome.desktop[254719]: Warning: vkCreateInstance failed with VK_ERROR_INCOMPATIBLE_DRIVER
Dec 09 01:35:19 gaming com.google.Chrome.desktop[254719]:     at CheckVkSuccessImpl (../../third_party/dawn/src/dawn/native/vulkan/VulkanError.cpp:106)
Dec 09 01:35:20 gaming kernel: NVRM: dmaAllocMapping_GM107: can't alloc VA space for mapping.
Dec 09 01:35:20 gaming kernel: NVRM: nvAssertOkFailedNoLog: Assertion failed: Out of memory [NV_ERR_NO_MEMORY] (0x00000051) returned from pReuseMappingDb->pMapCb(pReuseMappingDb->pGlobalCtx, pAllocCtx, range, cachingFlags, &token, _reusemappingdbAddMappingCallback) @ mapping_reu>
Dec 09 01:35:20 gaming kernel: NVRM: dmaAllocMapping_GM107: can't alloc VA space for mapping.
Dec 09 01:35:20 gaming kernel: NVRM: dmaAllocMapping_GM107: can't alloc VA space for mapping.
Dec 09 01:35:20 gaming kernel: resource: resource sanity check: requesting [mem 0x000000004f560000-0x000000005014ffff], which spans more than PCI Bus 0000:01 [mem 0x40000000-0x4fffffff 64bit pref]
Dec 09 01:35:20 gaming kernel: caller __nv_drm_gem_nvkms_map+0xc3/0x130 [nvidia_drm] mapping multiple BARs
Dec 09 01:35:20 gaming kernel: NVRM: GPU at PCI:0000:01:00: GPU-4f644561-a4ec-7c79-3adf-6beb276cb35f
Dec 09 01:35:20 gaming kernel: NVRM: Xid (PCI:0000:01:00): 31, pid=254719, name=chrome, channel 0x00000007, intr 00000000. MMU Fault: ENGINE GRAPHICS GPC1 GPCCLIENT_PROP_0 faulted @ 0x0_12002000. Fault is of type FAULT_INFO_TYPE_UNSUPPORTED_KIND ACCESS_TYPE_VIRT_READ

...

Dec 09 01:35:38 gaming com.google.Chrome.desktop[254666]: [1209/013538.852868:ERROR:third_party/crashpad/crashpad/util/linux/scoped_ptrace_attach.cc:27] ptrace: Operation not permitted (1)

Dec 09 01:36:05 gaming kernel: NVRM: GPU0 _kgspIsHeartbeatTimedOut: LibOS heartbeat timed out, currentTimeMs 1480234721 heartbeat 1480189681 heartbeatTimeMs 1480189681 diff 45040 timeout 39000
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 _kgspLogGspTimeout: *** GSP Timeout: GSP-RM is slow (origin=RPC) ***
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 kgspPrintGspBinBuildId_IMPL: GSP bin buildId: e3357211e63ee7ec831dff7d31804dcd3c381cf0
Dec 09 01:36:05 gaming kernel: NVRM: Xid (PCI:0000:01:00): 119, Timeout after 45s of waiting for RPC response from GPU0 GSP! Expected function 10 (FREE) sequence 646942 (0xbeef0403 0x0).
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 GSP RPC buffer contains function 10 (FREE) sequence 646942 and data 0x00000000beef0403 0x0000000000000000.
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 RPC history (CPU -> GSP):
Dec 09 01:36:05 gaming kernel: NVRM:     entry function                     sequence data0              data1              ts_start           ts_end             duration actively_polling
Dec 09 01:36:05 gaming kernel: NVRM:      0    10   FREE                      646942 0x00000000beef0403 0x0000000000000000 0x00066228a23f4dcd 0x0000000000000000          y
Dec 09 01:36:05 gaming kernel: NVRM:     -1    76   GSP_RM_CONTROL            646941 0x0000000090960101 0x0000000000000028 0x00066228a234275a 0x00066228a23428b4    346us  
Dec 09 01:36:05 gaming kernel: NVRM:     -2    76   GSP_RM_CONTROL            646940 0x000000002080a097 0x0000000000000490 0x0006622888f199ba 0x0006622888f1a94c   3986us  
Dec 09 01:36:05 gaming kernel: NVRM:     -3    76   GSP_RM_CONTROL            646939 0x0000000020808513 0x0000000000000598 0x00066228819394b0 0x0006622881939d67   2231us  
Dec 09 01:36:05 gaming kernel: NVRM:     -4    76   GSP_RM_CONTROL            646938 0x000000002080a097 0x0000000000000490 0x0006622881064fc1 0x0006622881065ec7   3846us  
Dec 09 01:36:05 gaming kernel: NVRM:     -5    76   GSP_RM_CONTROL            646937 0x0000000020808513 0x0000000000000598 0x000662286b629bf9 0x000662286b62a3f5   2044us  
Dec 09 01:36:05 gaming kernel: NVRM:     -6    76   GSP_RM_CONTROL            646936 0x000000002080a097 0x0000000000000490 0x00066228666b4212 0x00066228666b5833   5665us  
Dec 09 01:36:05 gaming kernel: NVRM:     -7    76   GSP_RM_CONTROL            646935 0x000000002080a097 0x0000000000000490 0x00066228643a0b45 0x00066228643a1aee   4009us  
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 RPC event history (CPU <- GSP):
Dec 09 01:36:05 gaming kernel: NVRM:     entry function                     sequence data0              data1              ts_start           ts_end             duration during_incomplete_rpc
Dec 09 01:36:05 gaming kernel: NVRM:      0    4100 RC_TRIGGERED                   0 0x0000000000000001 0x000000000000001f 0x00066228a23e9e4d 0x00066228a23e9e7a     45us  
Dec 09 01:36:05 gaming kernel: NVRM:     -1    4102 OS_ERROR_LOG                   0 0x0000000000000000 0x0000000000000000 0x00066228a23e9cbc 0x00066228a23e9cdb     31us  
Dec 09 01:36:05 gaming kernel: NVRM:     -2    262145 Unknown                       11 0x0000000000000000 0x0000000000000000 0x00066228a23e98a6 0x00066228a23e98ab      5us  
Dec 09 01:36:05 gaming kernel: NVRM:     -3    4099 POST_EVENT                     0 0x0000000000000007 0x0000000000000000 0x00066220deebde85 0x00066220deebde8e      9us  
Dec 09 01:36:05 gaming kernel: NVRM:     -4    4099 POST_EVENT                     0 0x0000000000000007 0x0000000000000000 0x00066220deeb3d9f 0x00066220deeb3dac     13us  
Dec 09 01:36:05 gaming kernel: NVRM:     -5    4099 POST_EVENT                     0 0x0000000000000007 0x0000000000000000 0x00066220dede6022 0x00066220dede602d     11us  
Dec 09 01:36:05 gaming kernel: NVRM:     -6    4099 POST_EVENT                     0 0x0000000000000007 0x0000000000000000 0x00066220ded72cf5 0x00066220ded72cf9      4us  
Dec 09 01:36:05 gaming kernel: NVRM:     -7    4099 POST_EVENT                     0 0x0000000000000007 0x0000000000000000 0x00066220ded71760 0x00066220ded71765      5us  
Dec 09 01:36:05 gaming kernel: CPU: 15 UID: 1000 PID: 254719 Comm: chrome Tainted: G           OE       6.18.66 #1-NixOS PREEMPT(lazy) 
Dec 09 01:36:05 gaming kernel: Tainted: [O]=OOT_MODULE, [E]=UNSIGNED_MODULE
Dec 09 01:36:05 gaming kernel: Hardware name: Gigabyte Technology Co., Ltd. Z390 UD/Z390 UD, BIOS F10 11/05/2021
Dec 09 01:36:05 gaming kernel: Call Trace:
Dec 09 01:36:05 gaming kernel:  <TASK>
Dec 09 01:36:05 gaming kernel:  dump_stack_lvl+0x5d/0x80
Dec 09 01:36:05 gaming kernel:  _kgspCheckAndLogTimeout+0x7ca/0xc40 [nvidia]
Dec 09 01:36:05 gaming kernel:  kgspRecvPoll_IMPL+0x212/0x770 [nvidia]
Dec 09 01:36:05 gaming kernel:  _issueRpcAndWait+0x281/0x9a0 [nvidia]
Dec 09 01:36:05 gaming kernel:  ? os_acquire_spinlock+0x12/0x30 [nvidia]
Dec 09 01:36:05 gaming kernel:  ? osGetCurrentThread+0x29/0x60 [nvidia]
Dec 09 01:36:05 gaming kernel:  rpcRmApiFree_GSP+0x115/0x1e0 [nvidia]
Dec 09 01:36:05 gaming kernel:  notifyUnregisterEvent_IMPL+0x2c0/0x350 [nvidia]
Dec 09 01:36:05 gaming kernel:  eventapiDestruct_IMPL+0x73/0xab [nvidia]
Dec 09 01:36:05 gaming kernel:  __nvoc_dtor_EventApi+0x15/0x30 [nvidia]
Dec 09 01:36:05 gaming kernel:  __nvoc_objDelete+0x37/0x120 [nvidia]
Dec 09 01:36:05 gaming kernel:  clientFreeResource_IMPL+0x66f/0x8a0 [nvidia]
Dec 09 01:36:05 gaming kernel:  ? _rmGpuLocksAcquire.isra.0+0x8ab/0x1020 [nvidia]
Dec 09 01:36:05 gaming kernel:  ? os_acquire_spinlock+0x12/0x30 [nvidia]
Dec 09 01:36:05 gaming kernel:  ? portSyncSpinlockAcquire+0x18/0x30 [nvidia]
Dec 09 01:36:05 gaming kernel:  ? _tlsThreadEntryGet+0x82/0x90 [nvidia]
Dec 09 01:36:05 gaming kernel:  rmclientFreeResource_IMPL+0xc6/0xf0 [nvidia]
Dec 09 01:36:05 gaming kernel:  serverFreeResourceTreeUnderLock+0xc3/0x1b0 [nvidia]
Dec 09 01:36:05 gaming kernel:  serverFreeResourceTree+0x395/0x9b0 [nvidia]
Dec 09 01:36:05 gaming kernel:  ? portSyncSpinlockAcquire+0x18/0x30 [nvidia]
Dec 09 01:36:05 gaming kernel:  ? _tlsEntryRelease+0xab/0x180 [nvidia]
Dec 09 01:36:05 gaming kernel:  ? os_acquire_spinlock+0x12/0x30 [nvidia]
Dec 09 01:36:05 gaming kernel:  ? portSyncSpinlockAcquire+0x18/0x30 [nvidia]
Dec 09 01:36:05 gaming kernel:  ? tlsEntryGet+0x33/0x70 [nvidia]
Dec 09 01:36:05 gaming kernel:  ? rmapiInitLockInfo+0x2d/0x230 [nvidia]
Dec 09 01:36:05 gaming kernel:  ? os_acquire_rwlock_write+0x26/0x40 [nvidia]
Dec 09 01:36:05 gaming kernel:  rmapiFreeWithSecInfo+0x124/0x2a0 [nvidia]
Dec 09 01:36:05 gaming kernel:  rmapiFreeWithSecInfoTls+0x57/0x80 [nvidia]
Dec 09 01:36:05 gaming kernel:  Nv01FreeWithSecInfo+0x56/0x60 [nvidia]
Dec 09 01:36:05 gaming kernel:  RmIoctl+0x576/0x1170 [nvidia]
Dec 09 01:36:05 gaming kernel:  ? RmIoctl+0x7e/0x1170 [nvidia]
Dec 09 01:36:05 gaming kernel:  ? os_get_monotonic_time_ns+0x3a/0xa0 [nvidia]
Dec 09 01:36:05 gaming kernel:  ? os_acquire_spinlock+0x12/0x30 [nvidia]
Dec 09 01:36:05 gaming kernel:  ? portSyncSpinlockAcquire+0x18/0x30 [nvidia]
Dec 09 01:36:05 gaming kernel:  rm_ioctl+0x7b/0x600 [nvidia]
Dec 09 01:36:05 gaming kernel:  ? __check_object_size+0x1e5/0x200
Dec 09 01:36:05 gaming kernel:  nvidia_unlocked_ioctl+0x6b8/0xb20 [nvidia]
Dec 09 01:36:05 gaming kernel:  __x64_sys_ioctl+0xb9/0x100
Dec 09 01:36:05 gaming kernel:  do_syscall_64+0xd6/0x7f0
Dec 09 01:36:05 gaming kernel:  ? __task_pid_nr_ns+0x5c/0xb0
Dec 09 01:36:05 gaming kernel:  ? __do_sys_getpid+0x1d/0x30
Dec 09 01:36:05 gaming kernel:  ? do_syscall_64+0x110/0x7f0
Dec 09 01:36:05 gaming kernel:  ? flush_tlb_func+0x278/0x2e0
Dec 09 01:36:05 gaming kernel:  ? sched_clock+0x10/0x30
Dec 09 01:36:05 gaming kernel:  ? sched_clock_cpu+0xf/0x1f0
Dec 09 01:36:05 gaming kernel:  ? __flush_smp_call_function_queue+0xbe/0x470
Dec 09 01:36:05 gaming kernel:  ? sched_clock_cpu+0xf/0x1f0
Dec 09 01:36:05 gaming kernel:  ? irqtime_account_irq+0x3c/0xc0
Dec 09 01:36:05 gaming kernel:  ? __irq_exit_rcu+0x4c/0xf0
Dec 09 01:36:05 gaming kernel:  entry_SYSCALL_64_after_hwframe+0x77/0x7f
Dec 09 01:36:05 gaming kernel: RIP: 0033:0x7dde79dc210d
Dec 09 01:36:05 gaming kernel: Code: 04 25 28 00 00 00 48 89 45 c8 31 c0 48 8d 45 10 c7 45 b0 10 00 00 00 48 89 45 b8 48 8d 45 d0 48 89 45 c0 b8 10 00 00 00 0f 05 <89> c2 3d 00 f0 ff ff 77 1a 48 8b 45 c8 64 48 2b 04 25 28 00 00 00
Dec 09 01:36:05 gaming kernel: RSP: 002b:00007ffedff27760 EFLAGS: 00000246 ORIG_RAX: 0000000000000010
Dec 09 01:36:05 gaming kernel: RAX: ffffffffffffffda RBX: 0000000000000010 RCX: 00007dde79dc210d
Dec 09 01:36:05 gaming kernel: RDX: 00007ffedff27870 RSI: 00000000c0104629 RDI: 000000000000001a
Dec 09 01:36:05 gaming kernel: RBP: 00007ffedff277b0 R08: 00007ffedff27870 R09: 00007ffedff2787c
Dec 09 01:36:05 gaming kernel: R10: 00007dde6f1cdbe8 R11: 0000000000000246 R12: 000000000000001a
Dec 09 01:36:05 gaming kernel: R13: 00000000c0104629 R14: 0000000000000029 R15: 00007ffedff277c0
Dec 09 01:36:05 gaming kernel:  </TASK>
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 _kgspLogRatsCrashBufferRaw: Gsp Task RM Trace Crash Buffer
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 _kgspLogRatsCrashBufferRaw: timestamp,traceType,seqNo,gspSeqNo,threadId,info32,info64
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 _kgspLogRatsCrashBufferRaw: 1796776519267250688,12,0,31425,0,0,1
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 _kgspLogRatsCrashBufferRaw: 1796776519267251648,13,0,31426,0,0,0
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 _kgspLogRatsCrashBufferRaw: 1796776519267252800,12,0,31427,0,0,4
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 _kgspLogRatsCrashBufferRaw: 1796776519267254304,13,0,31428,0,0,0
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 _kgspLogRatsCrashBufferRaw: 1796776519267255616,12,0,31429,0,0,5
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 _kgspLogRatsCrashBufferRaw: 1796776519267258112,13,0,31430,0,0,0
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 _kgspLogRatsCrashBufferRaw: 1796776519267259776,12,0,31431,0,0,20427488
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 _kgspLogRatsCrashBufferRaw: 1796776519267289120,13,0,31432,0,0,2
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 _kgspLogRatsCrashBufferRaw: 1796776519267292800,12,0,31433,0,0,1
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 _kgspLogRatsCrashBufferRaw: 1796776519267293952,13,0,31434,0,0,0
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 _kgspLogRatsCrashBufferRaw: 1796776519267295072,12,0,31435,0,0,4
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 _kgspLogRatsCrashBufferRaw: 1796776519267296576,13,0,31436,0,0,0
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 _kgspLogRatsCrashBufferRaw: 1796776519267297824,12,0,31437,0,0,5
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 _kgspLogRatsCrashBufferRaw: 1796776519267300320,13,0,31438,0,0,0
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 _kgspLogRatsCrashBufferRaw: 1796776519267301888,12,0,31439,0,0,20427488
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 _kgspLogRatsCrashBufferRaw: 1796776519267373088,13,0,31440,0,0,2
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 _kgspLogRatsCrashBufferRaw: 1796776519267375712,12,0,31441,0,0,1
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 _kgspLogRatsCrashBufferRaw: 1796776519267376672,13,0,31442,0,0,0
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 _kgspLogRatsCrashBufferRaw: 1796776519267377824,12,0,31443,0,0,4
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 _kgspLogRatsCrashBufferRaw: 1796776519267379296,13,0,31444,0,0,0
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 _kgspLogRatsCrashBufferRaw: 1796776519267380544,12,0,31445,0,0,5
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 _kgspLogRatsCrashBufferRaw: 1796776519267383200,13,0,31446,0,0,0
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 _kgspLogRatsCrashBufferRaw: 1796776519267384736,12,0,31447,0,0,20427488
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 _kgspLogRatsCrashBufferRaw: 1796776519267821312,13,0,31448,0,0,1
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 _kgspLogRatsCrashBufferRaw: 1796776519267826400,35,0,31449,0,0,0
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 _kgspLogRatsCrashBufferRaw: 1796776519402978880,36,0,31450,0,0,1
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 _kgspLogRatsCrashBufferRaw: 1796776519402986400,12,0,31451,0,0,1
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 _kgspLogRatsCrashBufferRaw: 1796776519402988960,13,0,31452,0,0,0
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 _kgspLogRatsCrashBufferRaw: 1796776519402992832,12,0,31453,0,0,2
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 _kgspLogRatsCrashBufferRaw: 1796776519403083616,9,0,31454,0,0,61
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 _kgspLogRatsCrashBufferRaw: 1796776519404873536,9,0,31455,0,0,14
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 _kgspLogRatsCrashBufferRaw: 1796776519404922208,10,0,31456,0,0,14
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 _kgspLogRatsCrashBufferRaw: 1796776519405192512,9,0,31457,0,0,14
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 _kgspLogRatsCrashBufferRaw: 1796776519405215328,10,0,31458,0,0,14
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 _kgspLogRatsCrashBufferRaw: 1796776519405232032,9,0,31459,0,0,14
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 _kgspLogRatsCrashBufferRaw: 1796776519405248704,10,0,31460,0,0,14
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 _kgspLogRatsCrashBufferRaw: 1796776519405886528,9,0,31461,0,0,14
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 _kgspLogRatsCrashBufferRaw: 1796776519405918688,10,0,31462,0,0,14
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 _kgspLogRatsCrashBufferRaw: 1796776519405976736,9,0,31463,0,0,14
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 _kgspLogRatsCrashBufferRaw: 1796776519405987616,10,0,31464,0,0,14
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 _kgspLogRatsCrashBufferRaw: 1796776519406042272,9,0,31465,0,0,14
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 _kgspLogRatsCrashBufferRaw: 1796776519406058080,10,0,31466,0,0,14
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 _kgspLogRatsCrashBufferRaw: 1796776519406074528,9,0,31467,0,0,14
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 _kgspLogRatsCrashBufferRaw: 1796776519406087264,10,0,31468,0,0,14
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 _kgspLogRatsCrashBufferRaw: 1796776519406210272,9,0,31469,0,0,14
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 _kgspLogRatsCrashBufferRaw: 1796776519406236064,10,0,31470,0,0,14
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 _kgspLogRatsCrashBufferRaw: 1796776519407123936,9,0,31471,0,0,47
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 _kgspLogRatsCrashBufferRaw: 1796776519407164288,10,0,31472,0,0,47
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 _kgspLogRatsCrashBufferRaw: 1796776519408402240,9,0,31473,0,0,47
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 _kgspLogRatsCrashBufferRaw: 1796776519408422880,10,0,31474,0,0,47
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 _kgspLogRatsCrashBufferRaw: Gsp Libos Trace Crash Buffer
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 _kgspLogRatsCrashBufferRaw: timestamp,traceType,seqNo,gspSeqNo,threadId,info32,info64
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 _kgspLogRatsCrashBufferRaw: 0,0,0,0,0,0,0
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 _kgspLogRatsCrashBufferRaw: 0,0,0,0,0,0,0
Dec 09 01:36:05 gaming kernel: NVRM: --- last print repeated 48 times ---
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 kgspDumpMailbox_TU102: GSP: MAILBOX(0) = 0x5839E6EA
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 kgspDumpMailbox_TU102: GSP: MAILBOX(1) = 0x5839E6F1
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 kgspDumpMailbox_TU102: GSP: MAILBOX(2) = 0x00000000
Dec 09 01:36:05 gaming kernel: NVRM: GPU0 kgspDumpMailbox_TU102: GSP: MAILBOX(3) = 0x00000000
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 _kgspDumpRmState: Failed to get RM state, timeout
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 gpuHandleSanityCheckRegReadError_GM107: Possible bad register read: addr: 0x111504,  regvalue: 0xbadf510c,  error code: Unknown SYS_PRI_ERROR_CODE
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: PRI: riscvPc               : 01095a80
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: PRI: riscvCpuctl           : 00000080
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: PRI: riscvIrqmask          : 01049052
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: PRI: riscvIrqdest          : 01000050
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: PRI: riscvPrivErrStat      : 00000000
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: PRI: riscvPrivErrInfo      : badf510c
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: PRI: riscvPrivErrAddr      : 2000000000409a3c
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: PRI: riscvHubErrStat       : 00000000
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: PRI: falconMailbox         : 0:00000000 1:00000000
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: PRI: falconIrqstat         : 00000000
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: PRI: falconIrqmode         : 0180fc24
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: PRI: fbifInstblk           : 00000000
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: PRI: fbifCtl               : 00000090
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: PRI: fbifThrottle          : 00000064
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: PRI: fbifAchkBlk           : 0:00000000 1:00000000
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: PRI: fbifAchkCtl           : 0:00000000 1:00000000
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: PRI: fbifCg1               : 0000000f
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 00 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 01 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 02 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 03 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 04 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 05 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 06 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 07 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 08 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 09 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 10 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 11 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 12 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 13 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 14 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 15 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 16 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 17 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 18 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 19 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 20 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 21 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 22 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 23 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 24 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 25 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 26 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 27 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 28 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 29 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 30 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 31 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 32 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 33 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 34 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 35 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 36 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 37 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 38 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 39 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 40 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 41 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 42 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 43 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 44 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 45 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 46 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 47 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 48 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 49 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 50 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 51 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 52 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 53 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 54 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 55 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 56 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 57 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 58 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 59 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 60 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 61 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 62 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 kflcnCoreDumpNondestructive_IMPL: TRACE: 63 = 0x000000000135c58a
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 _kgspLogGspTimeout: *** End GSP Timeout ***
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 _issueRpcAndWait: rpcRecvPoll timedout for fn 10 sequence 646942!
Dec 09 01:36:07 gaming kernel: NVRM: GPU0 rpcRmApiFree_GSP: GspRmFree failed: hClient=0xc1d003b0; hObject=0xbeef0403; paramsStatus=0x00000000; status=0x00000065
Dec 09 01:36:08 gaming kernel: NVRM: GPU0 gpuHandleSanityCheckRegReadError_GM107: Possible bad register read: addr: 0xbb0080,  regvalue: 0xbad015a0,  error code: Unknown SYS_PRI_ERROR_CODE
Dec 09 01:36:08 gaming kernel: NVRM: GPU0 gpuHandleSanityCheckRegReadError_GM107: Possible bad register read: addr: 0xbb0080,  regvalue: 0xbad033c0,  error code: Unknown SYS_PRI_ERROR_CODE
Dec 09 01:36:08 gaming kernel: NVRM: GPU0 gpuHandleSanityCheckRegReadError_GM107: Possible bad register read: addr: 0xbb0080,  regvalue: 0xbad04cc0,  error code: Unknown SYS_PRI_ERROR_CODE
...
```
Full log of today: [gnome-image-frozen.zip](https://github.com/user-attachments/files/36070770/gnome-image-frozen.zip)
Frozen image was at 1:35:20.

### Additional context

Is this just that the GPU was out of memory, because i opened too many browser tabs? Do i have to learn to control myself not to open over 1000 tabs?

Chrome comes from Flathub.
```
$ nvidia-smi --query-gpu=name,driver_version,pci.bus_id,memory.total,memory.used --format=csv
name, driver_version, pci.bus_id, memory.total [MiB], memory.used [MiB]
NVIDIA GeForce RTX 4070, 620.73.04, 00000000:01:00.0, 12282 MiB, 6976 MiB

flatpak list --runtime | grep -i nvidia
nvidia-620-73-04	org.freedesktop.Platform.GL.nvidia-620-73-04		1.4	system
Nvidia VAAPI driver	org.freedesktop.Platform.VAAPI.nvidia		25.08	system
Nvidia VAAPI driver	org.freedesktop.Platform.VAAPI.nvidia		26.08	system
```
I use GNOME.

This issue looks similar:

- https://github.com/NVIDIA/open-gpu-kernel-modules/issues/1274
- https://forums.developer.nvidia.com/t/bug-report-wayland-only-dmaallocmapping-gm107-va-mapping-failures-does-not-reproduce-on-x11/353598/13

I can also reproduce it by opening https://m3.material.io/get-started

So a known issue since at least 1 year. I guess we have to wait for Nvidia to fix it.

Nvidia asks to test and a user confirms:

> The solution to that was to actually turn on resizable BAR by enabling it in the motherboard BIOS. Those being “Above 4G Decoding” and “Resizable BAR support” options or equivalent.

I can try that.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.66, NixOS, 26.11 (Zokor), 26.11.937.dd3cfcafd316`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"agenix, home-manager-26.11.tar.gz, nixos-26.11, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/store/13yr0nvhaqg4ary9wc90xd2vkdn7ms7y-nixos-26.11/nixos`

### Notify maintainers

@Kiskae @edwtjo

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
GitHub: https://github.com/NixOS/nixpkgs/issues/599657
