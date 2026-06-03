From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.types.nullOr: implement v2 check & merge
Date: Wed, 03 Jun 2026 23:27:11 +0000
Message-ID: <525519.c4617539257@nixpkgs.nixlore.dev>
In-Reply-To: <525519@nixpkgs.nixlore.dev>
References: <525519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525519#issuecomment-4617539257
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've benchmarked multiple variants of this change, including the earlier `partition`-based approach ([`nullor-a`][nullor-a]), the current implementation ([`nullor-b`][nullor-b]), and several hoisting/minimal variants based on https://github.com/NixOS/nixpkgs/pull/525519#discussion_r3344312489.

Each variant was run 10 times against the same `hello` and `nixos` workloads from https://github.com/NixOS/nixpkgs/pull/525519#issuecomment-4577636095. Most metrics are deterministic; only `cpuTime` exhibits meaningful run-to-run variance.

The `minimal` variants are not complete candidate implementations. They are reduced experiments intended to stay as close as possible to the original implementation while selectively reproducing parts of the v2 behaviour. I include them primarily as reference points to help identify where individual costs are introduced.

Table

| Variant                                 | Workload | cpuTime                | nrFunctionCalls | nrPrimOpCalls | nrLookups    | nrThunks      | sets.bytes   | sets.number  |
| --------------------------------------- | -------- | ---------------------- | --------------- | ------------- | ------------ | ------------- | ------------ | ------------ |
| [base]                                  | hello    | 0.2342 ± 0.0091        | 79.73k          | 61.33k        | 59.00k       | 184.53k       | 25.76        | 43.01k       |
| [nullor-a]                              | hello    | 0.2414 ± 0.0118 ↑3.1%  | 80.53k ↑1.0%    | 61.31k        | 60.47k ↑2.5% | 186.52k ↑1.1% | 25.81        | 43.87k ↑2.0% |
| [nullor-b]                              | hello    | 0.2374 ± 0.0148 ↑1.4%  | 80.53k ↑1.0%    | 61.31k        | 59.98k ↑1.7% | 185.87k ↑0.7% | 25.80        | 43.70k ↑1.6% |
| [nullor-hoist-v2-check]                 | hello    | 0.2276 ± 0.0121 ↓-2.8% | 80.85k ↑1.4%    | 61.31k        | 59.82k ↑1.4% | 185.88k ↑0.7% | 25.80        | 43.70k ↑1.6% |
| [nullor-minimal]                        | hello    | 0.2292 ± 0.0137 ↓-2.1% | 79.89k          | 61.00k ↓-0.5% | 59.50k ↑0.8% | 185.38k       | 25.80        | 43.70k ↑1.6% |
| [nullor-minimal-hoist-attrset]          | hello    | 0.2404 ± 0.0115 ↑2.6%  | 79.89k          | 61.00k ↓-0.5% | 59.50k ↑0.8% | 185.38k       | 25.80        | 43.70k ↑1.6% |
| [nullor-minimal-hoist-v2-check-further] | hello    | 0.2417 ± 0.0085 ↑3.2%  | 80.85k ↑1.4%    | 61.31k        | 59.82k ↑1.4% | 185.88k ↑0.7% | 25.80        | 43.70k ↑1.6% |
| [base]                                  | nixos    | 2.91 ± 0.0458          | 4.05M           | 1.94M         | 2.74M        | 6.18M         | 211.73       | 1.52M        |
| [nullor-a]                              | nixos    | 2.90 ± 0.1830          | 4.06M           | 1.93M ↓-0.6%  | 2.78M ↑1.6%  | 6.24M ↑1.0%   | 213.72 ↑0.9% | 1.56M ↑2.5%  |
| [nullor-b]                              | nixos    | 2.83 ± 0.1886 ↓-2.9%   | 4.06M           | 1.93M         | 2.77M ↑1.0%  | 6.22M ↑0.7%   | 213.38 ↑0.8% | 1.55M ↑2.1%  |
| [nullor-hoist-v2-check]                 | nixos    | 2.77 ± 0.0366 ↓-4.8%   | 4.07M           | 1.93M         | 2.77M ↑0.9%  | 6.22M ↑0.8%   | 213.38 ↑0.8% | 1.55M ↑2.1%  |
| [nullor-minimal]                        | nixos    | 2.89 ± 0.0591 ↓-0.8%   | 4.05M           | 1.93M         | 2.76M ↑0.8%  | 6.21M ↑0.6%   | 213.40 ↑0.8% | 1.55M ↑2.1%  |
| [nullor-minimal-hoist-attrset]          | nixos    | 2.94 ± 0.0340 ↑0.8%    | 4.05M           | 1.93M         | 2.76M ↑0.8%  | 6.22M ↑0.7%   | 213.40 ↑0.8% | 1.55M ↑2.1%  |
| [nullor-minimal-hoist-v2-check-further] | nixos    | 2.93 ± 0.1659 ↑0.7%    | 4.07M           | 1.93M         | 2.77M ↑0.9%  | 6.22M ↑0.8%   | 213.38 ↑0.8% | 1.55M ↑2.1%  |

