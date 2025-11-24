From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] y-cruncher: build on all linux platforms
Date: Mon, 24 Nov 2025 18:18:37 +0000
Message-ID: <456036.c3572123134@nixpkgs.nixlore.dev>
In-Reply-To: <456036@nixpkgs.nixlore.dev>
References: <456036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456036#issuecomment-3572123134
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The QEMU seems to be coming from y-cruncher itself. On my Asahi NixOS (ARM 16k pages):

```
y-cruncher v0.8.6 Build 9545-gcc

Detecting Environment...

Hardware Features:
(*) Indicates it is used explicitly by y-cruncher.

CPU Vendor:
    AMD         = Yes
    Intel       = No

OS Features:
  * 64-bit      = Yes
  * OS AVX      = Yes
  * OS AVX512   = No

Hardware Features:
    MMX         = Yes
  * x64         = Yes
  * ABM         = Yes
    RDRAND      = Yes
    RDSEED      = Yes
  * BMI1        = Yes
  * BMI2        = Yes
  * ADX         = Yes
    PREFETCHW   = Yes
    PREFETCHWT1 = No
    RDPID       = Yes
    SERIALIZE   = No
    CLDEMOTE    = No

SIMD: 128-bit
  * SSE         = Yes
  * SSE2        = Yes
  * SSE3        = Yes
  * SSSE3       = Yes
    SSE4a       = Yes
  * SSE4.1      = Yes
  * SSE4.2      = Yes
    PCLMULQDQ   = Yes
    AES         = Yes
    SHA         = Yes
    GFNI        = No
    SM3         = No

SIMD: 256-bit
  * AVX             = Yes
    FMA4            = No
    XOP             = No
  * FMA3            = Yes
  * AVX2            = Yes
    VAES            = Yes
    VPCLMULQDQ      = No
  * AVX-GFNI        = No
    AVX-VNNI        = No
    AVX-VNNI_INT8   = No
    AVX-IFMA        = No
    AVX-NE-CONVERT  = No
    AVX-VNNI_INT16  = No
    SHA512          = No
    SM4             = No

SIMD: 512-bit
  * AVX512-F                = No
    AVX512-CD               = No
    AVX512-PF               = No
    AVX512-ER               = No
  * AVX512-VL               = No
  * AVX512-BW               = No
  * AVX512-DQ               = No
    AVX512-VPOPCNTDQ        = No
    AVX512-4VNNIW           = No
    AVX512-4FMAPS           = No
  * AVX512-IFMA             = No
  * AVX512-VBMI             = No
    AVX512-VNNI             = No
  * AVX512-VBMI2            = No
    AVX512-BITALG           = No
    AVX512-VPCLMULQDQ       = No
    AVX512-VAES             = No
  * AVX512-GFNI             = No
    AVX512-BF16             = No
    AVX512-VP2INTERSECT     = No
    AVX512-FP16             = No

APX + AVX10:
    APX-F           = No
    AVX10           = No
    AVX10/128       = No
    AVX10/256       = No
    AVX10/512       = No

AMX:
    AMX-TILE        = No
    AMX-INT8        = No
    AMX-BF16        = No
    AMX-FP16        = No
    AMX-COMPLEX     = No


Auto-Selecting: 19-ZN2 ~ Kagari

/nix/store/a6d083bnv21563lc83valqsm3ypywvzl-y-cruncher-0.8.6.9545/lib/y-cruncher/Binaries/19-ZN2 ~ Kagari


Launching y-cruncher...
================================================================

Running from console...


Insufficient permissions to set thread priority. Please retry as root.

Further messages for this warning will be suppressed.

Checking processor/OS features...

Required Features:
    x64, ABM, BMI1, BMI2, ADX,
    SSE, SSE2, SSE3, SSSE3, SSE4.1, SSE4.2,
    AVX, FMA3, AVX2



Reading Hardware Topology...

Logical Cores:
    0-7

Physical Cores:
    (none)

NUMA Node 0:
    0-7

Scheduling Group 0:
    0-7


Unable to read or parse "/sys/devices/system/cpu/cpu*".
Will assume CPU topology is entirely flat.

Press ENTER to continue . . .
{
    DataCache : 0
    LogicalCores : ["0-7"]
    PhysicalCores : []
}


y-cruncher v0.8.6 Build 9545-icx            ( www.numberworld.org )
Copyright 2008-2024 Alexander J. Yee      ( a-yee@u.northwestern.edu )

Distribute Freely - Please report any bugs.

Binary:  Linux/19-ZN2 ~ Kagari  -  Zen 2 Matisse (x64 ADX)

  0         Benchmark Pi      (standard, memory-intensive)
  1         Benchmark Pi BBP  (digit extraction, CPU only)

  2         Component Stress Tester
  3         Run I/O Performance Analysis

  4         Custom Compute a Constant
                -   Compute other constants (e, Golden Ratio, etc...)
                -   Choose your own settings (use disk for large computations)

  5         BBP Digit Extractor for Pi (Customizer)
  6         Digit Viewer

  7/8       Advanced Options / About
  9         Tuning Profile:  Kagari
Enter your choice:
option:  

Benchmark Pi:

Select a Benchmark Type:

  0     Single-Threaded
  1     Multi-Threaded (all cores)
  2     Multi-Threaded (no SMT)

option: 


Available Memory:   11.2 GiB

Option      Decimal Digits          Approx. Memory Needed

  1             25,000,000                 125 MiB
  2             50,000,000                 235 MiB
  3            100,000,000                 455 MiB
  4            250,000,000                1.09 GiB
  5            500,000,000                2.17 GiB
  6          1,000,000,000                4.30 GiB
  7          2,500,000,000                10.8 GiB
  8          5,000,000,000                22.3 GiB
  9         10,000,000,000                44.6 GiB
 10         25,000,000,000                 111 GiB
 11         50,000,000,000                 222 GiB
 12        100,000,000,000                 445 GiB
 13        250,000,000,000                1.09 TiB
 14        500,000,000,000                2.18 TiB
 15      1,000,000,000,000                4.48 TiB
 16      2,500,000,000,000                11.2 TiB

  0     I prefer SuperPi sizes... (1M, 2M, 4M...)

option: 


Available Memory:   11.2 GiB

Option      Decimal Digits          Approx. Memory Needed

 20      1 M   -         1,048,576            20.6 MiB
 21      2 M   -         2,097,152            24.8 MiB
 22      4 M   -         4,194,304            33.9 MiB
 23      8 M   -         8,388,608            52.2 MiB
 24     16 M   -        16,777,216            88.9 MiB
 25     32 M   -        33,554,432             162 MiB
 26     64 M   -        67,108,864             309 MiB
 27    128 M   -       134,217,728             608 MiB
 28    256 M   -       268,435,456            1.17 GiB
 29    512 M   -       536,870,912            2.34 GiB
 30      1 G   -     1,073,741,824            4.67 GiB
 31      2 G   -     2,147,483,648            9.34 GiB
 32      4 G   -     4,294,967,296            18.7 GiB
 33      8 G   -     8,589,934,592            37.4 GiB
 34     16 G   -    17,179,869,184            75.0 GiB
 35     32 G   -    34,359,738,368             155 GiB
 36     64 G   -    68,719,476,736             311 GiB
 37    128 G   -   137,438,953,472             623 GiB


option: 20

This process does not have "CAP_IPC_LOCK". Page locking will not be possible.
Please run y-cruncher with elevation to enable page locking.


Constant:   Pi
Algorithm:  Chudnovsky (1988)

Decimal Digits:       1,048,576
Hexadecimal Digits:   870,824 (Disabled)

Computation Mode:     Ram Only
Multi-Threading:      None (No Multi-threading)  ->  1 / ?

Start Time: Mon Nov 24 13:15:51 2025

Working Memory...  7.68 MiB  (locked, spread: ?)                               
Twiddle Tables...  13.9 MiB  (spread: ?)                                       

Begin Computation:

Series CommonP2B3...  73,951 terms  (Expansion Factor = 2.069)
Time:    6.434 seconds  ( 0.107 minutes )                                      
Large Division...
Time:    0.995 seconds  ( 0.017 minutes )                                      
InvSqrt(10005)...
Time:    0.604 seconds  ( 0.010 minutes )                                      
Large Multiply...
Time:    0.773 seconds  ( 0.013 minutes )                                      

Pi:  8.808 seconds  ( 0.147 minutes )

Processing Hexadecimal Digits:
Time:    0.007 seconds  ( 0.000 minutes )                                      
Base Converting:
Time:    0.665 seconds  ( 0.011 minutes )                                      
Writing Decimal Digits:
Time:    0.028 seconds  ( 0.000 minutes )                                      

Start Time: Mon Nov 24 13:15:51 2025
End Time:   Mon Nov 24 13:16:02 2025

Total Computation Time:     9.473 seconds  ( 0.158 minutes )
Start-to-End Wall Time:     10.981 seconds  ( 0.183 minutes )

CPU Utilization:           99.97 %  +    0.00 % kernel overhead
Multi-core Efficiency:     12.50 %  +    0.00 % kernel overhead

Last Decimal Digits:  Pi
6500199907 0753042954 7653902111 5609693922 8041016247  :  1,048,550
4907353317 0994591637 429204

Spot Check: Good through 1,048,576

Program:              y-cruncher v0.8.6 Build 9545-icx
Tuning Profile:       Linux/19-ZN2 ~ Kagari => Kagari
Processor(s):         QEMU TCG CPU version 2.5+
Topology:             ? threads / ? cores / ? sockets / 1 NUMA node
Usable Memory:        16,192,389,120 (15.1 GiB)
Est. CPU Frequency:   1,904,807,500 Hz

Validation File: Pi - 20251124-131602.txt

```

Given that this is a proprietary application, it's hard to tell how this is working from first glance. It doesn't seem malicious though.
