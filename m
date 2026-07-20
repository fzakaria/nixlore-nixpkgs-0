From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.attrsets.mergeAttrsList: simplify
Date: Mon, 20 Jul 2026 21:00:36 +0000
Message-ID: <541292.c5027233705@nixpkgs.nixlore.dev>
In-Reply-To: <541292@nixpkgs.nixlore.dev>
References: <541292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541292#issuecomment-5027233705
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does cause a regression. Whether it's acceptable is up to other reviewers,

### perf
Before:
```
 Performance counter stats for 'result/bin/nix eval --expr let result = import pkgs/top-level/by-name-overlay.nix ./pkgs/by-name result (import ./. {}); in builtins.deepSeq (builtins.attrNames result) null --impure':

                 0      context-switches:u               #      0.0 cs/sec  cs_per_second     
                 0      cpu-migrations:u                 #      0.0 migrations/sec  migrations_per_second
             4,187      page-faults:u                    #  43142.3 faults/sec  page_faults_per_second
             97.05 msec task-clock:u                     #      0.9 CPUs  CPUs_utilized       
           809,903      branch-misses:u                  #      1.7 %  branch_miss_rate         (50.52%)
        48,443,373      branches:u                       #    499.2 M/sec  branch_frequency     (48.47%)
       107,122,174      cpu-cycles:u                     #      1.1 GHz  cycles_frequency       (66.30%)
       217,842,946      instructions:u                   #      2.1 instructions  insn_per_cycle  (50.87%)
        17,840,655      stalled-cycles-frontend:u        #     0.17 frontend_cycles_idle        (52.10%)

       0.100739426 seconds time elapsed

       0.057436000 seconds user
       0.044344000 seconds sys
```
And after:
```
 Performance counter stats for 'result/bin/nix eval --expr let result = import pkgs/top-level/by-name-overlay.nix ./pkgs/by-name result (import ./. {}); in builtins.deepSeq (builtins.attrNames result) null --impure':
                 0      context-switches:u               #      0.0 cs/sec  cs_per_second     
                 0      cpu-migrations:u                 #      0.0 migrations/sec  migrations_per_second
             4,662      page-faults:u                    #  38051.9 faults/sec  page_faults_per_second
            122.52 msec task-clock:u                     #      0.9 CPUs  CPUs_utilized       
           901,535      branch-misses:u                  #      1.5 %  branch_miss_rate         (49.59%)
        58,801,156      branches:u                       #    479.9 M/sec  branch_frequency     (50.22%)
       138,860,029      cpu-cycles:u                     #      1.1 GHz  cycles_frequency       (67.43%)
       319,413,599      instructions:u                   #      2.3 instructions  insn_per_cycle  (51.71%)
        21,678,705      stalled-cycles-frontend:u        #     0.15 frontend_cycles_idle        (50.72%)

       0.128436076 seconds time elapsed

       0.069881000 seconds user
       0.059260000 seconds sys
```

### hyperfine

Before:
```
  Time (mean ± σ):      53.2 ms ±   1.7 ms    [User: 27.7 ms, System: 25.7 ms]
  Range (min … max):    50.0 ms …  57.3 ms    50 runs
```
And after:
```
  Time (mean ± σ):      60.2 ms ±   1.1 ms    [User: 33.4 ms, System: 27.0 ms]
  Range (min … max):    58.0 ms …  62.8 ms    50 runs
```

### NIX_SHOW_STATS

```json
{
  "attrset": {
    "lookups": "+30.77%",
    "merges": "-99.74%",
    "mergeCopies": "-90.29%"
  },
  "list": {
    "concats": false
  },
  "parser": {
    "expressions": "-1.27%"
  },
  "memoryBytes": {
    "envs": "+1310.71%",
    "list": "+289.71%",
    "sets": "-28.03%",
    "symbols": "-0.01%",
    "values": "+112.33%",
    "total": "+28.44%"
  },
  "speed": {
    "primops": "+763.8%",
    "functionCalls": "+1360.03%",
    "thunksMade": "+319.39%",
    "thunksAvoided": "+1329.71%"
  }
}
```
Here's the same stats as an absolute diff:
```json
{
  "attrset": {
    "lookups": 4,
    "merges": -1514,
    "mergeCopies": -199294
  },
  "list": {
    "concats": false
  },
  "parser": {
    "expressions": -37
  },
  "memoryBytes": {
    "envs": 991840,
    "list": 514080,
    "sets": -1303696,
    "symbols": -14,
    "values": 1677344,
    "total": 1879554
  },
  "speed": {
    "primops": 40573,
    "functionCalls": 61990,
    "thunksMade": 19154,
    "thunksAvoided": 101045
  }
}
```
A stats diff this large is surprising to me. Maybe a laziness difference with `listToAttrs`?
