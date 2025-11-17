From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fetchFromGitProvider: init with `<pkg>.overrideAttrs` that dynamically switch fetchers
Date: Mon, 17 Nov 2025 13:48:02 +0000
Message-ID: <462034.c3541919542@nixpkgs.nixlore.dev>
In-Reply-To: <462034@nixpkgs.nixlore.dev>
References: <462034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462034#issuecomment-3541919542
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now it passes all the existing tests, but the "CPU time increased by 14.5%" performance overhead is not quite acceptable.

I'll try to optimize it.

## Performance comparison

This compares the performance of this branch against its pull request base branch (e.g., 'master')

For further help please refer to: [ci/README.md](https://github.com/NixOS/nixpkgs/blob/master/ci/README.md)

### Unchanged values

| metric                          |   value |
|---------------------------------|---------|
| sizes.Attr[^sizes.Attr]         |      16 |
| sizes.Bindings[^sizes.Bindings] |      24 |
| sizes.Env[^sizes.Env]           |       8 |
| sizes.Value[^sizes.Value]       |      16 |

### Updated values

| metric                                          |     mean_before |      mean_after |      mean_diff |   mean_pct_change | p_value   |   t_stat |
|-------------------------------------------------|-----------------|-----------------|----------------|-------------------|-----------|----------|
| time.cpu[^time.cpu]                             |         26.2992 |         30.1918 |         3.8926 |           14.5303 | -         |  13.3068 |
| time.gc[^time.gc]                               |          2.0607 |          2.7813 |         0.7206 |           38.9145 | -         |  11.3923 |
| time.gcFraction[^time.gcFraction]               |          0.0755 |          0.0897 |         0.0142 |           20.7026 | -         |   9.1617 |
| gc.cycles[^gc.cycles]                           |          8.5769 |         10.3077 |         1.7308 |           20.9264 | -         |  14.4152 |
| gc.heapSize[^gc.heapSize]                       | 1846401181.5385 | 2085153870.7692 | 238752689.2308 |           14.4830 | -         |  10.0539 |
| gc.totalBytes[^gc.totalBytes]                   | 3481972329.2308 | 4381634855.0769 | 899662525.8462 |           26.6369 | -         |  13.9828 |
| envs.bytes[^envs.bytes]                         |  611916669.0769 |  701896202.9231 |  89979533.8462 |           15.2425 | -         |  14.2532 |
| list.bytes[^list.bytes]                         |   86394604.1538 |   90307111.2308 |   3912507.0769 |            4.6224 | -         |  13.9794 |
| sets.bytes[^sets.bytes]                         | 1327595539.8462 | 1952547122.7692 | 624951582.9231 |           48.9251 | -         |  13.9015 |
| symbols.bytes[^symbols.bytes]                   |    1452974.2308 |    1453715.2308 |       741.0000 |            0.0545 | -         | 549.8722 |
| values.bytes[^values.bytes]                     |  825376726.4615 |  950151677.2308 | 124774950.7692 |           15.8872 | -         |  14.1941 |
| envs.number[^envs.number]                       |   30747166.1923 |   35280877.4231 |   4533711.2308 |           15.2844 | -         |  14.2188 |
| nrAvoided[^nrAvoided]                           |   37278251.5385 |   40999689.9423 |   3721438.4038 |           10.1547 | -         |  14.0338 |
| nrExprs[^nrExprs]                               |    1564427.7692 |    1564889.3077 |       461.5385 |            0.0313 | -         | 618.4658 |
| nrFunctionCalls[^nrFunctionCalls]               |   27687666.7308 |   31735632.5000 |   4047965.7692 |           15.1248 | -         |  14.1329 |
| nrLookups[^nrLookups]                           |   13612368.8462 |   15983994.3462 |   2371625.5000 |           18.4031 | -         |  13.9755 |
| nrOpUpdateValuesCopied[^nrOpUpdateValuesCopied] |   42290049.1923 |   62196596.3846 |  19906547.1923 |           49.3418 | -         |  13.9000 |
| nrOpUpdates[^nrOpUpdates]                       |    4864289.5577 |    6478620.5192 |   1614330.9615 |           33.5087 | -         |  14.3086 |
| nrPrimOpCalls[^nrPrimOpCalls]                   |   16073393.9231 |   17056812.2115 |    983418.2885 |            6.1660 | -         |  14.1666 |
| nrThunks[^nrThunks]                             |   39150908.3077 |   43091064.4038 |   3940156.0962 |           10.4801 | -         |  14.5125 |
| sets.number[^sets.number]                       |    6759438.0577 |    8456160.2692 |   1696722.2115 |           26.1742 | -         |  14.0699 |
| symbols.number[^symbols.number]                 |     117413.7308 |     117452.3462 |        38.6154 |            0.0342 | -         | 373.7618 |
| values.number[^values.number]                   |   51586045.4038 |   59384479.8269 |   7798434.4231 |           15.8872 | -         |  14.1941 |
| envs.elements[^envs.elements]                   |   45742417.4423 |   52456147.9423 |   6713730.5000 |           15.2184 | -         |  14.2764 |
| list.concats[^list.concats]                     |    2202940.2885 |    2245403.3077 |     42463.0192 |            2.0064 | -         |  13.8849 |
| list.elements[^list.elements]                   |   10799325.5192 |   11288388.9038 |    489063.3846 |            4.6224 | -         |  13.9794 |
| sets.elements[^sets.elements]                   |   72835564.1538 |  109349954.7692 |  36514390.6154 |           52.2253 | -         |  13.8898 |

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
