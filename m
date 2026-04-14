From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: short-circuit mergeDefinitions for plain singletons
Date: Tue, 14 Apr 2026 05:37:44 +0000
Message-ID: <509195.c4241518277@nixpkgs.nixlore.dev>
In-Reply-To: <509195@nixpkgs.nixlore.dev>
References: <509195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509195#issuecomment-4241518277
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Independently reproduced the benchmarks

**System info:**
```
Linux desktop 6.18.9 #1-NixOS SMP PREEMPT_DYNAMIC x86_64 GNU/Linux
AMD Ryzen 9 5950X 16-Core Processor, 128 GB RAM
nix (Nix) 2.33.3
```

**Method:** `gh pr checkout 509195`, compared HEAD~1 (baseline `968bc288d79a`) vs HEAD (`a3b13a82d488`).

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
    modules = [ ./nixos/modules/profiles/minimal.nix
      { fileSystems."/" = { device = "/dev/sda1"; fsType = "ext4"; };
        boot.loader.grub.devices = ["/dev/sda"]; } ];
  }; in nixos.config.system.build.toplevel.drvPath
' >/dev/null 2>stats.json
```

### hello.drvPath (~950 derivations)

| metric | baseline | optimized | delta | % change |
|---|---|---|---|---|
| cpuTime | 0.375s | 0.328s | -0.047s | **-12.64%** |
| nrFunctionCalls | 152,137 | 148,447 | -3,690 | **-2.43%** |
| nrThunks | 258,004 | 254,410 | -3,594 | **-1.39%** |
| nrAvoided | 214,792 | 210,913 | -3,879 | **-1.81%** |
| envs.number | 172,210 | 168,052 | -4,158 | **-2.41%** |
| envs.bytes | 3,328,136 | 3,257,672 | -70,464 | **-2.12%** |
| sets.number | 52,504 | 52,012 | -492 | **-0.94%** |
| list.bytes | 727,544 | 717,704 | -9,840 | **-1.35%** |
| gc.totalBytes | 44,056,064 | 43,888,128 | -167,936 | -0.38% |

### Full eval (all top-level .drvPaths)

| metric | baseline | optimized | delta | % change |
|---|---|---|---|---|
| cpuTime | 142.613s | 133.709s | -8.904s | **-6.24%** |
| nrFunctionCalls | 107,360,603 | 104,356,758 | -3,003,845 | **-2.80%** |
| nrThunks | 181,886,602 | 178,953,365 | -2,933,237 | **-1.61%** |
| nrAvoided | 160,003,520 | 156,845,619 | -3,157,901 | **-1.97%** |
| envs.number | 120,929,023 | 117,542,320 | -3,386,703 | **-2.80%** |
| envs.bytes | 2,505,466,272 | 2,448,075,008 | -57,391,264 | **-2.29%** |
| sets.number | 31,934,270 | 31,533,752 | -400,518 | **-1.25%** |
| list.bytes | 367,990,760 | 359,980,432 | -8,010,328 | **-2.18%** |
| gc.totalBytes | 15,464,670,608 | 15,325,093,456 | -139,577,152 | **-0.90%** |

### Minimal NixOS system eval

| metric | baseline | optimized | delta | % change |
|---|---|---|---|---|
| cpuTime | 3.515s | 3.620s | +0.105s | +2.99% |
| nrFunctionCalls | 4,819,529 | 4,690,489 | -129,040 | **-2.68%** |
| nrThunks | 7,122,340 | 7,050,040 | -72,300 | **-1.02%** |
| nrAvoided | 5,705,609 | 5,604,633 | -100,976 | **-1.77%** |
| envs.number | 5,607,781 | 5,475,722 | -132,059 | **-2.35%** |
| envs.bytes | 107,866,480 | 105,615,936 | -2,250,544 | **-2.09%** |
| sets.number | 1,554,165 | 1,536,957 | -17,208 | **-1.11%** |
| list.bytes | 13,354,568 | 13,010,424 | -344,144 | **-2.58%** |
| gc.totalBytes | 560,024,224 | 555,101,216 | -4,923,008 | **-0.88%** |
