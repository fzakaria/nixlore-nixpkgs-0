From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchFromGitHub: converge arguments that determines `useFetchGit`
Date: Tue, 28 Oct 2025 22:45:32 +0000
Message-ID: <456226.c3458857046@nixpkgs.nixlore.dev>
In-Reply-To: <456226@nixpkgs.nixlore.dev>
References: <456226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456226#issuecomment-3458857046
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I remember the CPU time was once better after change in my last force-push, but it goes even worse than the fully-converged version after pushing the formatting changes. Is the result significant?

## Unchanged values

| metric                          |   value |
|---------------------------------|---------|
| list.concats[^list.concats]     | 4402174 |
| sizes.Attr[^sizes.Attr]         |      16 |
| sizes.Bindings[^sizes.Bindings] |      24 |
| sizes.Env[^sizes.Env]           |       8 |
| sizes.Value[^sizes.Value]       |      16 |

## Updated values

| metric                                          |     mean_before |      mean_after |    mean_diff |   mean_pct_change |   p_value |   t_stat |
|-------------------------------------------------|-----------------|-----------------|--------------|-------------------|-----------|----------|
| time.cpu[^time.cpu]                             |         24.8909 |         25.0528 |       0.1619 |            0.7715 |    0.2074 |   1.2771 |
| time.gc[^time.gc]                               |          2.0013 |          1.9662 |      -0.0350 |           -0.9057 |    0.2118 |  -1.2645 |
| time.gcFraction[^time.gcFraction]               |          0.0767 |          0.0752 |      -0.0015 |           -1.7244 |    0.0835 |  -1.7655 |
| gc.cycles[^gc.cycles]                           |          8.4038 |          8.4038 |       -      |            0.0389 |    1.0000 |   -      |
| gc.heapSize[^gc.heapSize]                       | 1751222744.6154 | 1753803854.7692 | 2581110.1538 |            0.0260 |    0.1319 |   1.5313 |
| gc.totalBytes[^gc.totalBytes]                   | 3335563133.8462 | 3338222480.3077 | 2659346.4615 |            0.0823 |    -      |  14.7472 |
| envs.bytes[^envs.bytes]                         |  588428991.0769 |  588809652.4615 |  380661.3846 |            0.0675 |    -      |  14.8061 |
| list.bytes[^list.bytes]                         |   83228920.6154 |   83499041.0769 |  270120.4615 |            0.3347 |    -      |  14.7561 |
| sets.bytes[^sets.bytes]                         | 1262109149.2308 | 1263358087.3846 | 1248938.1538 |            0.1037 |    -      |  14.7483 |
| symbols.bytes[^symbols.bytes]                   |    1498806.8269 |    1498860.8269 |      54.0000 |            0.0038 |    -      | inf      |
| values.bytes[^values.bytes]                     |  797349980.6154 |  797893392.3077 |  543411.6923 |            0.0724 |    -      |  14.7973 |
| envs.number[^envs.number]                       |   29553669.1923 |   29580789.5577 |   27120.3654 |            0.0958 |    -      |  14.7930 |
| nrAvoided[^nrAvoided]                           |   36016602.5192 |   36030189.9808 |   13587.4615 |            0.0387 |    -      |  14.8079 |
| nrExprs[^nrExprs]                               |    1591878.1538 |    1591915.1538 |      37.0000 |            0.0025 |    -      | inf      |
| nrFunctionCalls[^nrFunctionCalls]               |   26584120.9615 |   26604458.5577 |   20337.5962 |            0.0797 |    -      |  14.7934 |
| nrLookups[^nrLookups]                           |   13025607.3077 |   13039214.9231 |   13607.6154 |            0.1119 |    -      |  14.8128 |
| nrOpUpdateValuesCopied[^nrOpUpdateValuesCopied] |   39877613.4423 |   39878971.8846 |    1358.4423 |            0.0035 |    -      |  12.6506 |
| nrOpUpdates[^nrOpUpdates]                       |    4555565.8077 |    4556013.8462 |     448.0385 |            0.0097 |    -      |  12.6075 |
| nrPrimOpCalls[^nrPrimOpCalls]                   |   15489757.8846 |   15510046.4038 |   20288.5192 |            0.1330 |    -      |  14.7684 |
| nrThunks[^nrThunks]                             |   37632795.5000 |   37660005.7500 |   27210.2500 |            0.0757 |    -      |  14.8073 |
| sets.number[^sets.number]                       |    6444239.7308 |    6458242.8077 |   14003.0769 |            0.2291 |    -      |  14.7487 |
| symbols.number[^symbols.number]                 |     120906.7115 |     120910.7115 |       4.0000 |            0.0034 |    -      | inf      |
| values.number[^values.number]                   |   49834373.7885 |   49868337.0192 |   33963.2308 |            0.0724 |    -      |  14.7973 |
| envs.elements[^envs.elements]                   |   43999954.6923 |   44020417.0000 |   20462.3077 |            0.0485 |    -      |  14.8230 |
| list.elements[^list.elements]                   |   10403615.0769 |   10437380.1346 |   33765.0577 |            0.3347 |    -      |  14.7561 |
| sets.elements[^sets.elements]                   |   69215462.2308 |   69272516.2500 |   57054.0192 |            0.0866 |    -      |  14.7479 |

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
