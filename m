From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hyperv-guest: add GPU-PV (dxgkrnl) support
Date: Fri, 03 Apr 2026 18:20:47 +0000
Message-ID: <502687.c4184633031@nixpkgs.nixlore.dev>
In-Reply-To: <502687@nixpkgs.nixlore.dev>
References: <502687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502687#issuecomment-4184633031
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been trying to test this, but all I'm getting is:
```
; python3 -c "import ctypes; c=ctypes.CDLL('libcuda.so'); print('cuInit:', c.cuInit(0))"
cuInit: 100
```
`dmesg | grep dxg` (vm):
```
[    8.165310] hv_vmbus: registering driver dxgkrnl
[    8.326046] misc dxg: dxgk: dxgglobal_getiospace: Unable to allocate mmio memory: -6
[    8.326065] misc dxg: dxgk: dxgglobal_init_global_channel: getiospace failed: -6
```
`Get-VMGpuPartitionAdapter` (host):
```
InstancePath                  : \\?\PCI#VEN_10DE&DEV_2705&SUBSYS_10DE1771&REV_A1#4&1a7bcd85&0&0008#{064092b3-625e-43bf-
                                9eb5-dc845897dd59}\GPUPARAV
SupportsOutgoingLiveMigration : False
CurrentPartitionVRAM          : 1000000000
MinPartitionVRAM              : 1
MaxPartitionVRAM              : 1000000000
OptimalPartitionVRAM          : 1000000000
CurrentPartitionEncode        : 1000000000
MinPartitionEncode            : 0
MaxPartitionEncode            : 1000000000
OptimalPartitionEncode        : 1000000000
CurrentPartitionDecode        : 1000000000
MinPartitionDecode            : 0
MaxPartitionDecode            : 1000000000
OptimalPartitionDecode        : 1000000000
CurrentPartitionCompute       : 0
MinPartitionCompute           : 0
MaxPartitionCompute           : 1000000000
OptimalPartitionCompute       : 1000000000
PartitionId                   : 0
PartitionVfLuid               : 0197580718
/* ... */
```
Files (vm):
```
; tree /usr/lib/wsl
/usr/lib/wsl
├── drivers
│   └── nv_dispi.inf_amd64_e980fd2c7c4fce8e
│       ├── libcudadebugger.so.1
│       ├── libcuda_loader.so
│       ├── libcuda.so.1.1
│       ├── libnvcuvid.so.1
│       ├── libnvdxdlkernels.so
│       ├── libnvdxgdmal.so.1
│       ├── libnvidia-encode.so.1
│       ├── libnvidia-gpucomp.so
│       ├── libnvidia-ml_loader.so
│       ├── libnvidia-ml.so.1
│       ├── libnvidia-ngx.so.1
│       ├── libnvidia-nvvm70.so.4
│       ├── libnvidia-nvvm.so.4
│       ├── libnvidia-opticalflow.so.1
│       ├── libnvidia-ptxjitcompiler.so.1
│       ├── libnvidia-tileiras.so
│       ├── libnvoptix_loader.so.1
│       ├── libnvvamanager.so.1
│       ├── libnvwgf2umx.so
│       ├── nvcoproc.bin
│       ├── nvcubins.bin
│       ├── nvdrsdb.bin
│       └── nvoptix.bin
└── lib
    ├── libcudadebugger.so.1
    ├── libcuda.so -> libcuda.so.1
    ├── libcuda.so.1 -> libcuda.so.1.1
    ├── libcuda.so.1.1
    ├── libd3d12core.so
    ├── libD3D12Core.so -> libd3d12core.so
    ├── libd3d12.so
    ├── libdxcore.so
    ├── libnvcuvid.so
    ├── libnvcuvid.so.1
    ├── libnvdxdlkernels.so
    ├── libnvidia-encode.so
    ├── libnvidia-encode.so.1
    ├── libnvidia-gpucomp.so
    ├── libnvidia-ml.so.1
    ├── libnvidia-ngx.so.1
    ├── libnvidia-opticalflow.so
    ├── libnvidia-opticalflow.so.1
    ├── libnvoptix.so.1
    ├── libnvwgf2umx.so
    ├── nvidia-ngx-updater
    └── nvidia-smi
```
GPU works otherwise perfectly fine in a normal WSL2 container.
