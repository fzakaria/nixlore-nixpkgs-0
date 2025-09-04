From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vimPlugins.fzf-lua
Date: Thu, 04 Sep 2025 08:10:31 +0000
Message-ID: <437688.c3252431811@nixpkgs.nixlore.dev>
In-Reply-To: <437688@nixpkgs.nixlore.dev>
References: <437688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437688#issuecomment-3252431811
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i can reproduce it on the free arm vms on oracle cloud

 `lscpu` output
```
Architecture:                aarch64
  CPU op-mode(s):            32-bit, 64-bit
  Byte Order:                Little Endian
CPU(s):                      4
  On-line CPU(s) list:       0-3
Vendor ID:                   ARM
  BIOS Vendor ID:            QEMU
  Model name:                Neoverse-N1
    BIOS Model name:         virt-4.2  CPU @ 2.0GHz
    BIOS CPU family:         1
    Model:                   1
    Thread(s) per core:      1
    Core(s) per cluster:     4
    Socket(s):               1
    Cluster(s):              1
    Stepping:                r3p1
    BogoMIPS:                50.00
    Flags:                   fp asimd evtstrm aes pmull sha1 sha2 crc32 atomics fphp asimdhp cpuid asimdrdm lrcpc dcpop asimddp
NUMA:                        
  NUMA node(s):              1
  NUMA node0 CPU(s):         0-3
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
  Retbleed:                  Not affected
  Spec rstack overflow:      Not affected
  Spec store bypass:         Mitigation; Speculative Store Bypass disabled via prctl
  Spectre v1:                Mitigation; __user pointer sanitization
  Spectre v2:                Mitigation; CSV2, BHB
  Srbds:                     Not affected
  Tsa:                       Not affected
  Tsx async abort:           Not affected
```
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
unpacking source archive /nix/store/ds4pv6j8lwvcv44x20qs50wx8g82rb8v-source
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

NVIM v0.11.3

