From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Boot stuck due to AMDGPU memory leak after NixOS bump
Date: Mon, 17 Nov 2025 09:18:32 +0000
Message-ID: <462516.c3540731887@nixpkgs.nixlore.dev>
In-Reply-To: <462516@nixpkgs.nixlore.dev>
References: <462516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462516#issuecomment-3540731887
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without setting `boot.kernelPackages` at all (i.e. with the 6.12 kernel), the issues doesn't occur.

EDIT: After a while, I randomly ran into this crash with the 6.12 kernel:
```
Nov 17 10:38:59 bastion kernel: amdgpu 0000:6b:00.0: amdgpu: [gfxhub] page fault (src_id:0 ring:24 vmid:7 pasid:32773)
Nov 17 10:38:59 bastion kernel: amdgpu 0000:6b:00.0: amdgpu:  in process chrome pid 4581 thread chrome:cs0 pid 4613
Nov 17 10:38:59 bastion kernel: amdgpu 0000:6b:00.0: amdgpu:   in page starting at address 0x000000003d800000 from client 0x1b (UTCL2)
Nov 17 10:38:59 bastion kernel: amdgpu 0000:6b:00.0: amdgpu: GCVM_L2_PROTECTION_FAULT_STATUS:0x00701430
Nov 17 10:38:59 bastion kernel: amdgpu 0000:6b:00.0: amdgpu:          Faulty UTCL2 client ID: SQC (data) (0xa)
Nov 17 10:38:59 bastion kernel: amdgpu 0000:6b:00.0: amdgpu:          MORE_FAULTS: 0x0
Nov 17 10:38:59 bastion kernel: amdgpu 0000:6b:00.0: amdgpu:          WALKER_ERROR: 0x0
Nov 17 10:38:59 bastion kernel: amdgpu 0000:6b:00.0: amdgpu:          PERMISSION_FAULTS: 0x3
Nov 17 10:38:59 bastion kernel: amdgpu 0000:6b:00.0: amdgpu:          MAPPING_ERROR: 0x0
Nov 17 10:38:59 bastion kernel: amdgpu 0000:6b:00.0: amdgpu:          RW: 0x0
Nov 17 10:39:09 bastion kernel: amdgpu 0000:6b:00.0: amdgpu: Dumping IP State
Nov 17 10:39:09 bastion kernel: amdgpu 0000:6b:00.0: amdgpu: Dumping IP State Completed
Nov 17 10:39:09 bastion kernel: amdgpu 0000:6b:00.0: amdgpu: ring gfx_0.0.0 timeout, but soft recovered
Nov 17 10:39:09 bastion kernel: amdgpu 0000:6b:00.0: amdgpu: Dumping IP State
Nov 17 10:39:09 bastion kernel: amdgpu 0000:6b:00.0: amdgpu: Dumping IP State Completed
Nov 17 10:39:09 bastion kernel: amdgpu 0000:6b:00.0: amdgpu: ring gfx_0.1.0 timeout, but soft recovered
```
