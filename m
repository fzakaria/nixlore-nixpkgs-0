From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimal-bootstrap: only create one derivation for mes sources
Date: Wed, 13 May 2026 21:00:01 +0000
Message-ID: <519568.c4445169772@nixpkgs.nixlore.dev>
In-Reply-To: <519568@nixpkgs.nixlore.dev>
References: <519568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519568#issuecomment-4445169772
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran `NIX_SHOW_STATS` benchmarks on this PR (`f9f91c13f378`) vs its base (`49259c53da90`, parent of `d0c02a72b153`).
```
Linux desktop 7.0.1 #1-NixOS SMP PREEMPT_DYNAMIC x86_64 GNU/Linux
AMD Ryzen 9 5950X 16-Core Processor, 128 GB RAM
nix (Nix) 2.32.1
```
```bash
# hello.drvPath
NIX_SHOW_STATS=1 NIX_SHOW_STATS_PATH=stats.json \
  nix-instantiate --eval --strict -E '(import ./. {}).hello.drvPath' >/dev/null

# git.drvPath  (matches the workload you used for the stats diff in the PR body)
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
| nrFunctionCalls | 97,813 | 77,998 | -19,815 | **-20.26%** |
| nrPrimOpCalls | 73,311 | 62,418 | -10,893 | **-14.86%** |
| nrThunks | 199,897 | 165,812 | -34,085 | **-17.05%** |
| nrAvoided | 181,413 | 148,692 | -32,721 | **-18.04%** |
| nrLookups | 79,314 | 62,338 | -16,976 | **-21.40%** |
| nrOpUpdates | 30,583 | 19,078 | -11,505 | **-37.62%** |
| envs.number | 117,435 | 94,029 | -23,406 | **-19.93%** |
| envs.bytes | 2,406,864 | 1,958,400 | -448,464 | **-18.63%** |
| list.bytes | 480,976 | 348,600 | -132,376 | **-27.52%** |
| list.concats | 3,140 | 2,839 | -301 | **-9.59%** |
| sets.number | 49,920 | 35,586 | -14,334 | **-28.71%** |
| sets.bytes | 22,139,152 | 21,073,264 | -1,065,888 | **-4.81%** |
| values.number | 617,228 | 572,380 | -44,848 | **-7.27%** |
| values.bytes | 9,875,648 | 9,158,080 | -717,568 | **-7.27%** |
| gc.totalBytes | 41,019,680 | 36,679,856 | -4,339,824 | **-10.58%** |

### `git.drvPath`

| metric | baseline | optimized | delta | % change |
|---|---|---|---|---|
| nrFunctionCalls | 223,514 | 203,699 | -19,815 | **-8.87%** |
| nrPrimOpCalls | 134,443 | 123,550 | -10,893 | **-8.10%** |
| nrThunks | 489,459 | 455,374 | -34,085 | **-6.96%** |
| nrAvoided | 400,597 | 367,876 | -32,721 | **-8.17%** |
| nrLookups | 165,942 | 148,966 | -16,976 | **-10.23%** |
| nrOpUpdates | 68,084 | 56,579 | -11,505 | **-16.90%** |
| envs.number | 268,441 | 245,035 | -23,406 | **-8.72%** |
| envs.bytes | 5,888,704 | 5,440,240 | -448,464 | **-7.62%** |
| list.bytes | 834,944 | 702,568 | -132,376 | **-15.85%** |
| list.concats | 16,423 | 16,122 | -301 | **-1.83%** |
| sets.number | 103,502 | 89,168 | -14,334 | **-13.85%** |
| sets.bytes | 43,799,536 | 42,733,648 | -1,065,888 | **-2.43%** |
| values.number | 1,120,888 | 1,076,040 | -44,848 | **-4.00%** |
| values.bytes | 17,934,208 | 17,216,640 | -717,568 | **-4.00%** |
| gc.totalBytes | 78,052,080 | 73,715,600 | -4,336,480 | **-5.56%** |

### Minimal NixOS system eval

| metric | baseline | optimized | delta | % change |
|---|---|---|---|---|
| nrFunctionCalls | 4,269,608 | 4,229,978 | -39,630 | **-0.93%** |
| nrPrimOpCalls | 2,004,873 | 1,983,083 | -21,790 | **-1.09%** |
| nrThunks | 6,359,300 | 6,291,123 | -68,177 | **-1.07%** |
| nrAvoided | 5,203,535 | 5,138,090 | -65,445 | **-1.26%** |
| nrLookups | 2,985,154 | 2,951,197 | -33,957 | **-1.14%** |
| nrOpUpdates | 615,237 | 592,227 | -23,010 | **-3.74%** |
| envs.number | 5,058,305 | 5,011,490 | -46,815 | **-0.93%** |
| envs.bytes | 98,680,136 | 97,783,136 | -897,000 | **-0.91%** |
| list.bytes | 11,451,192 | 11,186,440 | -264,752 | **-2.31%** |
| list.concats | 174,304 | 173,702 | -602 | **-0.35%** |
| sets.number | 1,520,120 | 1,491,442 | -28,678 | **-1.89%** |
| sets.bytes | 211,369,568 | 209,236,400 | -2,133,168 | **-1.01%** |
| values.number | 9,605,698 | 9,515,923 | -89,775 | **-0.93%** |
| values.bytes | 153,691,168 | 152,254,768 | -1,436,400 | **-0.93%** |
| gc.totalBytes | 530,541,424 | 521,650,768 | -8,890,656 | **-1.68%** |

### Wall-clock `cpuTime` (mean of N runs, same `nix-instantiate` invocations)

| workload | baseline (s) | optimized (s) | delta | % change |
|---|---|---|---|---|
| `hello.drvPath` (n=5) | 0.2917 | 0.2654 | -0.0263 | **-9.03%** |
| `git.drvPath` (n=5) | 0.5617 | 0.5111 | -0.0506 | **-9.01%** |
| Minimal NixOS system eval (n=3) | 3.4736 | 3.3883 | -0.0853 | -2.45% |