[1mTotal number of cases:[0m 102
[1mTotal number of groups:[0m 13

tests/actions_spec.lua: [1;31mx[0m
tests/api_spec.lua: [1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m
tests/cache_spec.lua: [1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m
tests/devicons_spec.lua: [1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m
tests/files_spec.lua: [1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;31mx[0m
tests/grep_spec.lua: [1;32mo[0m[1;32mo[0m
tests/headless_spec.lua: [1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m
tests/init_spec.lua: [1;32mo[0m[1;32mo[0m
tests/libuv_spec.lua: [1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m
tests/minicons_spec.lua: [1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m
tests/path_spec.lua: [1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m
tests/utils_spec.lua: [1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m
tests/win_spec.lua: [1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;31mx[0m[1;32mo[0m

[1mFails (3) and Notes (0)[0m
[1;31mFAIL[0m in tests/actions_spec.lua | actions | ui don't freeze on error:
  [1mFailed expectation for screenshot equality to reference at "tests/screenshots/tests-actions_spec.lua---actions---ui-don't-freeze-on-error".[0m
  Different `text` cell at line 4 column 11. Reference: "u". Observed: " ".
  Reference:
  --|---------|---------|---------|---------|---------|---------|----
  01|                                                                
  02|~                                                               
  03|~      ╭─────────────────────────────────────────────────╮      
  04|~      │> ui should not freeze on action error       0/2 │      
  05|~      │──────────────────────────────────────────────── │      
  06|~      │                                                 │      
  07|~      │                                                 │      
  08|~      │                                                 │      
  09|~      │                                                 │      
  10|~      │                                                 │      
  11|~      │                                                 │      
  12|~      │                                                 │      
  13|~      │                                                 │      
  14|~      │                                                 │      
  15|~      │                                                 │      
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
  28|-- TERMINAL --                                1,3           All 
  
  Observed:
  --|---------|---------|---------|---------|---------|---------|----
  01|                                                                
  02|~                                                               
  03|~      ╭─────────────────────────────────────────────────╮      
  04|~      │>                                            2/2 │      
  05|~      │──────────────────────────────────────────────── │      
  06|~      │▌ aaa                                            │      
  07|~      │  bbb                                            │      
  08|~      │                                                 │      
  09|~      │                                                 │      
  10|~      │                                                 │      
  11|~      │                                                 │      
  12|~      │                                                 │      
  13|~      │                                                 │      
  14|~      │                                                 │      
  15|~      │                                                 │      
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
    /build/source/lua/fzf-lua/test/helpers.lua:268
    tests/actions_spec.lua:28

[1;31mFAIL[0m in tests/files_spec.lua | files | preview should work after chdir #1864:
  [1mFailed expectation for screenshot equality to reference at "tests/screenshots/tests-files_spec.lua---files---preview-should-work-after-chdir-#1864".[0m
  Different `text` cell at line 14 column 28. Reference: " ". Observed: "─".
  Reference:
  --|---------|---------|---------|---------|---------|---------|----
  01|                                                                
  02|~                                                               
  03|~      ╭───────────────────── Files ─────────────────────╮      
  04|~      │>                                      83/83 (0) │      
  05|~      │──────────────────────────────────────────────── │      
  06|~      │  LICENSE                                       ││      
  07|~      │▌ Makefile                                       │      
  08|~      │  OPTIONS.md                                     │      
  09|~      │  README-Win.md                                  │      
  10|~      │  README.md                                      │      
  11|~      │  autoload/fzf_lua.vim                           │      
  12|~      │  autoload/health/fzf_lua.vim                    │      
  13|~      ╰─────────────────────────────────────────────────╯      
  14|~      ╭─────────────────── Makefile ────────────────────╮      
  15|~      │  1 nvim ?= nvim                                        
  16|~      │  2                                              │      
  17|~      │  3 #                                            │      
  18|~      │  4 # Run all tests or specic module tests       │      
  19|~      │  5 #                                            │      
  20|~      │  6 # Test both stable and nightly (assuming `nv`│      
  21|~      │  7 # `make test nvim=nv` or `make test nvim="nvi│      
  22|~      ╰─────────────────────────────────────────────────╯      
  23|~                                                               
  24|[No Name]                                     0,0-1          All
  25|                                                                
  26|                                                                
  27|                                                                
  28|-- TERMINAL --                                1,3           All 
  
  Observed:
  --|---------|---------|---------|---------|---------|---------|----
  01|                                                                
  02|~                                                               
  03|~      ╭───────────────────── Files ─────────────────────╮      
  04|~      │>                                      83/83 (0) │      
  05|~      │──────────────────────────────────────────────── │      
  06|~      │  LICENSE                                       ││      
  07|~      │▌ Makefile                                       │      
  08|~      │  OPTIONS.md                                     │      
  09|~      │  README-Win.md                                  │      
  10|~      │  README.md                                      │      
  11|~      │  autoload/fzf_lua.vim                           │      
  12|~      │  autoload/health/fzf_lua.vim                    │      
  13|~      ╰─────────────────────────────────────────────────╯      
  14|~      ╭──────────────────── LICENSE ────────────────────╮      
  15|~      │  1 MIT License                                         
  16|~      │  2                                                     
  17|~      │  3 Copyright (c) 2021 iBhagwan                         
  18|~      │  4                                              │      
  19|~      │  5 Permission is hereby granted, free of charge,│      
  20|~      │  6 of this software and associated documentation│      
  21|~      │  7 in the Software without restriction, includin│      
  22|~      ╰─────────────────────────────────────────────────╯      
  23|~                                                               
  24|[No Name]                                     0,0-1          All
  25|                                                                
  26|                                                                
  27|                                                                
  28|-- TERMINAL --                                1,3           All 
  Traceback:
    /build/source/lua/fzf-lua/test/screenshot.lua:210
    /build/source/lua/fzf-lua/test/helpers.lua:268
    /build/source/lua/fzf-lua/test/helpers.lua:483
    tests/files_spec.lua:174

[1;31mFAIL[0m in tests/win_spec.lua | win | previewer | split flex layout resize:
  [1mFailed expectation for screenshot equality to reference at "tests/screenshots/tests-win_spec.lua---win---previewer---split-flex-layout-resize".[0m
  Different `text` cell at line 14 column 31. Reference: "f". Observed: "─".
  Reference:
  --|---------|---------|---------|---------|---------|---------|----
  01|>                                                           3/3 
  02|─────────────────────────────────────────────────────────────── 
  03|▌ foo                                                           
  04|  bar                                                           
  05|  baz                                                           
  06|                                                                
  07|                                                                
  08|                                                                
  09|                                                                
  10|                                                                
  11|                                                                
  12|                                                                
  13|                                                                
  14|╭─────────────────────────────foo──────────────────────────────╮
  15|│  1 SELECTED FILE: foo                                        │
  16|│                                                              │
  17|│                                                              │
  18|│                                                              │
  19|│                                                              │
  20|│                                                              │
  21|│                                                              │
  22|│                                                              │
  23|╰──────────────────────────────────────────────────────────────╯
  24|</bhagwan/Sources/nvim/fzf-lua//27829:/bin/sh 1,3            All
  25|                                                                
  26|                                                                
  27|                                                                
  28|-- TERMINAL --                                                  
  
  Observed:
  --|---------|---------|---------|---------|---------|---------|----
  01|>                                                           3/3 
  02|─────────────────────────────────────────────────────────────── 
  03|▌ foo                                                           
  04|  bar                                                           
  05|  baz                                                           
  06|                                                                
  07|                                                                
  08|                                                                
  09|                                                                
  10|                                                                
  11|                                                                
  12|                                                                
  13|                                                                
  14|╭──────────────────────────────────────────────────────────────╮
  15|│                                                              │
  16|│                                                              │
  17|│                                                              │
  18|│                                                              │
  19|│                                                              │
  20|│                                                              │
  21|│                                                              │
  22|│                                                              │
  23|╰──────────────────────────────────────────────────────────────╯
  24|<ywa0i56d4a90fs77dj6im21jkf-bash-5.3p3/bin/sh 1,0-1          All
  25|                                                                
  26|                                                                
  27|                                                                
  28|-- TERMINAL --                                                  
  Traceback:
    /build/source/lua/fzf-lua/test/screenshot.lua:210
    /build/source/lua/fzf-lua/test/helpers.lua:268
    /build/source/lua/fzf-lua/test/helpers.lua:483
    tests/win_spec.lua:171

make: *** [Makefile:15: test] Error 1
```
