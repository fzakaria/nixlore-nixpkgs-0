From: "cdrfun" <cdrfun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.3.3 -> 6.4.3
Date: Tue, 12 Aug 2025 07:21:44 +0000
Message-ID: <427944.c3178029532@nixpkgs.nixlore.dev>
In-Reply-To: <427944@nixpkgs.nixlore.dev>
References: <427944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427944#issuecomment-3178029532
X-GitHub-Login: cdrfun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, NixOS noob here. I've got a [GMKtec EVO-X2](https://strixhalo-homelab.d7.wtf/Hardware/PCs/GMKtec-EVO-X2) 128GB to test.

Yesterday I tried adding the PR to my system using overlays.

Configuration and error
`flake.nix` snippet:
```
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.05";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
    rocm64 = {
      url = "github:LunNova/nixpkgs/lunnova/rocm-6.4.x";
      flake = false;
    };
    disko.url = "github:nix-community/disko";
  };

  outputs =
    {
      self,
      nixpkgs,
      disko,
      nixpkgs-unstable,
      rocm64,
    }:
    {
      nixosConfigurations = {
        evo-x2 = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          specialArgs = {
            # Mache den unstable-Input für die configuration.nix verfügbar
            nixpkgs-unstable = import nixpkgs-unstable {
              system = "x86_64-linux";
              config.allowUnfree = true; # Optional
            };
            rocm64 = import rocm64 {
              system = "x86_64-linux";
              config.allowUnfree = true;
            };
          };
          modules = [
            disko.nixosModules.disko
            ./default.nix
            ./hosts/evo-x2/configuration.nix
          ];
        };

        [...]
    };
}
```
`configuration.nix` snippet:
```
[...]
  boot.kernelPackages = pkgs.linuxPackages_6_16;
  hardware.graphics.enable = true;
  hardware.graphics.enable32Bit = true;
  hardware.graphics.extraPackages = [
    nixpkgs-unstable.amdvlk
  ];
  nixpkgs.overlays = [
    (final: prev: {
      # Unstable
      nvtopPackages.full = nixpkgs-unstable.nvtopPackages.full;
      mesa = nixpkgs-unstable.mesa;
      vulkan-tools = nixpkgs-unstable.vulkan-tools;
      amdvlk = nixpkgs-unstable.amdvlk;
      # rocm64
      rocmPackages = rocm64.rocmPackages;
      btop-rocm = rocm64.btop-rocm;
      ollama-rocm = rocm64.ollama-rocm;
    })
  ];

  environment.systemPackages = with pkgs; [
    nvtopPackages.full
    mesa.opencl
    vulkan-tools
    btop-rocm
    ollama-rocm
  ];
```
Error when building (from a remote wsl nixos using `nix run --target-host`)
```
error: builder for '/nix/store/7a1nvafyhaiwni9r959jwv124vh7nrfa-hipblaslt-6.4.2-unstable-20250422.drv' failed with exit code 2;
       last 25 log lines:
       >       |                                ^
       > /build/source/next-cmake/clients/../../clients/include/testing_matmul.hpp:435:32: note: use function 'std::abs' instead
       >   435 |                              : fabs(static_cast<Tc>(in_Tact_act));
       >       |                                ^~~~
       >       |                                std::abs
       > 27 warnings generated when compiling for host.
       > Job completed: CMakeFiles/hipblaslt-bench-groupedgemm-fixed-mk.dir/build/source/clients/benchmarks/client_groupedgemm_fixed_mk.cpp.o
       > [ 99%] Linking CXX executable hipblaslt-bench-groupedgemm-fixed-mk
       > cd /build/source/build/clients && /nix/store/a3w3ka2d796ghlhf31il839c0658m5ih-cmake-3.31.7/bin/cmake -E cmake_link_script CMakeFiles/hipblaslt-bench-groupedgemm-fixed-mk.dir/link.txt --verbose=1
       > /nix/store/w3l3lrk7z5ppl6nn1vkpixnq0xsjxdjf-clr-6.4.2/bin/amdclang++ -O3 -I/nix/store/msg167laifczrq5jdv757wknry0ml0pp-msgpack-3.3.0/include -I/nix/store/77vps4a5q7ny4jbpzjmwc63g77s4rpvd-libdrm-2.4.124-dev/include -I/nix/store/xf58x50ykr8fnbdrxzx339zl1z3i4452-openmp-19.0.0-rocm-6.4.2-dev/include -O3 -DNDEBUG -Wl,--as-needed -L/nix/store/sfdmcy1mbdlyr6w1lffzs2w0bfqx8nvh-openmp-19.0.0-rocm-6.4.2/lib -lomp -Xlinker --dependency-file=CMakeFiles/hipblaslt-bench-groupedgemm-fixed-mk.dir/link.d "CMakeFiles/hipblaslt-bench-groupedgemm-fixed-mk.dir/build/source/clients/benchmarks/client_groupedgemm_fixed_mk.cpp.o" -o hipblaslt-bench-groupedgemm-fixed-mk  -Wl,-rpath,/nix/store/w3l3lrk7z5ppl6nn1vkpixnq0xsjxdjf-clr-6.4.2/lib:/nix/store/850m8d61p13z7dwm113qas63lwmaa65m-liblapack-3.12.1/lib:/nix/store/8fdr82ll71cv28h523skh1qdalhibjy0-amd-blis-5.1/lib:/build/source/build/host-library:/nix/store/msg167laifczrq5jdv757wknry0ml0pp-msgpack-3.3.0/lib:/nix/store/lr4dmj6b04b1plxyikm6fyg2bs7wgv2r-rocm-smi-6.4.2/lib::::::::::: libhipblaslt-clients-common.a /nix/store/w3l3lrk7z5ppl6nn1vkpixnq0xsjxdjf-clr-6.4.2/lib/libamdhip64.so.6.4.43484 --hip-link --offload-arch=gfx908 --offload-arch=gfx90a --offload-arch=gfx942 /nix/store/vs6rwlbxr40f2jqx96qyp5r3dlbbdk02-rocmcxx/lib/clang/19/lib/linux/libclang_rt.builtins-x86_64.a /nix/store/8fdr82ll71cv28h523skh1qdalhibjy0-amd-blis-5.1/lib/libblis-mt.so ../host-library/libhipblaslt.so.1.0.60402 /nix/store/850m8d61p13z7dwm113qas63lwmaa65m-liblapack-3.12.1/lib/liblapack.so /nix/store/8fdr82ll71cv28h523skh1qdalhibjy0-amd-blis-5.1/lib/libblas.so /nix/store/850m8d61p13z7dwm113qas63lwmaa65m-liblapack-3.12.1/lib/libcblas.so.3.12.0 /nix/store/850m8d61p13z7dwm113qas63lwmaa65m-liblapack-3.12.1/lib/libblas.so.3.12.0 /nix/store/lr4dmj6b04b1plxyikm6fyg2bs7wgv2r-rocm-smi-6.4.2/lib/librocm_smi64.so.1.0 -Wl,-rpath-link,/nix/store/msg167laifczrq5jdv757wknry0ml0pp-msgpack-3.3.0/lib
       > make[2]: Leaving directory '/build/source/build'
       > [ 99%] Built target hipblaslt-bench-groupedgemm-fixed-mk
       > 64 warnings generated when compiling for host.
       > Job completed: CMakeFiles/hipblaslt-bench.dir/build/source/clients/benchmarks/client.cpp.o
       > [100%] Linking CXX executable hipblaslt-bench
       > cd /build/source/build/clients && /nix/store/a3w3ka2d796ghlhf31il839c0658m5ih-cmake-3.31.7/bin/cmake -E cmake_link_script CMakeFiles/hipblaslt-bench.dir/link.txt --verbose=1
       > /nix/store/w3l3lrk7z5ppl6nn1vkpixnq0xsjxdjf-clr-6.4.2/bin/amdclang++ -O3 -I/nix/store/msg167laifczrq5jdv757wknry0ml0pp-msgpack-3.3.0/include -I/nix/store/77vps4a5q7ny4jbpzjmwc63g77s4rpvd-libdrm-2.4.124-dev/include -I/nix/store/xf58x50ykr8fnbdrxzx339zl1z3i4452-openmp-19.0.0-rocm-6.4.2-dev/include -O3 -DNDEBUG -Wl,--as-needed -L/nix/store/sfdmcy1mbdlyr6w1lffzs2w0bfqx8nvh-openmp-19.0.0-rocm-6.4.2/lib -lomp -Xlinker --dependency-file=CMakeFiles/hipblaslt-bench.dir/link.d "CMakeFiles/hipblaslt-bench.dir/build/source/clients/benchmarks/client.cpp.o" -o hipblaslt-bench  -Wl,-rpath,/nix/store/w3l3lrk7z5ppl6nn1vkpixnq0xsjxdjf-clr-6.4.2/lib:/nix/store/850m8d61p13z7dwm113qas63lwmaa65m-liblapack-3.12.1/lib:/nix/store/8fdr82ll71cv28h523skh1qdalhibjy0-amd-blis-5.1/lib:/build/source/build/host-library:/nix/store/msg167laifczrq5jdv757wknry0ml0pp-msgpack-3.3.0/lib:/nix/store/lr4dmj6b04b1plxyikm6fyg2bs7wgv2r-rocm-smi-6.4.2/lib::::::::::: libhipblaslt-clients-common.a /nix/store/w3l3lrk7z5ppl6nn1vkpixnq0xsjxdjf-clr-6.4.2/lib/libamdhip64.so.6.4.43484 --hip-link --offload-arch=gfx908 --offload-arch=gfx90a --offload-arch=gfx942 /nix/store/vs6rwlbxr40f2jqx96qyp5r3dlbbdk02-rocmcxx/lib/clang/19/lib/linux/libclang_rt.builtins-x86_64.a /nix/store/8fdr82ll71cv28h523skh1qdalhibjy0-amd-blis-5.1/lib/libblis-mt.so ../host-library/libhipblaslt.so.1.0.60402 /nix/store/850m8d61p13z7dwm113qas63lwmaa65m-liblapack-3.12.1/lib/liblapack.so /nix/store/8fdr82ll71cv28h523skh1qdalhibjy0-amd-blis-5.1/lib/libblas.so /nix/store/850m8d61p13z7dwm113qas63lwmaa65m-liblapack-3.12.1/lib/libcblas.so.3.12.0 /nix/store/850m8d61p13z7dwm113qas63lwmaa65m-liblapack-3.12.1/lib/libblas.so.3.12.0 /nix/store/lr4dmj6b04b1plxyikm6fyg2bs7wgv2r-rocm-smi-6.4.2/lib/librocm_smi64.so.1.0 /nix/store/yy0vmgnlqz6m64lyqsgg36wkxmd2baz4-gcc-prefix/x86_64-unknown-linux-gnu/lib/libpthread.so -Wl,-rpath-link,/nix/store/msg167laifczrq5jdv757wknry0ml0pp-msgpack-3.3.0/lib
       > make[2]: Leaving directory '/build/source/build'
       > [100%] Built target hipblaslt-bench
       > Subprocess killed
       > make[2]: *** [device-library/CMakeFiles/tensilelite-device-libraries.dir/build.make:76: device-library/Tensile.stamp] Error 1
       > make[2]: Leaving directory '/build/source/build'
       > make[1]: *** [CMakeFiles/Makefile2:841: device-library/CMakeFiles/tensilelite-device-libraries.dir/all] Error 2
       > make[1]: Leaving directory '/build/source/build'
       > make: *** [Makefile:159: all] Error 2
       For full logs, run 'nix log /nix/store/7a1nvafyhaiwni9r959jwv124vh7nrfa-hipblaslt-6.4.2-unstable-20250422.drv'.
error: 1 dependencies of derivation '/nix/store/p3ybknjrpv2ywc2agmdsgfbk4krsyyy3-rocblas-6.4.2.drv' failed to build
error (ignored): error: cannot unlink '"/tmp/nix-build-rocsparse-6.4.2.drv-0/build"': Directory not empty
error: 1 dependencies of derivation '/nix/store/hrbq2bxf9jwlg1dk36vm7r6z7zf66ild-ollama-0.11.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/75q0wh3xx4r5p4g1q6c2knn2w914k878-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ws86lpcgx7g3cipl9m9c45wxr828i40h-nixos-system-evo-x2-25.05.20250808.fc756aa.drv' failed to build
```
I'd be glad to help and test.

