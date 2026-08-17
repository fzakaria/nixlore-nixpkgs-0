From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fetchFromGitProvider: init with `<pkg>.overrideAttrs` that dynamically switch fetchers
Date: Mon, 17 Aug 2026 12:14:39 +0000
Message-ID: <462034.c5315887730@nixpkgs.nixlore.dev>
In-Reply-To: <462034@nixpkgs.nixlore.dev>
References: <462034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462034#issuecomment-5315887730
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even with pure `fetchFromGitProviderDynamic`, the performance is not as bad as before. ($\\Delta$ gc.heapSize from +15% to  +2%)

## Unchanged values

| metric                          |   value |
|---------------------------------|---------|
| sizes.Attr[^sizes.Attr]         |      16 |
| sizes.Bindings[^sizes.Bindings] |      24 |
| sizes.Env[^sizes.Env]           |       8 |
| sizes.Value[^sizes.Value]       |      16 |

## Updated values

| metric                                          |     mean_before |      mean_after |      mean_diff |   mean_pct_change |   p_value |    t_stat |
|-------------------------------------------------|-----------------|-----------------|----------------|-------------------|-----------|-----------|
| time.cpu[^time.cpu]                             |         24.9085 |         25.7357 |         0.8271 |            2.7964 |    0.0016 |    3.3963 |
| time.gc[^time.gc]                               |          2.2055 |          2.2046 |        -0.0009 |            5.6892 |    0.9946 |   -0.0068 |
| time.gcFraction[^time.gcFraction]               |          0.0808 |          0.0800 |        -0.0009 |            2.5230 |    0.8095 |   -0.2427 |
| gc.cycles[^gc.cycles]                           |          7.3590 |          7.5897 |         0.2308 |            3.0863 |    0.0017 |    3.3764 |
| gc.heapSize[^gc.heapSize]                       | 2253654698.6667 | 2287864070.5641 |  34209371.8974 |            2.2927 |    0.0564 |    1.9681 |
| gc.totalBytes[^gc.totalBytes]                   | 3680745349.7436 | 3791542125.5385 | 110796775.7949 |            3.2863 |    -      |   12.6575 |
| envs.bytes[^envs.bytes]                         |  468092332.1026 |  493755262.9744 |  25662930.8718 |            6.1698 |    -      |   12.5603 |
| list.bytes[^list.bytes]                         |   77746075.8974 |   77037204.7179 |   -708871.1795 |           -1.0768 |    -      |   -9.0183 |
| sets.bytes[^sets.bytes]                         | 1639624947.2821 | 1687717818.6667 |  48092871.3846 |            3.1684 |    -      |   12.6088 |
| symbols.bytes[^symbols.bytes]                   |    1675216.0769 |    1676059.5385 |       843.4615 |            0.0556 |    -      |  608.4752 |
| values.bytes[^values.bytes]                     |  737473867.4872 |  763041611.0769 |  25567743.5897 |            4.0311 |    -      |   12.6646 |
| envs.number[^envs.number]                       |   21211465.0769 |   22735317.1795 |   1523852.1026 |            8.2103 |    -      |   12.5498 |
| nrAvoided[^nrAvoided]                           |   29069628.6667 |   29439268.6410 |    369639.9744 |            1.3856 |    -      |   12.6733 |
| nrExprs[^nrExprs]                               |    1611252.5641 |    1612072.8718 |       820.3077 |            0.0545 |    -      | 4744.1818 |
| nrFunctionCalls[^nrFunctionCalls]               |   18313500.6154 |   19782085.1795 |   1468584.5641 |            9.1824 |    -      |   12.5449 |
| nrLookups[^nrLookups]                           |    9913606.6154 |   11026104.6923 |   1112498.0769 |           12.8197 |    -      |   12.5162 |
| nrOpUpdateValuesCopied[^nrOpUpdateValuesCopied] |   51974643.4359 |   52691006.7179 |    716363.2821 |            1.4961 |    -      |   12.5015 |
| nrOpUpdates[^nrOpUpdates]                       |    4492868.5128 |    4631215.9744 |    138347.4615 |            3.2607 |    -      |   12.6351 |
| nrPrimOpCalls[^nrPrimOpCalls]                   |    9710879.4872 |    9793669.0513 |     82789.5641 |            0.9502 |    -      |   12.6533 |
| nrThunks[^nrThunks]                             |   28756533.3333 |   29185598.9487 |    429065.6154 |            1.6838 |    -      |   12.6044 |
| sets.number[^sets.number]                       |    6828174.1026 |    6958974.1538 |    130800.0513 |            2.0848 |    -      |   12.6374 |
| symbols.number[^symbols.number]                 |     127975.5641 |     128021.9744 |        46.4103 |            0.0381 |    -      |  341.0975 |
| values.number[^values.number]                   |   46092116.7179 |   47690100.6923 |   1597983.9744 |            4.0311 |    -      |   12.6646 |
| envs.elements[^envs.elements]                   |   37300076.4359 |   38984090.6923 |   1684014.2564 |            5.0410 |    -      |   12.5694 |
| list.concats[^list.concats]                     |    1902324.7692 |    1893580.1538 |     -8744.6154 |           -0.5058 |    -      |  -12.3711 |
| list.elements[^list.elements]                   |    9718259.4872 |    9629650.5897 |    -88608.8974 |           -1.0768 |    -      |   -9.0183 |
| sets.elements[^sets.elements]                   |   92234298.0513 |   95043902.4359 |   2809604.3846 |            3.2983 |    -      |   12.6061 |

