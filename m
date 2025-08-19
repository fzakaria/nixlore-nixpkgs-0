From: "felixalbrigtsen" <felixalbrigtsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hashcat: 7.0.0 -> 7.1.2
Date: Tue, 19 Aug 2025 13:59:02 +0000
Message-ID: <434999.c3200885962@nixpkgs.nixlore.dev>
In-Reply-To: <434999@nixpkgs.nixlore.dev>
References: <434999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434999#issuecomment-3200885962
X-GitHub-Login: felixalbrigtsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you! I have been looking at this update, but have not been able to get the package working on darwin yet. This PR fails to build, as the patch is now invalid. When omitting `patches`, it builds fine, but crashes with `clCreateProgramWithBinary(): CL_INVALID_VALUE` as shown below when running it.

Logs on aarch64-darwin
```
bash-5.2$ ./result/bin/hashcat -m 1400 --benchmark
hashcat (7.1.1) starting in benchmark mode

Benchmarking uses hand-optimized kernel code by default.
You can use it in your cracking session by setting the -O option.
Note: Using optimized kernel code limits the maximum supported password length.
To disable the optimized kernel code in benchmark mode, use the -w option.

METAL API (Metal 368.52)
========================
* Device #01: Apple M2 Max, skipped

OpenCL API (OpenCL 1.2 (Jul 11 2025 19:18:49)) - Platform #1 [Apple]
====================================================================
* Device #02: Apple M2 Max, GPU, 24576/49152 MB (4608 MB allocatable), 30MCU

Benchmark relevant options:
===========================
* --backend-devices-virtmulti=1
* --backend-devices-virthost=1
* --optimized-kernel-enable

---------------------------
* Hash-Mode 1400 (SHA2-256)
---------------------------

clCreateProgramWithBinary(): CL_INVALID_VALUE

* Device #2: Kernel /nix/store/4yh9wnx2a637zanr4rrmadall79f77af-hashcat-7.1.1/share/hashcat/OpenCL/shared.cl build failed.

Started: Tue Aug 19 15:55:05 2025
Stopped: Tue Aug 19 15:55:06 2025
```