## Function and primop counts

The lowest function-call and primop counts are observed in the `minimal` variants, providing a useful reference point for the minimum overhead associated with introducing parts of the v2 behaviour.

Among the candidate implementations:
- `nullor-b` increases `nrFunctionCalls` by ~1.0% on `hello` and ~0.4% on `nixos`.
- `nullor-hoist-v2-check` increases function-call counts slightly further (~1.4% and ~0.5% respectively).
- Differences in `nrPrimOpCalls` between candidate implementations are negligible.

The data suggests that introducing the v2 machinery itself adds a small amount of call overhead, while the choice between candidate implementations has little effect on primop counts.

## Lookup behaviour

All variants increase lookup counts relative to base.

The `minimal` variants establish a lower bound of roughly +0.8% lookup overhead on both workloads.

Among the candidate implementations:
- `nullor-a` has the highest lookup counts (~1.6–2.5% above base).
- `nullor-b` reduces part of that overhead (~1.0% on `nixos`, ~1.7% on `hello`).
- `nullor-hoist-v2-check` recovers a further fraction (~0.9% and ~1.4% respectively).

Relative to `nullor-b`, hoisting the `elemType.merge ? v2` check appears to recover a small portion of the additional lookup cost, although all implementations remain above the base implementation.

## Thunks

Thunk counts move only modestly.
The `minimal` variants establish a lower bound of roughly +0.5–0.6% thunks compared to `base`.

- `nullor-a` is consistently furthest from base (~+1.0–1.1%).
- `nullor-b` and `nullor-hoist-v2-check` reduce part of that increase (~+0.7–0.8%).

The spread is small but directionally consistent across both workloads.

## Allocation metrics

All variants allocate slightly more than base.

Among the candidate implementations:
- `nullor-a` consistently allocates the most.
- `nullor-b` and `nullor-hoist-v2-check` have nearly identical allocation behaviour.
- Both remain slightly above the overhead observed in the `minimal` variants.

Allocation behaviour follows the same pattern as lookups and thunks: most of the increase relative to `base` is already present in the `minimal` variants, while the differences between candidate implementations are comparatively small.

## CPU time

Mean `cpuTime` varies by a few percent in both directions.

`nullor-hoist-v2-check` has the lowest observed mean CPU time in both workloads. However, `cpuTime` is the only non-deterministic metric collected here, and the observed differences are of a similar magnitude to the run-to-run variation. Furthermore, the deterministic counters show tradeoffs rather than a corresponding reduction in evaluation work: `nullor-hoist-v2-check` reduces lookup counts relative to `nullor-b`, but increases function-call counts slightly.

I therefore view the CPU-time measurements as useful context, but not strong evidence for preferring one implementation over another.

## Summary

The benchmarks do not identify a single implementation that dominates every metric.

The deterministic metrics show a fairly consistent progression:
- [`nullor-a`][nullor-a] has the highest lookup, thunk, and allocation overheads.
- [`nullor-b`][nullor-b] recovers a substantial fraction of that overhead.
- Hoisting the `elemType.merge ? v2` check recovers a further fraction of the lookup overhead, at the cost of slightly higher function-call counts.
- The remaining gap to `base` is already visible in the `minimal` variants, suggesting that much of the overhead comes from the v2 pattern itself rather than from a specific `nullOr` implementation detail.

`cpuTime` favors [`nullor-hoist-v2-check`][nullor-hoist-v2-check], but because that metric is non-deterministic and the deterministic counters show a tradeoff rather than a clear reduction in evaluation work, I do not treat that result as strong evidence of a real performance advantage.

[base]: https://github.com/NixOS/nixpkgs/commit/4100e830e085863741bc69b156ec4ccd53ab5be0
[nullor-a]: https://github.com/NixOS/nixpkgs/compare/4100e830e085863741bc69b156ec4ccd53ab5be0..1d1e2effabf811883ea57a22214ff0268b6e6479
[nullor-b]: https://github.com/NixOS/nixpkgs/compare/4100e830e085863741bc69b156ec4ccd53ab5be0..07b5c8aa2b0c05e4557af1b5fa901aeafd4d977d
[nullor-minimal]: https://github.com/NixOS/nixpkgs/compare/4100e830e085863741bc69b156ec4ccd53ab5be0..76e53e1dba4fef0956b032ced4d803764f1b45b6
[nullor-hoist-v2-check]: https://github.com/NixOS/nixpkgs/compare/4100e830e085863741bc69b156ec4ccd53ab5be0..36863300c9711e826d4bdf7b02b0b0d18ddd9505
[nullor-minimal-hoist-attrset]: https://github.com/NixOS/nixpkgs/compare/4100e830e085863741bc69b156ec4ccd53ab5be0..89c3b0787f5b014f5e4c093594b8835598a22555
[nullor-minimal-hoist-v2-check-further]: https://github.com/NixOS/nixpkgs/compare/4100e830e085863741bc69b156ec4ccd53ab5be0..9db1eb6cbb30a9b963ae3b3c159ffd80338c3279
