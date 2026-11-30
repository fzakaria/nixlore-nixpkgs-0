From: "TheToddLuci0" <TheToddLuci0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hashcat: 7.1.2 -> 8.0.0
Date: Mon, 30 Nov 2026 22:55:36 +0000
Message-ID: <581113.c7294486135@nixpkgs.nixlore.dev>
In-Reply-To: <581113@nixpkgs.nixlore.dev>
References: <581113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581113#issuecomment-7294486135
X-GitHub-Login: TheToddLuci0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Runs on an nvidia card fine with opencl, but isn't picking up cuda.
```
./results/hashcat-x86_64-linux/bin/hashcat -m 100 -b
hashcat (8.0.0) starting in benchmark mode

Benchmarking always uses hand-optimized kernel code.
You can use it in your cracking session by setting the -O option.
Note: Using optimized kernel code limits the maximum supported password length.

Successfully initialized the NVIDIA main driver CUDA runtime library.

Failed to initialize NVIDIA RTC library.

* Device #1: CUDA SDK Toolkit not installed or incorrectly installed.
             CUDA SDK Toolkit required for proper device support and utilization.
             For more information, see: https://hashcat.net/faq/wrongdriver
             Falling back to OpenCL runtime.

OpenCL API (OpenCL 3.0 CUDA 13.5.49) - Platform #1 [NVIDIA Corporation]
=======================================================================
* Device #01: NVIDIA GeForce RTX 3080 Ti, 10752/11928 MB (2982 MB allocatable), 80MCU

Benchmark relevant options:
===========================
* --backend-devices-virtmulti=1
* --backend-devices-virthost=1
* --optimized-kernel-enable

------------------------------------------
* Hash-Mode 100 (SHA1) [Kernel: optimized]
------------------------------------------

Speed.#01........: 21156.0 MH/s (95.96ms) @ Accel:390 Loops:1024 Thr:64 Vec:1

Started: Mon Nov 30 16:21:09 2026
Stopped: Mon Nov 30 16:21:15 2026
```
hashcat 7 from unstable, in systemPackages as `(pkgs.hashcat.override {config.cudaSupport = true; rocmSupport=false;})`
```
hashcat -I
hashcat (7.1.2) starting in backend information mode

CUDA Info:
==========

CUDA.Version.: 13.5

Backend Device ID #01 (Alias: #02)
  Name...........: NVIDIA GeForce RTX 3080 Ti
  Processor(s)...: 80
  Preferred.Thrd.: 32
  Clock..........: 1800
  Memory.Total...: 11928 MB
  Memory.Free....: 10694 MB
  Memory.Unified.: 0
  Local.Memory...: 99 KB
  PCI.Addr.BDFe..: 0000:01:00.0

OpenCL Info:
============

OpenCL Platform ID #1
  Vendor..: NVIDIA Corporation
  Name....: NVIDIA CUDA
  Version.: OpenCL 3.0 CUDA 13.5.49

  Backend Device ID #02 (Alias: #01)
    Type...........: GPU
    Vendor.ID......: 32
    Vendor.........: NVIDIA Corporation
    Name...........: NVIDIA GeForce RTX 3080 Ti
    Version........: OpenCL 3.0 CUDA
    Processor(s)...: 80
    Preferred.Thrd.: 32
    Clock..........: 1800
    Memory.Total...: 11928 MB (limited to 2982 MB allocatable in one block)
    Memory.Free....: 10694 MB
    Memory.Unified.: 0
    Local.Memory...: 48 KB
    OpenCL.Version.: OpenCL C 1.2 
    Driver.Version.: 620.73.04
    PCI.Addr.BDF...: 01:00.0
```
Hashcat 8 (this pr). Built with `nixpkgs-review pr 581113 --extra-nixpkgs-config '{ cudaSupport = true; }'`
```
hashcat -I
hashcat (8.0.0) starting in backend information mode

Successfully initialized the NVIDIA main driver CUDA runtime library.

Failed to initialize NVIDIA RTC library.

* Device #1: CUDA SDK Toolkit not installed or incorrectly installed.
             CUDA SDK Toolkit required for proper device support and utilization.
             For more information, see: https://hashcat.net/faq/wrongdriver
             Falling back to OpenCL runtime.

Bridge units are selected by the hash mode, so none are listed here.
Add -m <hash mode> to list the units that mode would use.

OpenCL Info:
============

OpenCL Platform ID #1
  Vendor..: NVIDIA Corporation
  Name....: NVIDIA CUDA
  Version.: OpenCL 3.0 CUDA 13.5.49

  Backend Device ID #01
    Type...........: GPU
    Vendor.ID......: 32
    Vendor.........: NVIDIA Corporation
    Name...........: NVIDIA GeForce RTX 3080 Ti
    Version........: OpenCL 3.0 CUDA
    Processor(s)...: 80
    Preferred.Thrd.: 32
    Clock..........: 1800
    Memory.Total...: 11928 MB (limited to 2982 MB allocatable in one block)
    Memory.Free....: 10688 MB
    Memory.Unified.: 0
    Local.Memory...: 48 KB
    OpenCL.Version.: OpenCL C 1.2 
    Driver.Version.: 620.73.04
    PCI.Addr.BDF...: 01:00.0
```
It's also not building the new rust modules since it doesn't have access to cargo/rustc
```
WARNING: Skipping regular plugin 74000: cargo not found.
         To use it, you must install Rust 1.85 or newer.
         Otherwise, you can safely ignore this warning.
         For more information, see 'docs/hashcat-rust-plugin-requirements.md'.


WARNING: Skipping regular plugin 74000: cargo not found.
         To use it, you must install Rust 1.85 or newer.
         Otherwise, you can safely ignore this warning.
         For more information, see 'docs/hashcat-rust-plugin-requirements.md'.


WARNING: Skipping generic attack-mode 8 plugin: cargo not found.
         To use it, you must install Rust 1.85 or newer.
         Otherwise, you can safely ignore this warning.
         For more information, see 'docs/hashcat-rust-plugin-requirements.md'.
```