Edit:
After building on the host directly, the build seems to be successful. I've added `rocminfo` and this is the output:

rocminfo Output
```
ROCk module is loaded
=====================
HSA System Attributes
=====================
Runtime Version:         1.1
Runtime Ext Version:     1.7
System Timestamp Freq.:  1000.000000MHz
Sig. Max Wait Duration:  18446744073709551615 (0xFFFFFFFFFFFFFFFF) (timestamp count)
Machine Model:           LARGE
System Endianness:       LITTLE
Mwaitx:                  DISABLED
XNACK enabled:           NO
DMAbuf Support:          YES
VMM Support:             YES

==========
HSA Agents
==========
*******
Agent 1
*******
  Name:                    AMD RYZEN AI MAX+ 395 w/ Radeon 8060S
  Uuid:                    CPU-XX
  Marketing Name:          AMD RYZEN AI MAX+ 395 w/ Radeon 8060S
  Vendor Name:             CPU
  Feature:                 None specified
  Profile:                 FULL_PROFILE
  Float Round Mode:        NEAR
  Max Queue Number:        0(0x0)
  Queue Min Size:          0(0x0)
  Queue Max Size:          0(0x0)
  Queue Type:              MULTI
  Node:                    0
  Device Type:             CPU
  Cache Info:
    L1:                      49152(0xc000) KB
  Chip ID:                 0(0x0)
  ASIC Revision:           0(0x0)
  Cacheline Size:          64(0x40)
  Max Clock Freq. (MHz):   5187
  BDFID:                   0
  Internal Node ID:        0
  Compute Unit:            32
  SIMDs per CU:            0
  Shader Engines:          0
  Shader Arrs. per Eng.:   0
  WatchPts on Addr. Ranges:1
  Memory Properties:
  Features:                None
  Pool Info:
    Pool 1
      Segment:                 GLOBAL; FLAGS: FINE GRAINED
      Size:                    65468624(0x3e6f8d0) KB
      Allocatable:             TRUE
      Alloc Granule:           4KB
      Alloc Recommended Granule:4KB
      Alloc Alignment:         4KB
      Accessible by all:       TRUE
    Pool 2
      Segment:                 GLOBAL; FLAGS: EXTENDED FINE GRAINED
      Size:                    65468624(0x3e6f8d0) KB
      Allocatable:             TRUE
      Alloc Granule:           4KB
      Alloc Recommended Granule:4KB
      Alloc Alignment:         4KB
      Accessible by all:       TRUE
    Pool 3
      Segment:                 GLOBAL; FLAGS: KERNARG, FINE GRAINED
      Size:                    65468624(0x3e6f8d0) KB
      Allocatable:             TRUE
      Alloc Granule:           4KB
      Alloc Recommended Granule:4KB
      Alloc Alignment:         4KB
      Accessible by all:       TRUE
    Pool 4
      Segment:                 GLOBAL; FLAGS: COARSE GRAINED
      Size:                    65468624(0x3e6f8d0) KB
      Allocatable:             TRUE
      Alloc Granule:           4KB
      Alloc Recommended Granule:4KB
      Alloc Alignment:         4KB
      Accessible by all:       TRUE
  ISA Info:
*******
Agent 2
*******
  Name:                    gfx1151
  Uuid:                    GPU-XX
  Marketing Name:          AMD Radeon Graphics
  Vendor Name:             AMD
  Feature:                 KERNEL_DISPATCH
  Profile:                 BASE_PROFILE
  Float Round Mode:        NEAR
  Max Queue Number:        128(0x80)
  Queue Min Size:          64(0x40)
  Queue Max Size:          131072(0x20000)
  Queue Type:              MULTI
  Node:                    1
  Device Type:             GPU
  Cache Info:
    L1:                      32(0x20) KB
    L2:                      2048(0x800) KB
    L3:                      32768(0x8000) KB
  Chip ID:                 5510(0x1586)
  ASIC Revision:           0(0x0)
  Cacheline Size:          128(0x80)
  Max Clock Freq. (MHz):   2900
  BDFID:                   50176
  Internal Node ID:        1
  Compute Unit:            40
  SIMDs per CU:            2
  Shader Engines:          2
  Shader Arrs. per Eng.:   2
  WatchPts on Addr. Ranges:4
  Coherent Host Access:    FALSE
  Memory Properties:       APU
  Features:                KERNEL_DISPATCH
  Fast F16 Operation:      TRUE
  Wavefront Size:          32(0x20)
  Workgroup Max Size:      1024(0x400)
  Workgroup Max Size per Dimension:
    x                        1024(0x400)
    y                        1024(0x400)
    z                        1024(0x400)
  Max Waves Per CU:        32(0x20)
  Max Work-item Per CU:    1024(0x400)
  Grid Max Size:           4294967295(0xffffffff)
  Grid Max Size per Dimension:
    x                        4294967295(0xffffffff)
    y                        4294967295(0xffffffff)
    z                        4294967295(0xffffffff)
  Max fbarriers/Workgrp:   32
  Packet Processor uCode:: 31
  SDMA engine uCode::      14
  IOMMU Support::          None
  Pool Info:
    Pool 1
      Segment:                 GLOBAL; FLAGS: COARSE GRAINED
      Size:                    67108864(0x4000000) KB
      Allocatable:             TRUE
      Alloc Granule:           4KB
      Alloc Recommended Granule:2048KB
      Alloc Alignment:         4KB
      Accessible by all:       FALSE
    Pool 2
      Segment:                 GLOBAL; FLAGS: EXTENDED FINE GRAINED
      Size:                    67108864(0x4000000) KB
      Allocatable:             TRUE
      Alloc Granule:           4KB
      Alloc Recommended Granule:2048KB
      Alloc Alignment:         4KB
      Accessible by all:       FALSE
    Pool 3
      Segment:                 GROUP
      Size:                    64(0x40) KB
      Allocatable:             FALSE
      Alloc Granule:           0KB
      Alloc Recommended Granule:0KB
      Alloc Alignment:         0KB
      Accessible by all:       FALSE
  ISA Info:
    ISA 1
      Name:                    amdgcn-amd-amdhsa--gfx1151
      Machine Models:          HSA_MACHINE_MODEL_LARGE
      Profiles:                HSA_PROFILE_BASE
      Default Rounding Mode:   NEAR
      Default Rounding Mode:   NEAR
      Fast f16:                TRUE
      Workgroup Max Size:      1024(0x400)
      Workgroup Max Size per Dimension:
        x                        1024(0x400)
        y                        1024(0x400)
        z                        1024(0x400)
      Grid Max Size:           4294967295(0xffffffff)
      Grid Max Size per Dimension:
        x                        4294967295(0xffffffff)
        y                        4294967295(0xffffffff)
        z                        4294967295(0xffffffff)
      FBarrier Max Size:       32
    ISA 2
      Name:                    amdgcn-amd-amdhsa--gfx11-generic
      Machine Models:          HSA_MACHINE_MODEL_LARGE
      Profiles:                HSA_PROFILE_BASE
      Default Rounding Mode:   NEAR
      Default Rounding Mode:   NEAR
      Fast f16:                TRUE
      Workgroup Max Size:      1024(0x400)
      Workgroup Max Size per Dimension:
        x                        1024(0x400)
        y                        1024(0x400)
        z                        1024(0x400)
      Grid Max Size:           4294967295(0xffffffff)
      Grid Max Size per Dimension:
        x                        4294967295(0xffffffff)
        y                        4294967295(0xffffffff)
        z                        4294967295(0xffffffff)
      FBarrier Max Size:       32
*******
Agent 3
*******
  Name:                    aie2
  Uuid:                    AIE-XX
  Marketing Name:          AIE-ML
  Vendor Name:             AMD
  Feature:                 AGENT_DISPATCH
  Profile:                 BASE_PROFILE
  Float Round Mode:        NEAR
  Max Queue Number:        1(0x1)
  Queue Min Size:          64(0x40)
  Queue Max Size:          64(0x40)
  Queue Type:              SINGLE
  Node:                    0
  Device Type:             DSP
  Cache Info:
    L2:                      2048(0x800) KB
    L3:                      32768(0x8000) KB
  Chip ID:                 0(0x0)
  ASIC Revision:           0(0x0)
  Cacheline Size:          0(0x0)
  Max Clock Freq. (MHz):   0
  BDFID:                   0
  Internal Node ID:        0
  Compute Unit:            0
  SIMDs per CU:            0
  Shader Engines:          0
  Shader Arrs. per Eng.:   0
  WatchPts on Addr. Ranges:0
  Memory Properties:
  Features:                AGENT_DISPATCH
  Pool Info:
    Pool 1
      Segment:                 GLOBAL; FLAGS: KERNARG, COARSE GRAINED
      Size:                    65468624(0x3e6f8d0) KB
      Allocatable:             TRUE
      Alloc Granule:           4KB
      Alloc Recommended Granule:4KB
      Alloc Alignment:         4KB
      Accessible by all:       TRUE
    Pool 2
      Segment:                 GLOBAL; FLAGS: COARSE GRAINED
      Size:                    65536(0x10000) KB
      Allocatable:             TRUE
      Alloc Granule:           4KB
      Alloc Recommended Granule:0KB
      Alloc Alignment:         4KB
      Accessible by all:       TRUE
    Pool 3
      Segment:                 GLOBAL; FLAGS: COARSE GRAINED
      Size:                    65468624(0x3e6f8d0) KB
      Allocatable:             TRUE
      Alloc Granule:           4KB
      Alloc Recommended Granule:4KB
      Alloc Alignment:         4KB
      Accessible by all:       TRUE
  ISA Info:
*** Done ***
```
