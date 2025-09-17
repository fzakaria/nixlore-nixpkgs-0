From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/19] ci.eval.compare: extend the performance comparison script
Date: Wed, 17 Sep 2025 00:59:14 +0000
Message-ID: <443620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443620
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still grinding away at making local performance evaluation easier (for me) which means the output in the terminal, not just displayed on GitHub.

- 2a605761fd6d7b6d72381c90168f933fd8823648: format `cmp-stats.py` with `ruff`
- caa1c3ea034a3b82e413a7e7ec3f78d678c10d7d: sort imports in `cmp-stats.py`
- 6902fd974ead4f67fd78979a1237cf622887413e: extract `main` function in `cmp-stats.py`
- 825652acd7ca9aa05397d3862bd5e5aa11bbe6d3: extract a derivation for `cmp-stats` (not very useful yet)
- 216d70de695758aed1d84a3cdf68e74cca157d6a: use argument parsing instead of environment variables to pass `before`/`after` to `cmp-stats.py`
- c3984479797949ee3134b7d026537382d6adddea: require the directories to exist (they always should)
- f96d7b0c5f00afe6e6a897e5efacab42759d33db: turn warnings into errors
- be9c436f12a0828c299c395df4b8ff7bbddda3a8: allow `before_vals == 1` but avoid the t-test
- fa4ec24588a4686caf10dbc322544678e2f61cc7: support passing single files to `cmp-stats`
- 39290150dbb244a2ae0f2f701fbd7f5cdf53807a: instead of manually tabulating, use `tabulate`
- 17b07c7342a33d128abaea1044539beacaac5052: delete unreferenced global
- 605c9ec241c30387f6a3a0e0df9f974b71d0ace4: assert types in `flatten_data`
- 7b68ad82e81663dcd52a14cb66656d42e6c4d857: sort time metrics first, then `GC` metrics, then everything else
- 9ec1b59689fcae8e6878e510a5f926650ca4f31d: make the table format using `tabulate` not manually
- ee1af1e20d0faf9e9b5da4ee3a2e30889b334f87: put things with `bytes` together
- 8fa3f56856c1bf15bdecde7227862e27882bec10: put things with `counts` together
- 60935a3db2c99f348b9a17f822f759166554c82f: remove the duplicate `cpuTime` key
- 13558513d378c12e804bb6e45801a7674029572b: explain the various metrics under the `--explain` flag
- cd04b6cec470c57630718fd54a02273d56f508ea: split out equivalent values into their own table

CC especially @hsjobeki who authored this script initially.

Example output after this stack
<pre>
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
[^sizes.Value]: Size in bytes of the `Value` type.</pre>

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/443620
base-commit: 7bba50d876b6c4bbb52a13b48e0b0de48853960a
