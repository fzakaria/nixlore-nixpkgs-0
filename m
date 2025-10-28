From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchFromGitHub: converge arguments that determines `useFetchGit`
Date: Tue, 28 Oct 2025 18:49:47 +0000
Message-ID: <456226.c3458013189@nixpkgs.nixlore.dev>
In-Reply-To: <456226@nixpkgs.nixlore.dev>
References: <456226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456226#issuecomment-3458013189
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looking at the performance results, this is a 1% time regression due to the additional complexity in this extremely hot code path.

How do you get the "1% time regression" statistics from the performance result? (Is it the CPU time difference?)

> Is there a way to shave that down without losing the correctness gains?

I prepared a more verbose version, clearing `useFetchGitArgs` from the passthurAttrs exclusion list and place the other three lists side-by-side. I want to know how to inspect the performance before pushing it up.

Update:
Is it $0.1437 / 24.9144 \\approx 0.0058 \\approx 1\\%$?

## Unchanged values

| metric                          |   value |
|---------------------------------|---------|
| sizes.Attr[^sizes.Attr]         |      16 |
| sizes.Bindings[^sizes.Bindings] |      24 |
| sizes.Env[^sizes.Env]           |       8 |
| sizes.Value[^sizes.Value]       |      16 |

## Updated values

| metric                                          |     mean_before |      mean_after |     mean_diff |   mean_pct_change |   p_value |   t_stat |
|-------------------------------------------------|-----------------|-----------------|---------------|-------------------|-----------|----------|
| time.cpu[^time.cpu]                             |         24.9144 |         25.0581 |        0.1437 |            0.5234 |    0.0766 |   1.8074 |
| time.gc[^time.gc]                               |          2.0047 |          1.9893 |       -0.0153 |           -0.8287 |    0.6015 |  -0.5256 |
| time.gcFraction[^time.gcFraction]               |          0.0774 |          0.0761 |       -0.0013 |           -1.3549 |    0.2126 |  -1.2621 |
| gc.cycles[^gc.cycles]                           |          8.4423 |          8.4615 |        0.0192 |            0.3059 |    0.6591 |   0.4437 |
| gc.heapSize[^gc.heapSize]                       | 1746383163.0769 | 1761224546.4615 | 14841383.3846 |            0.5139 |    0.0298 |   2.2354 |
| gc.totalBytes[^gc.totalBytes]                   | 3335312170.4615 | 3344562552.9231 |  9250382.4615 |            0.2866 |    -      |  14.7469 |
| envs.bytes[^envs.bytes]                         |  588356853.5385 |  590655201.2308 |  2298347.6923 |            0.4072 |    -      |  14.7680 |
| list.bytes[^list.bytes]                         |   83221370.0000 |   83875598.4615 |   654228.4615 |            0.8106 |    -      |  14.7723 |
| sets.bytes[^sets.bytes]                         | 1262040346.6154 | 1266150724.1538 |  4110377.5385 |            0.3418 |    -      |  14.7311 |
| symbols.bytes[^symbols.bytes]                   |    1498794.0769 |    1499042.6923 |      248.6154 |            0.0176 |    -      | 383.1976 |
| values.bytes[^values.bytes]                     |  797273941.2308 |  799022144.9231 |  1748203.6923 |            0.2328 |    -      |  14.7752 |
| envs.number[^envs.number]                       |   29550061.2885 |   29693621.4615 |   143560.1731 |            0.5071 |    -      |  14.7631 |
| nrAvoided[^nrAvoided]                           |   36011846.5577 |   36140048.2115 |   128201.6538 |            0.3649 |    -      |  14.7796 |
| nrExprs[^nrExprs]                               |    1591866.6538 |    1591957.6538 |       91.0000 |            0.0060 |    -      | inf      |
| nrFunctionCalls[^nrFunctionCalls]               |   26580852.0192 |   26710839.7500 |   129987.7308 |            0.5091 |    -      |  14.7593 |
| nrLookups[^nrLookups]                           |   13024245.7115 |   13058710.5000 |    34464.7885 |            0.2832 |    -      |  14.7367 |
| nrOpUpdateValuesCopied[^nrOpUpdateValuesCopied] |   39877018.4038 |   39899766.5000 |    22748.0962 |            0.0601 |    -      |  14.6064 |
| nrOpUpdates[^nrOpUpdates]                       |    4555007.8846 |    4582691.7500 |    27683.8654 |            0.6139 |    -      |  14.7267 |
| nrPrimOpCalls[^nrPrimOpCalls]                   |   15487426.7692 |   15534848.7308 |    47421.9615 |            0.3109 |    -      |  14.7525 |
| nrThunks[^nrThunks]                             |   37628193.5192 |   37730703.2115 |   102509.6923 |            0.2853 |    -      |  14.7762 |
| sets.number[^sets.number]                       |    6443515.0192 |    6485331.7885 |    41816.7692 |            0.6843 |    -      |  14.7215 |
| symbols.number[^symbols.number]                 |     120905.2885 |     120920.0577 |       14.7692 |            0.0126 |    -      | 250.3374 |
| values.number[^values.number]                   |   49829621.3269 |   49938884.0577 |   109262.7308 |            0.2328 |    -      |  14.7752 |
| envs.elements[^envs.elements]                   |   43994545.4038 |   44138278.6923 |   143733.2885 |            0.3403 |    -      |  14.7729 |
| list.concats[^list.concats]                     |    2124602.0577 |    2131355.0192 |     6752.9615 |            0.3339 |    -      |  14.7599 |
| list.elements[^list.elements]                   |   10402671.2500 |   10484449.8077 |    81778.5577 |            0.8106 |    -      |  14.7723 |
| sets.elements[^sets.elements]                   |   69212249.1346 |   69406422.5769 |   194173.4423 |            0.2951 |    -      |  14.7342 |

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
