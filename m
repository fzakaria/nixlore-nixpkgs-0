From: "vaelendev" <vaelendev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: AMD Radeon RX 6700 GPU timeout and Vulkan ICD discovery failure on NixOS
Date: Fri, 02 Jan 2026 17:44:21 +0000
Message-ID: <475609.c3705898160@nixpkgs.nixlore.dev>
In-Reply-To: <475609@nixpkgs.nixlore.dev>
References: <475609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475609#issuecomment-3705898160
X-GitHub-Login: vaelendev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat got some logs if u wanna take a look (it just TO on minecraft)
vaelen@foxdroid:/home/vaelen ❯ dmesg | grep -i smu
dmesg: read kernel buffer failed: Operation not permitted
vaelen@foxdroid:/home/vaelen ❯ sudo dmesg | grep -i smu
[sudo] password for vaelen:
[    6.955313] amdgpu 0000:0a:00.0: amdgpu: detected ip block number 4 <smu_v11_0_0> (smu)
[    9.257862] amdgpu 0000:0a:00.0: amdgpu: smu driver if version = 0x0000000e, smu fw if version = 0x00000012, smu fw program = 0, version = 0x00413f00 (65.63.0)
[    9.257865] amdgpu 0000:0a:00.0: amdgpu: SMU driver if version not matched
[    9.311179] amdgpu 0000:0a:00.0: amdgpu: SMU is initialized successfully!
vaelen@foxdroid:/home/vaelen ❯ sudo dmesg | grep -i amdgpu
[    6.940142] [drm] amdgpu kernel modesetting enabled.
[    6.951233] amdgpu: Virtual CRAT table created for CPU
[    6.951253] amdgpu: Topology: Add CPU node
[    6.951408] amdgpu 0000:0a:00.0: amdgpu: initializing kernel modesetting (NAVY_FLOUNDER 0x1002:0x73DF 0x1DA2:0xE445 0xDF).
[    6.951423] amdgpu 0000:0a:00.0: amdgpu: register mmio base: 0xFCC00000
[    6.951425] amdgpu 0000:0a:00.0: amdgpu: register mmio size: 1048576
[    6.955304] amdgpu 0000:0a:00.0: amdgpu: detected ip block number 0 <common_v1_0_0> (nv_common)
[    6.955307] amdgpu 0000:0a:00.0: amdgpu: detected ip block number 1 <gmc_v10_0_0> (gmc_v10_0)
[    6.955309] amdgpu 0000:0a:00.0: amdgpu: detected ip block number 2 <ih_v5_0_0> (navi10_ih)
[    6.955311] amdgpu 0000:0a:00.0: amdgpu: detected ip block number 3 <psp_v11_0_0> (psp)
[    6.955313] amdgpu 0000:0a:00.0: amdgpu: detected ip block number 4 <smu_v11_0_0> (smu)
[    6.955315] amdgpu 0000:0a:00.0: amdgpu: detected ip block number 5 <dce_v1_0_0> (dm)
[    6.955317] amdgpu 0000:0a:00.0: amdgpu: detected ip block number 6 <gfx_v10_0_0> (gfx_v10_0)
[    6.955319] amdgpu 0000:0a:00.0: amdgpu: detected ip block number 7 <sdma_v5_2_0> (sdma_v5_2)
[    6.955321] amdgpu 0000:0a:00.0: amdgpu: detected ip block number 8 <vcn_v3_0_0> (vcn_v3_0)
[    6.955323] amdgpu 0000:0a:00.0: amdgpu: detected ip block number 9 <jpeg_v3_0_0> (jpeg_v3_0)
[    6.955338] amdgpu 0000:0a:00.0: No more image in the PCI ROM
[    6.955351] amdgpu 0000:0a:00.0: amdgpu: Fetched VBIOS from ROM BAR
[    6.955353] amdgpu: ATOM BIOS: 113-D5142100-S03
[    6.987631] amdgpu 0000:0a:00.0: vgaarb: deactivate vga console
[    6.987636] amdgpu 0000:0a:00.0: amdgpu: Trusted Memory Zone (TMZ) feature disabled as experimental (default)
[    6.987680] amdgpu 0000:0a:00.0: amdgpu: vm size is 262144 GB, 4 levels, block size is 9-bit, fragment size is 9-bit
[    6.987691] amdgpu 0000:0a:00.0: amdgpu: VRAM: 10224M 0x0000008000000000 - 0x000000827EFFFFFF (10224M used)
[    6.987695] amdgpu 0000:0a:00.0: amdgpu: GART: 512M 0x0000000000000000 - 0x000000001FFFFFFF
[    6.987827] amdgpu 0000:0a:00.0: amdgpu: amdgpu: 10224M of VRAM memory ready
[    6.987831] amdgpu 0000:0a:00.0: amdgpu: amdgpu: 7946M of GTT memory ready.
[    9.072737] amdgpu 0000:0a:00.0: amdgpu: STB initialized to 2048 entries
[    9.072975] amdgpu 0000:0a:00.0: amdgpu: [drm] Loading DMUB firmware via PSP: version=0x02020021
[    9.073472] amdgpu 0000:0a:00.0: amdgpu: [VCN instance 0] Found VCN firmware Version ENC: 1.33 DEC: 4 VEP: 0 Revision: 14
[    9.137243] amdgpu 0000:0a:00.0: amdgpu: reserve 0xa00000 from 0x827d000000 for PSP TMR
[    9.243029] amdgpu 0000:0a:00.0: amdgpu: RAS: optional ras ta ucode is not available
[    9.257840] amdgpu 0000:0a:00.0: amdgpu: SECUREDISPLAY: optional securedisplay ta ucode is not available
[    9.257862] amdgpu 0000:0a:00.0: amdgpu: smu driver if version = 0x0000000e, smu fw if version = 0x00000012, smu fw program = 0, version = 0x00413f00 (65.63.0)
[    9.257865] amdgpu 0000:0a:00.0: amdgpu: SMU driver if version not matched
[    9.257894] amdgpu 0000:0a:00.0: amdgpu: use vbios provided pptable
[    9.311179] amdgpu 0000:0a:00.0: amdgpu: SMU is initialized successfully!
[    9.311707] amdgpu 0000:0a:00.0: amdgpu: [drm] Display Core v3.2.351 initialized on DCN 3.0
[    9.311710] amdgpu 0000:0a:00.0: amdgpu: [drm] DP-HDMI FRL PCON supported
[    9.313070] amdgpu 0000:0a:00.0: amdgpu: [drm] DMUB hardware initialized: version=0x02020021
[    9.317870] snd_hda_intel 0000:0a:00.1: bound 0000:0a:00.0 (ops amdgpu_dm_audio_component_bind_ops [amdgpu])
[    9.357123] amdgpu 0000:0a:00.0: amdgpu: kiq ring mec 2 pipe 1 q 0
[    9.405138] amdgpu: HMM registered 10224MB device memory
[    9.406227] kfd kfd: amdgpu: Allocated 3969056 bytes on gart
[    9.406243] kfd kfd: amdgpu: Total number of KFD nodes to be created: 1
[    9.406418] amdgpu: Virtual CRAT table created for GPU
[    9.406654] amdgpu: Topology: Add dGPU node [0x73df:0x1002]
[    9.406656] kfd kfd: amdgpu: added device 1002:73df
[    9.406677] amdgpu 0000:0a:00.0: amdgpu: SE 2, SH per SE 2, CU per SH 10, active_cu_number 36
[    9.406681] amdgpu 0000:0a:00.0: amdgpu: ring gfx_0.0.0 uses VM inv eng 0 on hub 0
[    9.406682] amdgpu 0000:0a:00.0: amdgpu: ring gfx_0.1.0 uses VM inv eng 1 on hub 0
[    9.406684] amdgpu 0000:0a:00.0: amdgpu: ring comp_1.0.0 uses VM inv eng 4 on hub 0
[    9.406685] amdgpu 0000:0a:00.0: amdgpu: ring comp_1.1.0 uses VM inv eng 5 on hub 0
[    9.406687] amdgpu 0000:0a:00.0: amdgpu: ring comp_1.2.0 uses VM inv eng 6 on hub 0
[    9.406688] amdgpu 0000:0a:00.0: amdgpu: ring comp_1.3.0 uses VM inv eng 7 on hub 0
[    9.406690] amdgpu 0000:0a:00.0: amdgpu: ring comp_1.0.1 uses VM inv eng 8 on hub 0
[    9.406691] amdgpu 0000:0a:00.0: amdgpu: ring comp_1.1.1 uses VM inv eng 9 on hub 0
[    9.406693] amdgpu 0000:0a:00.0: amdgpu: ring comp_1.2.1 uses VM inv eng 10 on hub 0
[    9.406694] amdgpu 0000:0a:00.0: amdgpu: ring comp_1.3.1 uses VM inv eng 11 on hub 0
[    9.406695] amdgpu 0000:0a:00.0: amdgpu: ring kiq_0.2.1.0 uses VM inv eng 12 on hub 0
[    9.406697] amdgpu 0000:0a:00.0: amdgpu: ring sdma0 uses VM inv eng 13 on hub 0
[    9.406698] amdgpu 0000:0a:00.0: amdgpu: ring sdma1 uses VM inv eng 14 on hub 0
[    9.406700] amdgpu 0000:0a:00.0: amdgpu: ring vcn_dec_0 uses VM inv eng 0 on hub 8
[    9.406701] amdgpu 0000:0a:00.0: amdgpu: ring vcn_enc_0.0 uses VM inv eng 1 on hub 8
[    9.406703] amdgpu 0000:0a:00.0: amdgpu: ring vcn_enc_0.1 uses VM inv eng 4 on hub 8
[    9.406704] amdgpu 0000:0a:00.0: amdgpu: ring jpeg_dec uses VM inv eng 5 on hub 8
[    9.409382] amdgpu 0000:0a:00.0: amdgpu: Using BACO for runtime pm
[    9.410064] amdgpu 0000:0a:00.0: [drm] Registered 6 planes with drm panic
[    9.410066] [drm] Initialized amdgpu 3.64.0 for 0000:0a:00.0 on minor 1
[    9.415551] fbcon: amdgpudrmfb (fb0) is primary device
[    9.502318] amdgpu 0000:0a:00.0: [drm] fb0: amdgpudrmfb frame buffer device
vaelen@foxdroid:/home/vaelen ❯
