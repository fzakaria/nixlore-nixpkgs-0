From: "TheToddLuci0" <TheToddLuci0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hashcat: 7.1.2 -> 8.0.0
Date: Tue, 01 Dec 2026 03:45:43 +0000
Message-ID: <581113.c7300036865@nixpkgs.nixlore.dev>
In-Reply-To: <581113@nixpkgs.nixlore.dev>
References: <581113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581113#issuecomment-7300036865
X-GitHub-Login: TheToddLuci0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tracing the error, it looks like it's failing in `nvrtc_init` because it's not finding `libnvrtc`.

https://github.com/hashcat/hashcat/blob/43b352e483bcc15d9b9b1d37181dcb4cb183cb9a/src/backend.c#L11195-L11221

https://github.com/hashcat/hashcat/blob/43b352e483bcc15d9b9b1d37181dcb4cb183cb9a/src/ext_nvrtc.c#L127-L135
```
❯ git switch hashcat-8.0.0 
Switched to branch 'hashcat-8.0.0'
❯ nix build .#hashcat
❯ strace -o /tmp/strace.log ./result/bin/hashcat -I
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
    Memory.Free....: 10752 MB
    Memory.Unified.: 0
    Local.Memory...: 48 KB
    OpenCL.Version.: OpenCL C 1.2 
    Driver.Version.: 620.73.04
    PCI.Addr.BDF...: 01:00.0

❯ rg -i 'libnvrtc' /tmp/strace.log 
9840:openat(AT_FDCWD, "/nix/store/2p3snqcv64488bywjdnbv1c3h6i04xb0-ocl-icd-2.3.5/lib/libnvrtc.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
9841:openat(AT_FDCWD, "/nix/store/3xaspbv6nwvihmc3ybmlv0wjjksvpamq-xz-5.8.4/lib/libnvrtc.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
9842:openat(AT_FDCWD, "/nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib/libnvrtc.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
9843:openat(AT_FDCWD, "/nix/store/f5r77q40xh7rj30dfkajv8y6jwbf4xh2-zstd-1.5.7/lib/libnvrtc.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
9844:openat(AT_FDCWD, "/run/opengl-driver/lib/libnvrtc.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
9846:openat(AT_FDCWD, "/nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib/libnvrtc.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
9847:openat(AT_FDCWD, "/nix/store/pkkjnyk4z46n18fkyqwlg24p272apb69-xgcc-16.2.0-libgcc/lib/glibc-hwcaps/x86-64-v3/libnvrtc.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
9849:openat(AT_FDCWD, "/nix/store/pkkjnyk4z46n18fkyqwlg24p272apb69-xgcc-16.2.0-libgcc/lib/glibc-hwcaps/x86-64-v2/libnvrtc.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
9851:openat(AT_FDCWD, "/nix/store/pkkjnyk4z46n18fkyqwlg24p272apb69-xgcc-16.2.0-libgcc/lib/libnvrtc.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
❯ find /nix/store/ -name 'libnvrtc.so'
/nix/store/gvy1pwdiic80gpqsgpz6lfb3710wsnil-cuda13.5-cuda_nvrtc-13.5.37-lib/lib/libnvrtc.so
/nix/store/f8s6g3yrh17psj02ai650qavhpmxfrhw-cuda13.5-cuda_nvrtc-13.5.37-stubs/lib/stubs/libnvrtc.so
/nix/store/4385krwvpdwc46zhjgbgj6ramwyg00hy-cuda_nvrtc-13.5.37-source/lib/stubs/libnvrtc.so
/nix/store/4385krwvpdwc46zhjgbgj6ramwyg00hy-cuda_nvrtc-13.5.37-source/lib/libnvrtc.so
/nix/store/2dazixasb1xylrhar466c6j7dl7c9064-cuda_nvrtc-13.5.37-source/lib/stubs/libnvrtc.so
/nix/store/2dazixasb1xylrhar466c6j7dl7c9064-cuda_nvrtc-13.5.37-source/lib/libnvrtc.so
/nix/store/v9h0vnv00vxb7h2l7kmf1cvf34flv1al-cuda13.5-cuda_nvrtc-13.5.37-lib/lib/libnvrtc.so
/nix/store/ly0hx60fpakkwaalm164hjhngky95q13-cuda13.5-cuda_nvrtc-13.5.37-stubs/lib/stubs/libnvrtc.so
❯ nvidia-smi | grep CUDA
| NVIDIA-SMI 620.73.04              KMD Version: 620.73.04     CUDA UMD Version: 13.5     |
```
