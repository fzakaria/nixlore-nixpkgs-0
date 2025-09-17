From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vimPlugins.fzf-lua
Date: Wed, 17 Sep 2025 15:13:24 +0000
Message-ID: <437688.c3303475891@nixpkgs.nixlore.dev>
In-Reply-To: <437688@nixpkgs.nixlore.dev>
References: <437688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437688#issuecomment-3303475891
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh yeah looking at it i can also get it to fail on amd64:

build log
```
structuredAttrs is enabled
Sourcing luarocks-move-data-hook.sh
Using luarocksMoveDataHook
Sourcing vim-gen-doc-hook
Sourcing vim-command-check-hook.sh
Using vimCommandCheckHook
Sourcing neovim-require-check-hook.sh
Using neovimRequireCheckHook
Sourcing luarocks-check-hook.sh
Sourcing vim-command-check-hook.sh
Using vimCommandCheckHook
Sourcing neovim-require-check-hook.sh
Using neovimRequireCheckHook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/khq4va4j7c4qaz7z4dfqzzq89qs93ygz-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
for nvim_exec in nvim; do \
	printf "\n======\n\n" ; \
	$nvim_exec --version | head -n 1 && echo '' ; \
	$nvim_exec --headless --noplugin -u ./scripts/minimal_init.lua \
		-l ./scripts/make_cli.lua ; \
done

======

NVIM v0.11.4

[1mTotal number of cases:[0m 193
[1mTotal number of groups:[0m 14

tests/actions_spec.lua: [1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;31mx[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m
tests/api_spec.lua: [1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m
tests/cache_spec.lua: [1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m
tests/devicons_spec.lua: [1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m
tests/files_spec.lua: [1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m
tests/grep_spec.lua: [1;32mo[0m[1;32mo[0m[1;32mo[0m
tests/headless_spec.lua: [1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m
tests/init_spec.lua: [1;32mo[0m[1;32mo[0m
tests/libuv_spec.lua: [1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m
tests/minicons_spec.lua: [1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m
tests/path_spec.lua: [1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m
tests/shell_spec.lua: [1;32mo[0m
tests/utils_spec.lua: [1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m
tests/win_spec.lua: [1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m

[1mFails (1) and Notes (0)[0m
[1;31mFAIL[0m in tests/actions_spec.lua | actions | vimcmd | 1 + args { "file_split" }:
  [1mFailed expectation for screenshot equality to reference at "tests/screenshots/tests-actions_spec.lua---actions---vimcmd---1-+-args-{-'file_split'-}".[0m
  Different `text` cell at line 15 column 29. Reference: " ". Observed: "─".
  Reference:
  --|---------|---------|---------|---------|---------|---------|----
  01|MIT License                                                     
  02|                                                                
  03|Copyrig╭───────────────────── Grep ──────────────────────╮      
  04|       │> Copyright \(c\) -- LICENSE             1/1 (0) │      
  05|Permiss│──────────────────────────────────────────────── │n obta
  06|ining a│  :: <ctrl-g> to Fuzzy Search                    │      
  07|of this│▌ LICENSE:3:1:Copyright (c) 2021 iBhagwan        │Softwa
  08|re"), t│                                                 │      
  09|in the │                                                 │itatio
  10|n the r│                                                 │      
  11|to use,│                                                 │se,@@@
  12|LICENSE│                                                 │   Top
  13|       │                                                 │      
  14|~      ╰─────────────────────────────────────────────────╯      
  15|~      ╭──────────────────── LICENSE ────────────────────╮      
  16|~      │  1 MIT License                                         
  17|~      │  2                                                     
  18|~      │  3 Copyright (c) 2021 iBhagwan                  │      
  19|~      │  4                                              │      
  20|~      │  5 Permission is hereby granted, free of charge,│      
  21|~      │  6 of this software and associated documentation│      
  22|~      ╰─────────────────────────────────────────────────╯      
  23|~                                                               
  24|[No Name]                                     0,0-1          All
  25|                                                                
  26|                                                                
  27|                                                                
  28|-- TERMINAL --                                1,29          All 
  
  Observed:
  --|---------|---------|---------|---------|---------|---------|----
  01|MIT License                                                     
  02|                                                                
  03|Copyrig╭───────────────────── Grep ──────────────────────╮      
  04|       │> Copyright \(c\) -- LICENSE             1/1 (0) │      
  05|Permiss│──────────────────────────────────────────────── │n obta
  06|ining a│  :: <ctrl-g> to Fuzzy Search                    │      
  07|of this│▌ LICENSE:3:1:Copyright (c) 2021 iBhagwan        │Softwa
  08|re"), t│                                                 │      
  09|in the │                                                 │itatio
  10|n the r│                                                 │      
  11|to use,│                                                 │se,@@@
  12|LICENSE│                                                 │   Top
  13|       │                                                 │      
  14|~      ╰─────────────────────────────────────────────────╯      
  15|~      ╭─────────────────────────────────────────────────╮      
  16|~      │                                                 │      
  17|~      │                                                 │      
  18|~      │                                                 │      
  19|~      │                                                 │      
  20|~      │                                                 │      
  21|~      │                                                 │      
  22|~      ╰─────────────────────────────────────────────────╯      
  23|~                                                               
  24|[No Name]                                     0,0-1          All
  25|                                                                
  26|                                                                
  27|                                                                
  28|-- TERMINAL --                                1,0-1         All 
  Traceback:
    /build/source/lua/fzf-lua/test/screenshot.lua:210
    /build/source/lua/fzf-lua/test/helpers.lua:290
    /build/source/lua/fzf-lua/test/helpers.lua:501
    tests/actions_spec.lua:138

make: *** [Makefile:15: test] Error 1

```
lscpu output
```
Architecture:                x86_64
  CPU op-mode(s):            32-bit, 64-bit
  Address sizes:             43 bits physical, 48 bits virtual
  Byte Order:                Little Endian
CPU(s):                      12
  On-line CPU(s) list:       0-11
Vendor ID:                   AuthenticAMD
  Model name:                AMD Ryzen 5 1600 Six-Core Processor
    CPU family:              23
    Model:                   8
    Thread(s) per core:      2
    Core(s) per socket:      6
    Socket(s):               1
    Stepping:                2
    Frequency boost:         enabled
    CPU(s) scaling MHz:      73%
    CPU max MHz:             3200.0000
    CPU min MHz:             1550.0000
    BogoMIPS:                6387.84
    Flags:                   fpu vme de pse tsc msr pae mce cx8 apic sep mtrr pge mca cmov pat pse36 clflush mmx fxsr sse sse2 ht syscall nx mmxext fxsr_opt pdpe1gb rdtscp lm constant_tsc rep_good nopl nonstop_tsc cpuid extd_apicid aper
                             fmperf rapl pni pclmulqdq monitor ssse3 fma cx16 sse4_1 sse4_2 movbe popcnt aes xsave avx f16c rdrand lahf_lm cmp_legacy extapic cr8_legacy abm sse4a misalignsse 3dnowprefetch osvw skinit wdt tce topoext per
                             fctr_core perfctr_nb bpext perfctr_llc mwaitx cpb hw_pstate ssbd ibpb vmmcall fsgsbase bmi1 avx2 smep bmi2 rdseed adx smap clflushopt sha_ni xsaveopt xsavec xgetbv1 clzero xsaveerptr arat npt lbrv svm_lock n
                             rip_save tsc_scale vmcb_clean flushbyasid decodeassists pausefilter pfthreshold avic v_vmsave_vmload vgif overflow_recov succor smca sev sev_es
Caches (sum of all):         
  L1d:                       192 KiB (6 instances)
  L1i:                       384 KiB (6 instances)
  L2:                        3 MiB (6 instances)
  L3:                        16 MiB (2 instances)
NUMA:                        
  NUMA node(s):              1
  NUMA node0 CPU(s):         0-11
Vulnerabilities:             
  Gather data sampling:      Not affected
  Ghostwrite:                Not affected
  Indirect target selection: Not affected
  Itlb multihit:             Not affected
  L1tf:                      Not affected
  Mds:                       Not affected
  Meltdown:                  Not affected
  Mmio stale data:           Not affected
  Old microcode:             Not affected
  Reg file data sampling:    Not affected
  Retbleed:                  Mitigation; untrained return thunk; SMT vulnerable
  Spec rstack overflow:      Mitigation; Safe RET
  Spec store bypass:         Mitigation; Speculative Store Bypass disabled via prctl
  Spectre v1:                Mitigation; usercopy/swapgs barriers and __user pointer sanitization
  Spectre v2:                Mitigation; Retpolines; IBPB conditional; STIBP disabled; RSB filling; PBRSB-eIBRS Not affected; BHI Not affected
  Srbds:                     Not affected
  Tsa:                       Not affected
  Tsx async abort:           Not affected
```
