From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fetchFromGitProvider: init with `<pkg>.overrideAttrs` that dynamically switch fetchers
Date: Sun, 16 Aug 2026 11:01:24 +0000
Message-ID: <462034.c5307107226@nixpkgs.nixlore.dev>
In-Reply-To: <462034@nixpkgs.nixlore.dev>
References: <462034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462034#issuecomment-5307107226
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While `gc.heapSize` still has a 1.7% increase, the CPU time change is now negligible.

Performance issues are no longer blocking this implementation like before

## Unchanged values

| metric                          |   value |
|---------------------------------|---------|
| sizes.Attr[^sizes.Attr]         |      16 |
| sizes.Bindings[^sizes.Bindings] |      24 |
| sizes.Env[^sizes.Env]           |       8 |
| sizes.Value[^sizes.Value]       |      16 |

## Updated values

| metric                                          |     mean_before |      mean_after |     mean_diff |   mean_pct_change |   p_value |    t_stat |
|-------------------------------------------------|-----------------|-----------------|---------------|-------------------|-----------|-----------|
| time.cpu[^time.cpu]                             |         25.2424 |         24.7707 |       -0.4717 |           -1.9317 |    0.0155 |   -2.5348 |
| time.gc[^time.gc]                               |          2.1757 |          2.5688 |        0.3932 |           12.0564 |    0.1812 |    1.3619 |
| time.gcFraction[^time.gcFraction]               |          0.0802 |          0.0921 |        0.0119 |           13.4776 |    0.1473 |    1.4792 |
| gc.cycles[^gc.cycles]                           |          7.3590 |          7.4615 |        0.1026 |            1.2048 |    0.0439 |    2.0840 |
| gc.heapSize[^gc.heapSize]                       | 2230219277.1282 | 2261520068.9231 | 31300791.7949 |            1.7397 |    0.0003 |    4.0133 |
| gc.totalBytes[^gc.totalBytes]                   | 3650405865.8462 | 3709375296.4103 | 58969430.5641 |            1.7637 |    -      |   12.7874 |
| envs.bytes[^envs.bytes]                         |  465557119.7949 |  477492616.8205 | 11935497.0256 |            2.8962 |    -      |   12.5975 |
| list.bytes[^list.bytes]                         |   77280173.3333 |   76804717.9487 |  -475455.3846 |           -0.7247 |    -      |   -9.6621 |
| sets.bytes[^sets.bytes]                         | 1621171556.3077 | 1657492123.0769 | 36320566.7692 |            2.4158 |    -      |   12.5845 |
| symbols.bytes[^symbols.bytes]                   |    1669699.6667 |    1670470.1282 |      770.4615 |            0.0509 |    -      |  555.8128 |
| values.bytes[^values.bytes]                     |  730957514.6667 |  739379564.3077 |  8422049.6410 |            1.3297 |    -      |   12.5672 |
| envs.number[^envs.number]                       |   21102755.5641 |   21791892.1026 |   689136.5385 |            3.7504 |    -      |   12.5925 |
| nrAvoided[^nrAvoided]                           |   28907286.6923 |   29449859.3590 |   542572.6667 |            2.0526 |    -      |   12.6177 |
| nrExprs[^nrExprs]                               |    1609494.0513 |    1610273.3590 |      779.3077 |            0.0518 |    -      | 4507.0617 |
| nrFunctionCalls[^nrFunctionCalls]               |   18218504.7949 |   18729027.8974 |   510523.1026 |            3.2221 |    -      |   12.5918 |
| nrLookups[^nrLookups]                           |    9863997.2564 |    9995299.5385 |   131302.2821 |            1.5149 |    -      |   12.4301 |
| nrOpUpdateValuesCopied[^nrOpUpdateValuesCopied] |   51243828.0769 |   52025583.9231 |   781755.8462 |            1.6559 |    -      |   12.5193 |
| nrOpUpdates[^nrOpUpdates]                       |    4462672.3077 |    4616460.0000 |   153787.6923 |            3.6521 |    -      |   12.5938 |
| nrPrimOpCalls[^nrPrimOpCalls]                   |    9663093.5128 |    9746543.5641 |    83450.0513 |            0.9680 |    -      |   12.6399 |
| nrThunks[^nrThunks]                             |   28581982.8974 |   29036095.8205 |   454112.9231 |            1.8000 |    -      |   12.5922 |
| sets.number[^sets.number]                       |    6788218.7949 |    6954411.6410 |   166192.8462 |            2.6700 |    -      |   12.6005 |
| symbols.number[^symbols.number]                 |     127865.6154 |     127909.0256 |       43.4103 |            0.0357 |    -      |  319.0486 |
| values.number[^values.number]                   |   45684844.6667 |   46211222.7692 |   526378.1026 |            1.3297 |    -      |   12.5672 |
| envs.elements[^envs.elements]                   |   37091884.4103 |   37894685.0000 |   802800.5897 |            2.4241 |    -      |   12.6007 |
| list.concats[^list.concats]                     |    1889515.6667 |    1880769.7179 |    -8745.9487 |           -0.5092 |    -      |  -12.4775 |
| list.elements[^list.elements]                   |    9660021.6667 |    9600589.7436 |   -59431.9231 |           -0.7247 |    -      |   -9.6621 |
| sets.elements[^sets.elements]                   |   91140894.0769 |   93161640.2308 |  2020746.1538 |            2.3954 |    -      |   12.5825 |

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
