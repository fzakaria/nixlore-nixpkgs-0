From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv.mkDerivation: follow-up performance improvements
Date: Mon, 04 May 2026 19:44:14 +0000
Message-ID: <513858.c4373983363@nixpkgs.nixlore.dev>
In-Reply-To: <513858@nixpkgs.nixlore.dev>
References: <513858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513858#issuecomment-4373983363
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran `NIX_SHOW_STATS` benchmarks on this branch (`e6d8cada1f37`) vs its base (`23c8e73103b1`).

```
Linux desktop 7.0.1 #1-NixOS SMP PREEMPT_DYNAMIC x86_64 GNU/Linux
AMD Ryzen 9 5950X 16-Core Processor, 128 GB RAM
nix (Nix) 2.32.1
```

```bash
# hello.drvPath
NIX_SHOW_STATS=1 NIX_SHOW_STATS_PATH=stats.json \
  nix-instantiate --eval --strict -E '(import ./. {}).hello.drvPath' >/dev/null

# git.drvPath  (matches the workload llakala used for the stats diffs in this PR)
NIX_SHOW_STATS=1 NIX_SHOW_STATS_PATH=stats.json \
  nix-instantiate --eval --strict -E '(import ./. {}).git.drvPath' >/dev/null

# minimal NixOS system eval
NIX_SHOW_STATS=1 NIX_SHOW_STATS_PATH=stats.json \
  nix-instantiate -I nixpkgs=. --eval -E '
    let nixos = import ./nixos/lib/eval-config.nix {
      modules = [ ./nixos/modules/profiles/minimal.nix
        { fileSystems."/" = { device = "/dev/sda1"; fsType = "ext4"; };
          boot.loader.grub.devices = ["/dev/sda"]; } ];
    }; in nixos.config.system.build.toplevel.drvPath
  ' >/dev/null
```

### `hello.drvPath`

| metric | baseline | optimized | delta | % change |
|---|---|---|---|---|
| nrFunctionCalls | 148,292 | 141,202 | -7,090 | **-4.78%** |
| nrPrimOpCalls | 110,695 | 104,080 | -6,615 | **-5.98%** |
| nrThunks | 247,387 | 238,409 | -8,978 | **-3.63%** |
| nrAvoided | 216,596 | 203,381 | -13,215 | **-6.10%** |
| nrLookups | 138,032 | 134,559 | -3,473 | **-2.52%** |
| nrOpUpdates | 30,831 | 30,483 | -348 | **-1.13%** |
| envs.number | 168,197 | 161,107 | -7,090 | **-4.22%** |
| envs.bytes | 3,275,312 | 3,158,272 | -117,040 | **-3.57%** |
| list.concats | 3,363 | 3,352 | -11 | **-0.33%** |
| sets.number | 52,121 | 51,984 | -137 | **-0.26%** |
| values.number | 669,700 | 657,170 | -12,530 | **-1.87%** |
| values.bytes | 10,715,200 | 10,514,720 | -200,480 | **-1.87%** |
| gc.totalBytes | 43,694,928 | 43,374,592 | -320,336 | **-0.73%** |

### `git.drvPath`

| metric | baseline | optimized | delta | % change |
|---|---|---|---|---|
| nrFunctionCalls | 346,523 | 297,778 | -48,745 | **-14.07%** |
| nrPrimOpCalls | 228,023 | 182,570 | -45,453 | **-19.93%** |
| nrThunks | 637,371 | 576,084 | -61,287 | **-9.62%** |
| nrAvoided | 547,296 | 456,818 | -90,478 | **-16.53%** |
| nrLookups | 270,813 | 246,760 | -24,053 | **-8.88%** |
| nrOpUpdates | 73,921 | 71,667 | -2,254 | **-3.05%** |
| envs.number | 393,138 | 344,393 | -48,745 | **-12.40%** |
| envs.bytes | 8,100,384 | 7,298,824 | -801,560 | **-9.90%** |
| list.bytes | 1,098,936 | 1,092,464 | -6,472 | **-0.59%** |
| list.concats | 20,011 | 17,706 | -2,305 | **-11.52%** |
| sets.number | 114,775 | 113,275 | -1,500 | **-1.31%** |
| values.number | 1,300,850 | 1,214,017 | -86,833 | **-6.68%** |
| values.bytes | 20,813,600 | 19,424,272 | -1,389,328 | **-6.68%** |
| gc.totalBytes | 85,509,776 | 83,229,088 | -2,280,688 | **-2.67%** |

### Minimal NixOS system eval

| metric | baseline | optimized | delta | % change |
|---|---|---|---|---|
| nrFunctionCalls | 4,693,639 | 4,493,760 | -199,879 | **-4.26%** |
| nrPrimOpCalls | 2,347,835 | 2,161,956 | -185,879 | **-7.92%** |
| nrThunks | 6,902,296 | 6,652,546 | -249,750 | **-3.62%** |
| nrAvoided | 5,740,596 | 5,370,609 | -369,987 | **-6.45%** |
| nrLookups | 3,351,334 | 3,253,109 | -98,225 | **-2.93%** |
| nrOpUpdates | 638,092 | 629,258 | -8,834 | **-1.38%** |
| envs.number | 5,487,984 | 5,288,105 | -199,879 | **-3.64%** |
| envs.bytes | 106,295,304 | 103,015,024 | -3,280,280 | **-3.09%** |
| list.bytes | 12,299,536 | 12,272,312 | -27,224 | **-0.22%** |
| list.concats | 189,578 | 179,102 | -10,476 | **-5.53%** |
| sets.number | 1,556,226 | 1,550,196 | -6,030 | **-0.39%** |
| sets.bytes | 216,480,256 | 216,163,888 | -316,368 | **-0.15%** |
| values.number | 10,275,828 | 9,921,234 | -354,594 | **-3.45%** |
| values.bytes | 164,413,248 | 158,739,744 | -5,673,504 | **-3.45%** |
| gc.totalBytes | 556,392,608 | 547,065,808 | -9,326,800 | **-1.68%** |

### Wall-clock `cpuTime` (mean of N runs, same `nix-instantiate` invocations)

| workload | baseline (s) | optimized (s) | delta | % change |
|---|---|---|---|---|
| `hello.drvPath` (n=5) | 0.3043 | 0.3074 | +0.0031 | +1.03% (within noise) |
| `git.drvPath` (n=5) | 0.5829 | 0.5643 | -0.0185 | **-3.18%** |
| Minimal NixOS system eval (n=3) | 3.7936 | 3.7623 | -0.0314 | -0.83% |