[^time.cpu]: Number of seconds of CPU time accounted by the OS to the Nix evaluator process. On UNIX systems, this comes from [`getrusage(RUSAGE_SELF)`](https://man7.org/linux/man-pages/man2/getrusage.2.html).
[^time.gc]: Number of seconds of CPU time accounted by the Boehm garbage collector to performing GC.
[^time.gcFraction]: What fraction of the total CPU time is accounted towards performing GC.
[^gc.cycles]: Number of times garbage collection has been performed.
[^gc.heapSize]: Size in bytes of the garbage collector heap.
[^gc.totalBytes]: Size in bytes of all allocations in the garbage collector.
[^envs.bytes]: Size in bytes of all `Env` objects allocated by the Nix evaluator. These are almost exclusively created by [`nix-env`](https://nix.dev/manual/nix/stable/command-ref/nix-env.html).
[^list.bytes]: Size in bytes of all [lists](https://nix.dev/manual/nix/stable/language/syntax.html#list-literal) allocated by the Nix evaluator.
[^sets.bytes]: Size in bytes of all [attrsets](https://nix.dev/manual/nix/stable/language/syntax.html#list-literal) allocated by the Nix evaluator.
[^symbols.bytes]: Size in bytes of all items in the Nix evaluator symbol table.
[^values.bytes]: Size in bytes of all values allocated by the Nix evaluator.
[^envs.number]: The count of all `Env` objects allocated.
[^nrAvoided]: The number of thunks avoided being created.
[^nrExprs]: The number of expression objects ever created.
[^nrFunctionCalls]: The number of function calls ever made.
[^nrLookups]: The number of lookups into an attrset ever made.
[^nrOpUpdateValuesCopied]: The number of attrset values copied in the process of merging attrsets.
[^nrOpUpdates]: The number of attrsets merge operations (`//`) performed.
[^nrPrimOpCalls]: The number of function calls to primops (Nix builtins) ever made.
[^nrThunks]: The number of [thunks](https://nix.dev/manual/nix/latest/language/evaluation.html#laziness) ever made. A thunk is a delayed computation, represented by an expression reference and a closure.
[^sets.number]: The number of attrsets ever made.
[^symbols.number]: The number of symbols ever added to the symbol table.
[^values.number]: The number of values ever made.
[^envs.elements]: The number of values contained within an `Env` object.
[^list.concats]: The number of list concatenation operations (`++`) performed.
[^list.elements]: The number of values contained within a list.
[^sets.elements]: The number of values contained within an attrset.
[^sizes.Attr]: Size in bytes of the `Attr` type.
[^sizes.Bindings]: Size in bytes of the `Bindings` type.
[^sizes.Env]: Size in bytes of the `Env` type.
[^sizes.Value]: Size in bytes of the `Value` type.
