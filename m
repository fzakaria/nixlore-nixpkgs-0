From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] various: reduce // merges, optimize ++ chains across hot paths
Date: Tue, 14 Apr 2026 03:54:45 +0000
Message-ID: <506793.c4241204360@nixpkgs.nixlore.dev>
In-Reply-To: <506793@nixpkgs.nixlore.dev>
References: <506793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506793#issuecomment-4241204360
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reproducing it on my system:

```
Linux desktop 6.18.9 #1-NixOS SMP PREEMPT_DYNAMIC x86_64 GNU/Linux
AMD Ryzen 9 5950X 16-Core Processor, 128 GB RAM
nix (Nix) 2.33.3
```

```bash
# hello.drvPath
NIX_SHOW_STATS=1 nix-instantiate --eval -E '(import ./. {}).hello.drvPath' 2>stats.json >/dev/null

# all top-level .drvPaths
NIX_SHOW_STATS=1 nix-instantiate --eval --strict \
  -E 'let pkgs = import ./. {}; in builtins.mapAttrs (n: v: let e = builtins.tryEval (v.drvPath or null); in if e.success then e.value else null) pkgs' \
  2>stats.json >/dev/null
```

### hello.drvPath (~950 derivations in closure)

| metric | baseline | optimized | % change | PR claimed |
|---|---|---|---|---|
| nrFunctionCalls | 152,146 | 151,377 | **-0.51%** | -0.51% |
| nrOpUpdates | 30,776 | 26,670 | **-13.34%** | -15.68% |
| nrOpUpdateValuesCopied | 880,325 | 848,380 | **-3.63%** | -0.47% |
| envs.number | 172,219 | 171,427 | **-0.46%** | -0.46% |
| sets.number | 52,510 | 50,907 | **-3.05%** | -3.05% |
| sets.bytes | 22,680,128 | 22,199,624 | **-2.12%** | -0.02% |
| list.bytes | 727,600 | 795,592 | **+9.34%** | +9.77% |
| list.concats | 3,412 | 4,541 | **+33.09%** | +33.11% |
| nrThunks | 257,804 | 261,638 | **+1.49%** | +1.40% |
| gc.totalBytes | 44,079,168 | 43,588,944 | **-1.11%** | +0.24% |

### Full eval (all top-level .drvPaths)

| metric | baseline | optimized | % change | PR claimed |
|---|---|---|---|---|
| nrFunctionCalls | 106,853,787 | 106,411,994 | **-0.41%** | -0.40% |
| nrOpUpdates | 20,840,044 | 17,957,052 | **-13.83%** | -15.01% |
| nrOpUpdateValuesCopied | 188,118,714 | 163,341,696 | **-13.17%** | -2.75% |
| envs.number | 120,331,574 | 119,889,014 | **-0.37%** | -0.36% |
| sets.number | 31,778,691 | 30,482,667 | **-4.08%** | -3.96% |
| sets.bytes | 6,253,140,712 | 5,861,718,456 | **-6.26%** | — |
| list.bytes | 366,748,576 | 401,685,256 | **+9.53%** | — |
| list.concats | 8,669,428 | 7,862,458 | **-9.31%** | -9.16% |
| nrThunks | 181,137,877 | 182,869,674 | **+0.96%** | +0.93% |
| gc.totalBytes | 15,416,959,456 | 14,931,196,048 | **-3.15%** | -0.10% |
