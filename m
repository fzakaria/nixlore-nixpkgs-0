From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.attrsets.recursiveUpdate: check if merge is necessary
Date: Tue, 14 Apr 2026 05:05:38 +0000
Message-ID: <469516.c4241414482@nixpkgs.nixlore.dev>
In-Reply-To: <469516@nixpkgs.nixlore.dev>
References: <469516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469516#issuecomment-4241414482
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran the benchmarks @hsjobeki requested. Three workloads: `hello.drvPath`, full top-level `.drvPaths`, and a minimal NixOS system eval.

**System info:**
```
Linux desktop 6.18.9 #1-NixOS SMP PREEMPT_DYNAMIC x86_64 GNU/Linux
AMD Ryzen 9 5950X 16-Core Processor, 128 GB RAM
nix (Nix) 2.33.3
```
**Method:** checked out the PR branch (`intersect-before-recursing`), compared HEAD~2 (baseline `82c3e33`) vs HEAD (`0e1c8bc`).
```bash
# hello.drvPath
NIX_SHOW_STATS=1 nix-instantiate --eval -E '(import ./. {}).hello.drvPath' 2>stats.json >/dev/null

# all top-level .drvPaths
NIX_SHOW_STATS=1 nix-instantiate --eval --strict \
  -E 'let pkgs = import ./. {}; in builtins.mapAttrs (n: v: let e = builtins.tryEval (v.drvPath or null); in if e.success then e.value else null) pkgs' \
  2>stats.json >/dev/null

# minimal NixOS system eval
NIX_SHOW_STATS=1 nix-instantiate -I nixpkgs=. --eval -E '
  let nixos = import ./nixos/lib/eval-config.nix {
    modules = [
      ./nixos/modules/profiles/minimal.nix
      { fileSystems."/" = { device = "/dev/sda1"; fsType = "ext4"; };
        boot.loader.grub.devices = ["/dev/sda"]; }
    ];
  }; in nixos.config.system.build.toplevel.drvPath
' >/dev/null 2>stats.json
```
### hello.drvPath (~950 derivations)

| metric | baseline | optimized | delta | % change |
|---|---|---|---|---|
| nrFunctionCalls | 165,588 | 165,550 | -38 | -0.02% |
| nrOpUpdates | 12,632 | 12,634 | +2 | +0.02% |
| nrOpUpdateValuesCopied | 967,100 | 967,100 | 0 | 0.00% |
| nrThunks | 179,755 | 179,734 | -21 | -0.01% |
| envs.number | 177,698 | 177,642 | -56 | -0.03% |
| sets.number | 19,894 | 19,893 | -1 | -0.01% |
| sets.bytes | 21,306,112 | 21,305,656 | -456 | -0.00% |
| list.bytes | 411,232 | 411,000 | -232 | -0.06% |
| gc.totalBytes | 35,695,120 | 35,687,920 | -7,200 | -0.02% |

### Full eval (all top-level .drvPaths)

| metric | baseline | optimized | delta | % change |
|---|---|---|---|---|
| nrFunctionCalls | 113,536,887 | 113,385,458 | -151,429 | -0.13% |
| nrOpUpdates | 22,607,372 | 22,628,618 | +21,246 | +0.09% |
| nrOpUpdateValuesCopied | 149,046,685 | 149,067,203 | +20,518 | +0.01% |
| nrThunks | 176,759,812 | 176,690,510 | -69,302 | -0.04% |
| envs.number | 127,838,187 | 127,644,409 | -193,778 | -0.15% |
| sets.number | 31,169,252 | 31,189,564 | +20,312 | +0.07% |
| sets.bytes | 5,287,896,832 | 5,289,082,176 | +1,185,344 | +0.02% |
| list.bytes | 369,845,512 | 369,494,016 | -351,496 | -0.10% |
| gc.totalBytes | 13,910,221,728 | 13,902,567,008 | -7,654,720 | -0.06% |

### Minimal NixOS system eval

| metric | baseline | optimized | delta | % change |
|---|---|---|---|---|
| nrFunctionCalls | 4,664,370 | 4,662,704 | -1,666 | -0.04% |
| nrOpUpdates | 560,897 | 561,243 | +346 | +0.06% |
| nrOpUpdateValuesCopied | 4,862,412 | 4,862,695 | +283 | +0.01% |
| nrThunks | 6,436,878 | 6,435,875 | -1,003 | -0.02% |
| envs.number | 5,385,583 | 5,383,299 | -2,284 | -0.04% |
| sets.number | 1,430,651 | 1,430,793 | +142 | +0.01% |
| sets.bytes | 192,065,368 | 192,066,984 | +1,616 | +0.00% |
| list.bytes | 12,896,256 | 12,889,424 | -6,832 | -0.05% |
| gc.totalBytes | 501,054,496 | 500,926,800 | -127,696 | -0.03% |

### Takeaway

All the deltas seem to be within noise, (<0.15% on every metric). Can't reproduce the optimization. This is proably because most inputs to recursiveUpdate overlap, so we don't really gain much wit hthe intersectAttrs check. Perhaps if we profile which callsites actually trigger recursiveUpdate with mostly-disjoint input then we could benefit.
