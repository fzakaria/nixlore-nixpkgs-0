From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.new_feature: 610.57.04 -> 615.71.09
Date: Sun, 13 Sep 2026 20:02:08 +0000
Message-ID: <561660.c5655757652@nixpkgs.nixlore.dev>
In-Reply-To: <561660@nixpkgs.nixlore.dev>
References: <561660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561660#issuecomment-5655757652
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For my RTX 4060 Ti, execute `systemctl suspend` with `610.57.04` will fail with the following `dmesg`:
```
NVRM: nvAssertFailedNoLog: Assertion failed: listCount(&pKernelBus->virtualBar2[gfid].usedMapList) == 0 @ kern_bus_vbar2.c:346
NVRM: kgspHealthCheck_TU102: ****************************** GSP-CrashCat Report *******************************
NVRM: kgspPrintGspBinBuildId_IMPL: GSP bin buildId: 4f09703c5c7d57baa527d6a189bb6d118bc60e49
NVRM: GPU at PCI:0000:01:00: GPU-0ce41fcc-e62d-51df-477a-ee68fbafaa5d
NVRM: Xid (PCI:0000:01:00): 120, GSP task exception: load access page fault (cause:0xd) @ pc:0x13636b2, partition:2#0, task:3, gfid: 0
NVRM:     Reported by libos partition:2#4 kernel v3.1 [0] @ ts:1789328047
NVRM:     RISC-V CSR State:
NVRM:         sstatus:0x0000000200000020  sscratch:0xffffffffa30114e0     sie:0x0000000000000220  sip:0x0000000000000000
NVRM:         sepc:0x00000000013636b2     stval:0x0000000000000084  scause:0x000000000000000d
NVRM:     RISC-V GPR State:
NVRM:         ra:0x000000000136368e   sp:0x00000007ffa0a960   gp:0x0000000000000000   tp:0x00000007ffe00000
NVRM:         a0:0x0000000000000000   a1:0x00000007ffa0a740   a2:0x0000000000000004   a3:0x0000000000000040
NVRM:         a4:0x0000000000000000   a5:0x0000000000000100   a6:0x0000000000000000   a7:0x0000000000000003
NVRM:         s0:0x00000007ffa0a9d0   s1:0x0000000004faf2d0   s2:0x0000000001369b38   s3:0x00000007f901fe50
NVRM:         s4:0x00000007ffa0aa18   s5:0x00000007ffa0a9f8   s6:0x00000007f8fafa90   s7:0x00000007f8f92090
NVRM:         s8:0x000000000418ff68   s9:0x000000000418ff68  s10:0x0000000000000000  s11:0x0000000000000000
NVRM:         t0:0x00000007ffa0a7ad   t1:0x00000007f8e6d088   t2:0x0000000000000000   t3:0x0000000000000020
NVRM:         t4:0x0000000000000000   t5:0x00000007ffa0a791   t6:0x0000000000000020
NVRM:     Stack Trace:
NVRM:         0x00000000013636b2
NVRM:         0x0000000001369b38
NVRM:         0x000000000136c30a
NVRM:         0x000000000130d9f8
NVRM:         0x0000000001420b10
NVRM:         0x0000000001a8a2b2
NVRM:         0x0000000001a9223e
NVRM:         0x0000000001b9c190
NVRM:         0x0000000001aa8dd0
NVRM:         0x0000000001c0530c
NVRM:         0x0000000001a9e486
NVRM:     PC Trace:
NVRM:         0x00000000013636b2  0xffffffff93009b20  0x00000000013636aa  0xffffffff93009b20  0x00000000013636a6
NVRM:         0xffffffff93009b20  0x000000000136351a  0xffffffff93009b20  0x000000000136369e  0xffffffff93000336
NVRM:         0x000000000100595c  0xffffffff93009b20  0x0000000001005952  0x00000000010018ce  0x000000000100128c
NVRM:         0xffffffff93009b20  0x0000000001001280  0xffffffff93009b20
NVRM:     Local I/O Register State:
NVRM:         0x01281500:0x00000000   0x01281504:0xbadf5041   0x01281508:0x0010ec10   0x01281510:0x00000000
NVRM:         0x01281528:0x01040052   0x0128152c:0x01000050   0x01281530:0x00000000   0x01280008:0x00008040
NVRM:     ------------[ end crash report ]------------
NVRM: GPU0 GSP RPC buffer contains function 4108 (UCODE_LIBOS_PRINT) sequence 0 and data 0x0000000000000000 0x0000000000000000.
NVRM: GPU0 RPC history (CPU -> GSP):
NVRM:     entry function                     sequence data0              data1              ts_start           ts_end             duration actively_polling
NVRM:      0    47   UNLOADING_GUEST_DRIVE       6296 0x0000000000000000 0x0000000000000000 0x00065b6266a4c02d 0x0000000000000000          y
NVRM:     -1    76   GSP_RM_CONTROL              6295 0x0000000020800301 0x0000000000000014 0x00065b6266a4beb1 0x00065b6266a4bf2f    126us  
NVRM:     -2    103  GSP_RM_ALLOC                6294 0x000000000000007e 0x0000000000000018 0x00065b6266a4bd91 0x00065b6266a4bea4    275us  
NVRM:     -3    76   GSP_RM_CONTROL              6293 0x00000000a06f0103 0x0000000000000003 0x00065b6266a4bbdb 0x00065b6266a4bd81    422us  
NVRM:     -4    103  GSP_RM_ALLOC                6292 0x000000000000c7b5 0x0000000000000008 0x00065b6266a4b985 0x00065b6266a4bbcd    584us  
NVRM:     -5    103  GSP_RM_ALLOC                6291 0x000000000000c56f 0x0000000000000178 0x00065b6266a4a991 0x00065b6266a4b2aa   2329us  
NVRM:     -6    76   GSP_RM_CONTROL              6290 0x0000000020802a08 0x0000000000000004 0x00065b6266a4a86f 0x00065b6266a4a958    233us  
NVRM:     -7    10   FREE                        6289 0x000000000000000c 0x0000000000000000 0x00065b6266a4a75b 0x00065b6266a4a7f8    157us  
NVRM: GPU0 RPC event history (CPU <- GSP):
NVRM:     entry function                     sequence data0              data1              ts_start           ts_end             duration during_incomplete_rpc
NVRM:      0    4108 UCODE_LIBOS_PRINT              0 0x0000000000000000 0x0000000000000000 0x00065b6266a5426f 0x00065b6266a54270      1us y
NVRM:     -1    4111 PERF_BRIDGELESS_INFO_          0 0x0000000000000000 0x0000000000000000 0x00065b6266a3b29a 0x00065b6266a3b29a           
NVRM:     -2    4099 POST_EVENT                     0 0x00000000000000a2 0x0000000000000000 0x00065b626695c99d 0x00065b626695c9a9     12us  
NVRM:     -3    4099 POST_EVENT                     0 0x00000000000000a2 0x0000000000000000 0x00065b6266867aca 0x00065b6266867ad8     14us  
NVRM:     -4    4099 POST_EVENT                     0 0x00000000000000a2 0x0000000000000000 0x00065b6266772c06 0x00065b6266772c12     12us  
NVRM:     -5    4099 POST_EVENT                     0 0x00000000000000a2 0x0000000000000000 0x00065b626667dd6f 0x00065b626667dd7d     14us  
NVRM:     -6    4099 POST_EVENT                     0 0x00000000000000a2 0x0000000000000000 0x00065b62665887e9 0x00065b62665887f6     13us  
NVRM:     -7    4099 POST_EVENT                     0 0x00000000000000a2 0x0000000000000000 0x00065b626649393c 0x00065b6266493949     13us  
NVRM: krcRcAndNotifyAllChannels_IMPL: RC all user channels for critical error 120.
NVRM: kgspHealthCheck_TU102: **********************************************************************************
NVRM: _issueRpcAndWait: rpcRecvPoll failed with status 0x00000062 for fn 47 sequence 6296!
```
Assertion comes from https://github.com/NVIDIA/open-gpu-kernel-modules/blob/e4a5faa2567f28c8eabe0ebb6422b6d0abcf37eb/src/nvidia/src/kernel/gpu/bus/kern_bus_vbar2.c#L346
Might be related to https://github.com/NVIDIA/open-gpu-kernel-modules/issues/1142#issuecomment-4452087846 but NixOS doesn't use SELinux and I've empty `NVreg_TemporaryFilePath`:
```sh
$ grep TemporaryFilePath /proc/driver/nvidia/params
TemporaryFilePath: ""
```
Update to `615.71.09` fixes this for me.
