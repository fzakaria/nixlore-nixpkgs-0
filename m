From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] ci.eval.compare: extend the performance comparison script
Date: Wed, 17 Sep 2025 20:53:47 +0000
Message-ID: <443620.c3304533014@nixpkgs.nixlore.dev>
In-Reply-To: <443620@nixpkgs.nixlore.dev>
References: <443620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443620#issuecomment-3304533014
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All right, I've done another pass, including a new footnote system to explain the metrics, and splitting the ones that are equivalent out of the table so that they don't have to be cared about.

Sample:

# Performance comparison

This compares the performance of this branch against its pull request base branch (e.g., 'master')

For further help please refer to: [ci/README.md](https://github.com/NixOS/nixpkgs/blob/master/ci/README.md)

## Unchanged values

| metric                                          |      value |
|-------------------------------------------------|------------|
| gc.cycles[^gc.cycles]                           |          8 |
| list.bytes[^list.bytes]                         |   86015784 |
| sets.bytes[^sets.bytes]                         | 1565743344 |
| symbols.bytes[^symbols.bytes]                   |    1562982 |
| nrExprs[^nrExprs]                               |    2062000 |
| nrOpUpdateValuesCopied[^nrOpUpdateValuesCopied] |   69919185 |
| nrOpUpdates[^nrOpUpdates]                       |    2262178 |
| sets.number[^sets.number]                       |    5185001 |
| symbols.number[^symbols.number]                 |     115347 |
| list.concats[^list.concats]                     |    2594502 |
| list.elements[^list.elements]                   |   10751973 |
| sets.elements[^sets.elements]                   |   92673958 |
| sizes.Attr[^sizes.Attr]                         |         16 |
| sizes.Bindings[^sizes.Bindings]                 |         16 |
| sizes.Env[^sizes.Env]                           |          8 |
| sizes.Value[^sizes.Value]                       |         16 |

## Updated values

| metric                            |     mean_before |      mean_after |    mean_diff |   mean_pct_change |   p_value |   t_stat |
|-----------------------------------|-----------------|-----------------|--------------|-------------------|-----------|----------|
| time.cpu[^time.cpu]               |         18.8087 |         11.2072 |      -7.6015 |          -41.0333 |    -      | -24.4449 |
| time.gc[^time.gc]                 |         11.4545 |          3.3914 |      -8.0632 |          -70.9961 |    -      | -26.1901 |
| time.gcFraction[^time.gcFraction] |          0.6132 |          0.2972 |      -0.3160 |          -50.9002 |    -      | -34.7920 |
| gc.heapSize[^gc.heapSize]         | 1564224463.2381 | 1563831247.2381 | -393216.0000 |           -0.0090 |    0.3279 |  -0.9841 |
| gc.totalBytes[^gc.totalBytes]     | 2698527253.9048 | 2698527510.6667 |     256.7619 |            0.0000 |    0.4304 |   0.7924 |
| envs.bytes[^envs.bytes]           |  378176483.4286 |  378176438.4762 |     -44.9524 |           -0.0000 |    0.0448 |  -2.0372 |
| values.bytes[^values.bytes]       |  515033878.8571 |  515033842.2857 |     -36.5714 |           -0.0000 |    0.0448 |  -2.0372 |
| envs.number[^envs.number]         |   18953859.5833 |   18953856.9167 |      -2.6667 |           -0.0000 |    0.0448 |  -2.0372 |
| nrAvoided[^nrAvoided]             |   23268150.2381 |   23268145.8571 |      -4.3810 |           -0.0000 |    0.0448 |  -2.0372 |
| nrFunctionCalls[^nrFunctionCalls] |   17027531.0238 |   17027528.7381 |      -2.2857 |           -0.0000 |    0.0448 |  -2.0372 |
| nrLookups[^nrLookups]             |    8488292.3214 |    8488291.9405 |      -0.3810 |           -0.0000 |    0.0448 |  -2.0372 |
| nrPrimOpCalls[^nrPrimOpCalls]     |   10226978.2381 |   10226975.8571 |      -2.3810 |           -0.0000 |    0.0448 |  -2.0372 |
| nrThunks[^nrThunks]               |   24483311.0476 |   24483308.7619 |      -2.2857 |           -0.0000 |    0.0448 |  -2.0372 |
| values.number[^values.number]     |   32189617.4286 |   32189615.1429 |      -2.2857 |           -0.0000 |    0.0448 |  -2.0372 |
| envs.elements[^envs.elements]     |   28318200.8452 |   28318197.8929 |      -2.9524 |           -0.0000 |    0.0448 |  -2.0372 |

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
[^nrThunks]: The number of thunks ever made. A thunk is a delayed computation, represented by an expression reference and a closure.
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
