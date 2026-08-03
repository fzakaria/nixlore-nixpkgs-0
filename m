From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell-modules/generic-builder: move logic to higher scope
Date: Mon, 03 Aug 2026 22:24:55 +0000
Message-ID: <546701.c5172393955@nixpkgs.nixlore.dev>
In-Reply-To: <546701@nixpkgs.nixlore.dev>
References: <546701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546701#issuecomment-5172393955
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've dropped the last four commits. The first three should provide few little readability regressions.

Stats diff on evaluating `pkgs.shellcheck` compared to before this PR:
```json
{
  "attrset": {
    "lookups": "-9.84%",
    "merges": "-6.98%",
    "mergeCopies": "-0.67%"
  },
  "list": {
    "concats": "-7.3%"
  },
  "parser": {
    "expressions": "-0%"
  },
  "memoryBytes": {
    "envs": "-6.24%",
    "list": "-1.2%",
    "sets": "-1.59%",
    "symbols": null,
    "values": "-2.74%",
    "total": "-2.28%"
  },
  "speed": {
    "primops": "-6.31%",
    "functionCalls": "-4.35%",
    "thunksMade": "-5.17%",
    "thunksAvoided": "-6.67%"
  }
}
```
Note that the four commits that were dropped _would_ have resulted in this additional improvement if included:
```json
{
  "attrset": {
    "lookups": "-9.13%",
    "merges": "-0.87%",
    "mergeCopies": "-0.02%"
  },
  "list": {
    "concats": "-0.72%"
  },
  "parser": {
    "expressions": "+0%"
  },
  "memoryBytes": {
    "envs": "-1.39%",
    "list": "-1.02%",
    "sets": "-0.08%",
    "symbols": "+0.07%",
    "values": "-0.79%",
    "total": "-0.37%"
  },
  "speed": {
    "primops": "-2.07%",
    "functionCalls": "-2.37%",
    "thunksMade": "-1.57%",
    "thunksAvoided": "-0.6%"
  }
}
```
We could likely accomplish the majority of these improvements with very low-diff changes that preserve readability. Using the eval profiler, `buildPkgDb` accounts for 0.42% of eval time for shellcheck, and is only ever called with constant info. The same is true for `versionAtLeast` calls, which account for 0.16% of eval time. But I don't want to make these kinds of changes if they're not wanted.

Here's the evaluation time before this PR:
```
Benchmark 1: result/bin/nix-instantiate -A shellcheck
  Time (mean ± σ):      1.148 s ±  0.033 s    [User: 0.755 s, System: 0.193 s]
  Range (min … max):    1.097 s …  1.205 s    20 runs
```
And after:
```
Benchmark 2: result/bin/nix-instantiate -A shellcheck
  Time (mean ± σ):      1.082 s ±  0.024 s    [User: 0.712 s, System: 0.191 s]
  Range (min … max):    1.036 s …  1.116 s    20 runs
```
And here's what we would have gotten after the dropped PRs:
```
Benchmark 1: result/bin/nix-instantiate -A shellcheck
  Time (mean ± σ):      1.049 s ±  0.020 s    [User: 0.693 s, System: 0.187 s]
  Range (min … max):    1.014 s …  1.090 s    20 runs
```
