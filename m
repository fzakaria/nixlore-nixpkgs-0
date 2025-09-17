From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vimPlugins.fzf-lua
Date: Wed, 17 Sep 2025 14:37:04 +0000
Message-ID: <437688.c3303318210@nixpkgs.nixlore.dev>
In-Reply-To: <437688@nixpkgs.nixlore.dev>
References: <437688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437688#issuecomment-3303318210
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i have had this occur both on unstable and also master. i have not tested this on unstable-small, but i don’t think it is part of unstable-small anyways.

relatedly i am today once again running into this build failure. this time it even happens on real arm64:

Build logs
```
structuredAttrs is enabled
Sourcing luarocks-check-hook.sh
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

tests/actions_spec.lua: [1;32mo[0m[1;31mx[0m[1;32mo[0m[1;31mx[0m[1;31mx[0m[1;32mo[0m[1;31mx[0m[1;31mx[0m[1;31mx[0m
tests/api_spec.lua: [1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;31mx[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m
tests/cache_spec.lua: [1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m
tests/devicons_spec.lua: [1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m
tests/files_spec.lua: [1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m
tests/grep_spec.lua: [1;32mo[0m[1;32mo[0m[1;31mx[0m
tests/headless_spec.lua: [1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m
tests/init_spec.lua: [1;32mo[0m[1;32mo[0m
tests/libuv_spec.lua: [1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m
tests/minicons_spec.lua: [1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m
tests/path_spec.lua: [1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m
tests/shell_spec.lua: [1;32mo[0m
tests/utils_spec.lua: [1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m
tests/win_spec.lua: [1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;31mx[0m[1;31mx[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;31mx[0m[1;31mx[0m[1;31mx[0m[1;31mx[0m[1;32mo[0m[1;32mo[0m[1;31mx[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;31mx[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;32mo[0m[1;31mx[0m[1;32mo[0m

[1mFails (17) and Notes (0)[0m
[1;31mFAIL[0m in tests/actions_spec.lua | actions | reload | 1 + args { "fzf_live" }:
  [1mFailed expectation for screenshot equality to reference at "tests/screenshots/tests-actions_spec.lua---actions---reload---1-+-args-{-'fzf_live'-}".[0m
  Different `text` cell at line 4 column 52. Reference: " ". Observed: "⠧".
  Reference:
  --|---------|---------|---------|---------|---------|---------|----
  01|                                                                
  02|~                                                               
  03|~      ╭─────────────────────────────────────────────────╮      
  04|~      │>                                            1/1 │      
  05|~      │──────────────────────────────────────────────── │      
  06|~      │▌ reloaded                                       │      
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
  04|~      │>                                          ⠧ 0/0 │      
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
  28|-- TERMINAL --                                1,0-1         All 
  Traceback:
    /build/source/lua/fzf-lua/test/screenshot.lua:210
    /build/source/lua/fzf-lua/test/helpers.lua:290
    /build/source/lua/fzf-lua/test/helpers.lua:501
    tests/actions_spec.lua:46

[1;31mFAIL[0m in tests/actions_spec.lua | actions | vimcmd | 1 + args { "drop" }:
  [1mFailed expectation for screenshot equality to reference at "tests/screenshots/tests-actions_spec.lua---actions---vimcmd---1-+-args-{-'drop'-}".[0m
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
  11|to use,│                                                 │se, an
  12|d/or se│                                                 │      
  13|copies │                                                 │Softwa
  14|re is  ╰─────────────────────────────────────────────────╯      
  15|furnish╭──────────────────── LICENSE ────────────────────╮      
  16|       │  1 MIT License                                         
  17|The abo│  2                                               l be i
  18|ncluded│  3 Copyright (c) 2021 iBhagwan                  │      
  19|copies │  4                                              │      
  20|       │  5 Permission is hereby granted, free of charge,│      
  21|THE SOF│  6 of this software and associated documentation│KIND, 
  22|EXPRESS╰─────────────────────────────────────────────────╯      
  23|IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCH@@@
  24|LICENSE                                       1,1            Top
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
  11|to use,│                                                 │se, an
  12|d/or se│                                                 │      
  13|copies │                                                 │Softwa
  14|re is  ╰─────────────────────────────────────────────────╯      
  15|furnish╭─────────────────────────────────────────────────╮      
  16|       │                                                 │      
  17|The abo│                                                 │l be i
  18|ncluded│                                                 │      
  19|copies │                                                 │      
  20|       │                                                 │      
  21|THE SOF│                                                 │KIND, 
  22|EXPRESS╰─────────────────────────────────────────────────╯      
  23|IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCH@@@
  24|LICENSE                                       1,1            Top
  25|                                                                
  26|                                                                
  27|                                                                
  28|-- TERMINAL --                                1,0-1         All 
  Traceback:
    /build/source/lua/fzf-lua/test/screenshot.lua:210
    /build/source/lua/fzf-lua/test/helpers.lua:290
    /build/source/lua/fzf-lua/test/helpers.lua:501
    tests/actions_spec.lua:138

[1;31mFAIL[0m in tests/actions_spec.lua | actions | vimcmd | 1 + args { "file_edit" }:
  [1mFailed expectation for screenshot equality to reference at "tests/screenshots/tests-actions_spec.lua---actions---vimcmd---1-+-args-{-'file_edit'-}".[0m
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
  11|to use,│                                                 │se, an
  12|d/or se│                                                 │      
  13|copies │                                                 │Softwa
  14|re is  ╰─────────────────────────────────────────────────╯      
  15|furnish╭──────────────────── LICENSE ────────────────────╮      
  16|       │  1 MIT License                                         
  17|The abo│  2                                               l be i
  18|ncluded│  3 Copyright (c) 2021 iBhagwan                  │      
  19|copies │  4                                              │      
  20|       │  5 Permission is hereby granted, free of charge,│      
  21|THE SOF│  6 of this software and associated documentation│KIND, 
  22|EXPRESS╰─────────────────────────────────────────────────╯      
  23|IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCH@@@
  24|LICENSE                                       1,1            Top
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
  11|to use,│                                                 │se, an
  12|d/or se│                                                 │      
  13|copies │                                                 │Softwa
  14|re is  ╰─────────────────────────────────────────────────╯      
  15|furnish╭─────────────────────────────────────────────────╮      
  16|       │                                                 │      
  17|The abo│                                                 │l be i
  18|ncluded│                                                 │      
  19|copies │                                                 │      
  20|       │                                                 │      
  21|THE SOF│                                                 │KIND, 
  22|EXPRESS╰─────────────────────────────────────────────────╯      
  23|IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCH@@@
  24|LICENSE                                       1,1            Top
  25|                                                                
  26|                                                                
  27|                                                                
  28|-- TERMINAL --                                1,0-1         All 
  Traceback:
    /build/source/lua/fzf-lua/test/screenshot.lua:210
    /build/source/lua/fzf-lua/test/helpers.lua:290
    /build/source/lua/fzf-lua/test/helpers.lua:501
    tests/actions_spec.lua:138

[1;31mFAIL[0m in tests/actions_spec.lua | actions | vimcmd | 1 + args { "file_vsplit" }:
  [1mFailed expectation for screenshot equality to reference at "tests/screenshots/tests-actions_spec.lua---actions---vimcmd---1-+-args-{-'file_vsplit'-}".[0m
  Different `text` cell at line 15 column 29. Reference: " ". Observed: "─".
  Reference:
  --|---------|---------|---------|---------|---------|---------|----
  01|MIT License                     │                               
  02|                                │~                              
  03|Copyrig╭───────────────────── Grep ──────────────────────╮      
  04|       │> Copyright \(c\) -- LICENSE             1/1 (0) │      
  05|Permiss│──────────────────────────────────────────────── │      
  06|ee of c│  :: <ctrl-g> to Fuzzy Search                    │      
  07|ining a│▌ LICENSE:3:1:Copyright (c) 2021 iBhagwan        │      
  08|of this│                                                 │      
  09|documen│                                                 │      
  10|re"), t│                                                 │      
  11|in the │                                                 │      
  12|ion, in│                                                 │      
  13|n the r│                                                 │      
  14|to use,╰─────────────────────────────────────────────────╯      
  15|lish, d╭──────────────────── LICENSE ────────────────────╮      
  16|d/or se│  1 MIT License                                         
  17|copies │  2                                                     
  18|ermit p│  3 Copyright (c) 2021 iBhagwan                  │      
  19|re is  │  4                                              │      
  20|furnish│  5 Permission is hereby granted, free of charge,│      
  21|he foll│  6 of this software and associated documentation│      
  22|       ╰─────────────────────────────────────────────────╯      
  23|The above copyright notice an@@@│~                              
  24|LICENSE       1,1            Top [No Name]    0,0-1          All
  25|                                                                
  26|                                                                
  27|                                                                
  28|-- TERMINAL --                                1,29          All 
  
  Observed:
  --|---------|---------|---------|---------|---------|---------|----
  01|MIT License                     │                               
  02|                                │~                              
  03|Copyrig╭───────────────────── Grep ──────────────────────╮      
  04|       │> Copyright \(c\) -- LICENSE             1/1 (0) │      
  05|Permiss│──────────────────────────────────────────────── │      
  06|ee of c│  :: <ctrl-g> to Fuzzy Search                    │      
  07|ining a│▌ LICENSE:3:1:Copyright (c) 2021 iBhagwan        │      
  08|of this│                                                 │      
  09|documen│                                                 │      
  10|re"), t│                                                 │      
  11|in the │                                                 │      
  12|ion, in│                                                 │      
  13|n the r│                                                 │      
  14|to use,╰─────────────────────────────────────────────────╯      
  15|lish, d╭─────────────────────────────────────────────────╮      
  16|d/or se│                                                 │      
  17|copies │                                                 │      
  18|ermit p│                                                 │      
  19|re is  │                                                 │      
  20|furnish│                                                 │      
  21|he foll│                                                 │      
  22|       ╰─────────────────────────────────────────────────╯      
  23|The above copyright notice an@@@│~                              
  24|LICENSE         1,1          Top [No Name]       0,0-1       All
  25|                                                                
  26|                                                                
  27|                                                                
  28|-- TERMINAL --                                1,0-1         All 
  Traceback:
    /build/source/lua/fzf-lua/test/screenshot.lua:210
    /build/source/lua/fzf-lua/test/helpers.lua:290
    /build/source/lua/fzf-lua/test/helpers.lua:501
    tests/actions_spec.lua:138

[1;31mFAIL[0m in tests/actions_spec.lua | actions | vimcmd | 1 + args { "file_tabedit" }:
  [1mFailed expectation for screenshot equality to reference at "tests/screenshots/tests-actions_spec.lua---actions---vimcmd---1-+-args-{-'file_tabedit'-}".[0m
  Different `text` cell at line 15 column 29. Reference: " ". Observed: "─".
  Reference:
  --|---------|---------|---------|---------|---------|---------|----
  01|2 sh                                                            
  02|MIT License                                                     
  03|       ╭───────────────────── Grep ──────────────────────╮      
  04|Copyrig│> Copyright \(c\) -- LICENSE             1/1 (0) │      
  05|       │──────────────────────────────────────────────── │      
  06|Permiss│  :: <ctrl-g> to Fuzzy Search                    │n obta
  07|ining a│▌ LICENSE:3:1:Copyright (c) 2021 iBhagwan        │      
  08|of this│                                                 │Softwa
  09|re"), t│                                                 │      
  10|in the │                                                 │itatio
  11|n the r│                                                 │      
  12|to use,│                                                 │se, an
  13|d/or se│                                                 │      
  14|copies ╰─────────────────────────────────────────────────╯Softwa
  15|re is  ╭──────────────────── LICENSE ────────────────────╮      
  16|furnish│  1 MIT License                                         
  17|       │  2                                                     
  18|The abo│  3 Copyright (c) 2021 iBhagwan                  │l be i
  19|ncluded│  4                                              │      
  20|copies │  5 Permission is hereby granted, free of charge,│      
  21|       │  6 of this software and associated documentation│      
  22|THE SOF╰─────────────────────────────────────────────────╯KIND, 
  23|EXPRESS OR                                                      
  24|LICENSE                                       1,1            Top
  25|                                                                
  26|                                                                
  27|                                                                
  28|-- TERMINAL --                                1,29          All 
  
  Observed:
  --|---------|---------|---------|---------|---------|---------|----
  01|2 sh                                                            
  02|MIT License                                                     
  03|       ╭───────────────────── Grep ──────────────────────╮      
  04|Copyrig│> Copyright \(c\) -- LICENSE             1/1 (0) │      
  05|       │──────────────────────────────────────────────── │      
  06|Permiss│  :: <ctrl-g> to Fuzzy Search                    │n obta
  07|ining a│▌ LICENSE:3:1:Copyright (c) 2021 iBhagwan        │      
  08|of this│                                                 │Softwa
  09|re"), t│                                                 │      
  10|in the │                                                 │itatio
  11|n the r│                                                 │      
  12|to use,│                                                 │se, an
  13|d/or se│                                                 │      
  14|copies ╰─────────────────────────────────────────────────╯Softwa
  15|re is  ╭─────────────────────────────────────────────────╮      
  16|furnish│                                                 │      
  17|       │                                                 │      
  18|The abo│                                                 │l be i
  19|ncluded│                                                 │      
  20|copies │                                                 │      
  21|       │                                                 │      
  22|THE SOF╰─────────────────────────────────────────────────╯KIND, 
  23|EXPRESS OR                                                      
  24|LICENSE                                       1,1            Top
  25|                                                                
  26|                                                                
  27|                                                                
  28|-- TERMINAL --                                1,29          All 
  Traceback:
    /build/source/lua/fzf-lua/test/screenshot.lua:210
    /build/source/lua/fzf-lua/test/helpers.lua:290
    /build/source/lua/fzf-lua/test/helpers.lua:501
    tests/actions_spec.lua:138

[1;31mFAIL[0m in tests/actions_spec.lua | actions | vimcmd | 1 + args { "file_open_in_background" }:
  [1mFailed expectation for screenshot equality to reference at "tests/screenshots/tests-actions_spec.lua---actions---vimcmd---1-+-args-{-'file_open_in_background'-}".[0m
  Different `text` cell at line 15 column 29. Reference: " ". Observed: "─".
  Reference:
  --|---------|---------|---------|---------|---------|---------|----
  01|                                                                
  02|~                                                               
  03|~      ╭───────────────────── Grep ──────────────────────╮      
  04|~      │> Copyright \(c\) -- LICENSE             1/1 (0) │      
  05|~      │──────────────────────────────────────────────── │      
  06|~      │  :: <ctrl-g> to Fuzzy Search                    │      
  07|~      │▌ LICENSE:3:1:Copyright (c) 2021 iBhagwan        │      
  08|~      │                                                 │      
  09|~      │                                                 │      
  10|~      │                                                 │      
  11|~      │                                                 │      
  12|~      │                                                 │      
  13|~      │                                                 │      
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
  01|                                                                
  02|~                                                               
  03|~      ╭───────────────────── Grep ──────────────────────╮      
  04|~      │> Copyright \(c\) -- LICENSE             1/1 (0) │      
  05|~      │──────────────────────────────────────────────── │      
  06|~      │  :: <ctrl-g> to Fuzzy Search                    │      
  07|~      │▌ LICENSE:3:1:Copyright (c) 2021 iBhagwan        │      
  08|~      │                                                 │      
  09|~      │                                                 │      
  10|~      │                                                 │      
  11|~      │                                                 │      
  12|~      │                                                 │      
  13|~      │                                                 │      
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

[1;31mFAIL[0m in tests/api_spec.lua | api | fzf_live | table + args { true }:
  [1mFailed expectation for screenshot equality to reference at "tests/screenshots/tests-api_spec.lua---api---fzf_live---table-+-args-{-true-}".[0m
  Different `text` cell at line 4 column 52. Reference: "0". Observed: "1".
  Reference:
  --|---------|---------|---------|---------|---------|---------|----
  01|                                                                
  02|~                                                               
  03|~      ╭─────────────────────────────────────────────────╮      
  04|~      │> 100                                    300/300 │      
  05|~      │──────────────────────────────────────────────── │      
  06|~      │▌ 1: foo                                        ││      
  07|~      │  2: bar                                         │      
  08|~      │  3: baz                                         │      
  09|~      │  4: foo                                         │      
  10|~      │  5: bar                                         │      
  11|~      │  6: baz                                         │      
  12|~      │  7: foo                                         │      
  13|~      │  8: bar                                         │      
  14|~      │  9: baz                                         │      
  15|~      │  10: foo                                        │      
  16|~      │  11: bar                                        │      
  17|~      │  12: baz                                        │      
  18|~      │  13: foo                                        │      
  19|~      │  14: bar                                        │      
  20|~      │  15: baz                                        │      
  21|~      │  16: foo                                        │      
  22|~      ╰─────────────────────────────────────────────────╯      
  23|~                                                               
  24|[No Name]                                     0,0-1          All
  25|                                                                
  26|                                                                
  27|                                                                
  28|-- TERMINAL --                                1,6           All 
  
  Observed:
  --|---------|---------|---------|---------|---------|---------|----
  01|                                                                
  02|~                                                               
  03|~      ╭─────────────────────────────────────────────────╮      
  04|~      │> 100                                    301/301 │      
  05|~      │──────────────────────────────────────────────── │      
  06|~      │▌ 1: foo                                        ││      
  07|~      │  2: bar                                         │      
  08|~      │  3: baz                                         │      
  09|~      │  4: foo                                         │      
  10|~      │  5: bar                                         │      
  11|~      │  6: baz                                         │      
  12|~      │  7: foo                                         │      
  13|~      │  8: bar                                         │      
  14|~      │  9: baz                                         │      
  15|~      │  10: foo                                        │      
  16|~      │  11: bar                                        │      
  17|~      │  12: baz                                        │      
  18|~      │  13: foo                                        │      
  19|~      │  14: bar                                        │      
  20|~      │  15: baz                                        │      
  21|~      │  16: foo                                        │      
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
    tests/api_spec.lua:95

[1;31mFAIL[0m in tests/grep_spec.lua | grep | search | regex | 1 + args { 1 }:
  [1mFailed expectation for screenshot equality to reference at "tests/screenshots/tests-grep_spec.lua---grep---search---regex---1-+-args-{-1-}".[0m
  Different `text` cell at line 15 column 26. Reference: " ". Observed: "─".
  Reference:
  --|---------|---------|---------|---------|---------|---------|----
  01|                                                                
  02|~                                                               
  03|~      ╭───────────────────── Grep ──────────────────────╮      
  04|~      │(~'"\/$?'`*&&||;[]<>) --tests/grep* >    2/2 (0) │      
  05|~      │──────────────────────────────────────────────── │      
  06|~      │  :: <ctrl-g> to Regex Search, Grep string: \(·· │      
  07|~      │  [DEBUG] [mt] rg --column --line-number --no-he │      
  08|~      │  ↳ ading --color=always --smart-case --max-colu │      
  09|~      │  ↳ mns=4096 --iglob 'tests/grep*' -e '\(\~'\''" │      
  10|~      │  ↳ \\/\$\?'\''`\*&&\|\|;\[]<>\)'                │      
  11|~      │▌  tests/grep_spec.lua:32:21:      search = [== │      
  12|~      │▌ ↳ =[(~'"\/$?'`*&&||;[]<>) --tests/grep*]===],  │      
  13|~      │                                                 │      
  14|~      ╰─────────────────────────────────────────────────╯      
  15|~      ╭───────────────── grep_spec.lua ─────────────────╮      
  16|~      │ 30       __expect_lines = true,                 │      
  17|~      │ 31       __screen_opts = screen_opts,           │      
  18|~      │ 32       search = [===[(~'"\/$?'`*&&||;[]<>) --t│      
  19|~      │ 33       debug = 1,                             │      
  20|~      │ 34       silent = true,                         │      
  21|~      │ 35       hidden = false,                        │      
  22|~      ╰─────────────────────────────────────────────────╯      
  23|~                                                               
  24|[No Name]                                     0,0-1          All
  25|                                                                
  26|                                                                
  27|                                                                
  28|-- TERMINAL --                                1,39          All 
  
  Observed:
  --|---------|---------|---------|---------|---------|---------|----
  01|                                                                
  02|~                                                               
  03|~      ╭───────────────────── Grep ──────────────────────╮      
  04|~      │(~'"\/$?'`*&&||;[]<>) --tests/grep* >    2/2 (0) │      
  05|~      │──────────────────────────────────────────────── │      
  06|~      │  :: <ctrl-g> to Regex Search, Grep string: \(·· │      
  07|~      │  [DEBUG] [mt] rg --column --line-number --no-he │      
  08|~      │  ↳ ading --color=always --smart-case --max-colu │      
  09|~      │  ↳ mns=4096 --iglob 'tests/grep*' -e '\(\~'\''" │      
  10|~      │  ↳ \\/\$\?'\''`\*&&\|\|;\[]<>\)'                │      
  11|~      │▌  tests/grep_spec.lua:32:21:      search = [== │      
  12|~      │▌ ↳ =[(~'"\/$?'`*&&||;[]<>) --tests/grep*]===],  │      
  13|~      │                                                 │      
  14|~      ╰─────────────────────────────────────────────────╯      
  15|~      ╭──────────────────── [DEBUG] ────────────────────╮      
  16|~      │  1 [DEBUG] [mt] rg --column --line-number --no-h│      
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
  28|-- TERMINAL --                                1,39          All 
  Traceback:
    /build/source/lua/fzf-lua/test/screenshot.lua:210
    /build/source/lua/fzf-lua/test/helpers.lua:290
    /build/source/lua/fzf-lua/test/helpers.lua:501
    tests/grep_spec.lua:29

[1;31mFAIL[0m in tests/win_spec.lua | win | previewer | split flex layout resize:
  [1mFailed expectation for screenshot equality to reference at "tests/screenshots/tests-win_spec.lua---win---previewer---split-flex-layout-resize-002".[0m
  Different `text` cell at line 1 column 23. Reference: "3". Observed: " ".
  Reference:
  --|---------|---------|---------|---------|---------|---------|-----
  01|>                     3/3 ╭─────────────────foo─────────────────╮
  02|───────────────────────── │  1 SELECTED FILE: foo               │
  03|▌ foo                     │                                     │
  04|  bar                     │                                     │
  05|  baz                     │                                     │
  06|                          │                                     │
  07|                          │                                     │
  08|                          │                                     │
  09|                          │                                     │
  10|                          │                                     │
  11|                          │                                     │
  12|                          │                                     │
  13|                          │                                     │
  14|                          │                                     │
  15|                          │                                     │
  16|                          │                                     │
  17|                          │                                     │
  18|                          │                                     │
  19|                          │                                     │
  20|                          │                                     │
  21|                          │                                     │
  22|                          │                                     │
  23|                          ╰─────────────────────────────────────╯
  24| > fzf-lua  fzf_exec                                             
  25|                                                                 
  26|                                                                 
  27|                                                                 
  28|-- TERMINAL --                                                   
  
  Observed:
  --|---------|---------|---------|---------|---------|---------|-----
  01|>                         ╭─────────────────foo─────────────────╮
  02|──────────────────────────│  1 SELECTED FILE: foo               │
  03|▌ foo                     │                                     │
  04|  bar                     │                                     │
  05|  baz                     │                                     │
  06|                          │                                     │
  07|                          │                                     │
  08|                          │                                     │
  09|                          │                                     │
  10|                          │                                     │
  11|                          │                                     │
  12|                          │                                     │
  13|                          │                                     │
  14|╭─────────────────────────│                                     │
  15|│                         │                                     │
  16|│                         │                                     │
  17|│                         │                                     │
  18|│                         │                                     │
  19|│                         │                                     │
  20|│                         │                                     │
  21|│                         │                                     │
  22|│                         │                                     │
  23|╰─────────────────────────╰─────────────────────────────────────╯
  24| > fzf-lua  fzf_exec                                             
  25|                                                                 
  26|                                                                 
  27|                                                                 
  28|-- TERMINAL --                                                   
  Traceback:
    /build/source/lua/fzf-lua/test/screenshot.lua:210
    /build/source/lua/fzf-lua/test/helpers.lua:290
    tests/win_spec.lua:197

[1;31mFAIL[0m in tests/win_spec.lua | win | previewer | split flex hidden:
  [1mFailed expectation for screenshot equality to reference at "tests/screenshots/tests-win_spec.lua---win---previewer---split-flex-hidden-002".[0m
  Different `text` cell at line 1 column 45. Reference: "f". Observed: "─".
  Reference:
  --|---------|---------|---------|---------|---------|---------|-----
  01|>                     3/3 ╭─────────────────foo─────────────────╮
  02|───────────────────────── │  1 SELECTED FILE: foo               │
  03|▌ foo                     │                                     │
  04|  bar                     │                                     │
  05|  baz                     │                                     │
  06|                          │                                     │
  07|                          │                                     │
  08|                          │                                     │
  09|                          │                                     │
  10|                          │                                     │
  11|                          │                                     │
  12|                          │                                     │
  13|                          │                                     │
  14|                          │                                     │
  15|                          │                                     │
  16|                          │                                     │
  17|                          │                                     │
  18|                          │                                     │
  19|                          │                                     │
  20|                          │                                     │
  21|                          │                                     │
  22|                          │                                     │
  23|                          ╰─────────────────────────────────────╯
  24| > fzf-lua  fzf_exec                                             
  25|                                                                 
  26|                                                                 
  27|                                                                 
  28|-- TERMINAL --                                                   
  
  Observed:
  --|---------|---------|---------|---------|---------|---------|-----
  01|>                     3/3 ╭─────────────────────────────────────╮
  02|───────────────────────── │                                     │
  03|▌ foo                     │                                     │
  04|  bar                     │                                     │
  05|  baz                     │                                     │
  06|                          │                                     │
  07|                          │                                     │
  08|                          │                                     │
  09|                          │                                     │
  10|                          │                                     │
  11|                          │                                     │
  12|                          │                                     │
  13|                          │                                     │
  14|                          │                                     │
  15|                          │                                     │
  16|                          │                                     │
  17|                          │                                     │
  18|                          │                                     │
  19|                          │                                     │
  20|                          │                                     │
  21|                          │                                     │
  22|                          │                                     │
  23|                          ╰─────────────────────────────────────╯
  24| > fzf-lua  fzf_exec                                             
  25|                                                                 
  26|                                                                 
  27|                                                                 
  28|-- TERMINAL --                                                   
  Traceback:
    /build/source/lua/fzf-lua/test/screenshot.lua:210
    /build/source/lua/fzf-lua/test/helpers.lua:290
    tests/win_spec.lua:219
    tests/win_spec.lua:251

[1;31mFAIL[0m in tests/win_spec.lua | win | toggle |  | 1 + args { "EF", {} }:
  [1mFailed expectation for screenshot equality to reference at "tests/screenshots/tests-win_spec.lua---win---toggle------1-+-args-{-'EF',-{}-}-002".[0m
  Different `text` cell at line 15 column 11. Reference: "f". Observed: " ".
  Reference:
  --|---------|---------|---------|---------|---------|---------|----
  01|                                                                
  02|~                                                               
  03|~      ╭─────────────────────────────────────────────────╮      
  04|~      │>                                            3/3 │      
  05|~      │──────────────────────────────────────────────── │      
  06|~      │▌ foo                                            │      
  07|~      │  bar                                            │      
  08|~      │  baz                                            │      
  09|~      │                                                 │      
  10|~      │                                                 │      
  11|~      │                                                 │      
  12|~      │                                                 │      
  13|~      │                                                 │      
  14|~      │╭───────────────────────────────────────────────╮│      
  15|~      ││ foo                                           ││      
  16|~      ││                                               ││      
  17|~      ││                                               ││      
  18|~      ││                                               ││      
  19|~      ││                                               ││      
  20|~      ││                                               ││      
  21|~      │╰───────────────────────────────────────────────╯│      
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
  04|~      │>                                            3/3 │      
  05|~      │──────────────────────────────────────────────── │      
  06|~      │▌ foo                                            │      
  07|~      │  bar                                            │      
  08|~      │  baz                                            │      
  09|~      │                                                 │      
  10|~      │                                                 │      
  11|~      │                                                 │      
  12|~      │                                                 │      
  13|~      │                                                 │      
  14|~      │╭───────────────────────────────────────────────╮│      
  15|~      ││                                               ││      
  16|~      ││                                               ││      
  17|~      ││                                               ││      
  18|~      ││                                               ││      
  19|~      ││                                               ││      
  20|~      ││                                               ││      
  21|~      │╰───────────────────────────────────────────────╯│      
  22|~      ╰─────────────────────────────────────────────────╯      
  23|~                                                               
  24|[No Name]                                     0,0-1          All
  25|                                                                
  26|                                                                
  27|                                                                
  28|-- TERMINAL --                                1,3           All 
  Traceback:
    /build/source/lua/fzf-lua/test/screenshot.lua:210
    /build/source/lua/fzf-lua/test/helpers.lua:290
    tests/win_spec.lua:219
    tests/win_spec.lua:294

[1;31mFAIL[0m in tests/win_spec.lua | win | toggle |  | 1 + args { "EF", {winopts = {split = "enew"}} }:
  [1mFailed expectation for screenshot equality to reference at "tests/screenshots/tests-win_spec.lua---win---toggle------1-+-args-{-'EF',-{winopts-=-{split-=-'enew'}}-}-002".[0m
  Different `text` cell at line 15 column 3. Reference: "f". Observed: " ".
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
  14|╭──────────────────────────────────────────────────────────────╮
  15|│ foo                                                          │
  16|│                                                              │
  17|│                                                              │
  18|│                                                              │
  19|│                                                              │
  20|│                                                              │
  21|│                                                              │
  22|│                                                              │
  23|╰──────────────────────────────────────────────────────────────╯
  24| > fzf-lua  fzf_exec                                            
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
  24| > fzf-lua  fzf_exec                                            
  25|                                                                
  26|                                                                
  27|                                                                
  28|-- TERMINAL --                                                  
  Traceback:
    /build/source/lua/fzf-lua/test/screenshot.lua:210
    /build/source/lua/fzf-lua/test/helpers.lua:290
    tests/win_spec.lua:219
    tests/win_spec.lua:294

[1;31mFAIL[0m in tests/win_spec.lua | win | toggle |  | 1 + args { "EF", {winopts = {preview = {layout = "horizontal"},split = "botright new"}} }:
  [1mFailed expectation for screenshot equality to reference at "tests/screenshots/tests-win_spec.lua---win---toggle------1-+-args-{-'EF',-{winopts-=-{preview-=-{layout-=-'horizontal'},split-=-'botright-new'}}-}-002".[0m
  Different `text` cell at line 14 column 29. Reference: "f". Observed: " ".
  Reference:
  --|---------|---------|---------|---------|---------|---------|----
  01|                                                                
  02|~                                                               
  03|~                                                               
  04|~                                                               
  05|~                                                               
  06|~                                                               
  07|~                                                               
  08|~                                                               
  09|~                                                               
  10|~                                                               
  11|~                                                               
  12|[No Name]                                     0,0-1          All
  13|>                     3/3 ╭────────────────────────────────────╮
  14|───────────────────────── │ foo                                │
  15|▌ foo                     │                                    │
  16|  bar                     │                                    │
  17|  baz                     │                                    │
  18|                          │                                    │
  19|                          │                                    │
  20|                          │                                    │
  21|                          │                                    │
  22|                          │                                    │
  23|                          ╰────────────────────────────────────╯
  24| > fzf-lua  fzf_exec                                            
  25|                                                                
  26|                                                                
  27|                                                                
  28|-- TERMINAL --                                                  
  
  Observed:
  --|---------|---------|---------|---------|---------|---------|----
  01|                                                                
  02|~                                                               
  03|~                                                               
  04|~                                                               
  05|~                                                               
  06|~                                                               
  07|~                                                               
  08|~                                                               
  09|~                                                               
  10|~                                                               
  11|~                                                               
  12|[No Name]                                     0,0-1          All
  13|>                     3/3 ╭────────────────────────────────────╮
  14|───────────────────────── │                                    │
  15|▌ foo                     │                                    │
  16|  bar                     │                                    │
  17|  baz                     │                                    │
  18|                          │                                    │
  19|                          │                                    │
  20|                          │                                    │
  21|                          │                                    │
  22|                          │                                    │
  23|                          ╰────────────────────────────────────╯
  24| > fzf-lua  fzf_exec                                            
  25|                                                                
  26|                                                                
  27|                                                                
  28|-- TERMINAL --                                                  
  Traceback:
    /build/source/lua/fzf-lua/test/screenshot.lua:210
    /build/source/lua/fzf-lua/test/helpers.lua:290
    tests/win_spec.lua:219
    tests/win_spec.lua:294

[1;31mFAIL[0m in tests/win_spec.lua | win | toggle |  | 1 + args { "EF", {profile = "border-fused"} }:
  [1mFailed expectation for screenshot equality to reference at "tests/screenshots/tests-win_spec.lua---win---toggle------1-+-args-{-'EF',-{profile-=-'border-fused'}-}-002".[0m
  Different `text` cell at line 15 column 9. Reference: "f". Observed: " ".
  Reference:
  --|---------|---------|---------|---------|---------|---------|----
  01|                                                                
  02|~                                                               
  03|~      ╭─────────────────────────────────────────────────╮      
  04|~      │>                                            3/3 │      
  05|~      │──────────────────────────────────────────────── │      
  06|~      │▌ foo                                            │      
  07|~      │  bar                                            │      
  08|~      │  baz                                            │      
  09|~      │                                                 │      
  10|~      │                                                 │      
  11|~      │                                                 │      
  12|~      │                                                 │      
  13|~      │                                                 │      
  14|~      │─────────────────────────────────────────────────│      
  15|~      │foo                                              │      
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
  04|~      │>                                            3/3 │      
  05|~      │──────────────────────────────────────────────── │      
  06|~      │▌ foo                                            │      
  07|~      │  bar                                            │      
  08|~      │  baz                                            │      
  09|~      │                                                 │      
  10|~      │                                                 │      
  11|~      │                                                 │      
  12|~      │                                                 │      
  13|~      │                                                 │      
  14|~      │─────────────────────────────────────────────────│      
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
  Traceback:
    /build/source/lua/fzf-lua/test/screenshot.lua:210
    /build/source/lua/fzf-lua/test/helpers.lua:290
    tests/win_spec.lua:219
    tests/win_spec.lua:294

[1;31mFAIL[0m in tests/win_spec.lua | win | toggle |  | 1 + args { "EF", {winopts = {preview = {vertical = "down:4"}}} }:
  [1mFailed expectation for screenshot equality to reference at "tests/screenshots/tests-win_spec.lua---win---toggle------1-+-args-{-'EF',-{winopts-=-{preview-=-{vertical-=-'down-4'}}}-}-002".[0m
  Different `text` cell at line 17 column 11. Reference: "f". Observed: " ".
  Reference:
  --|---------|---------|---------|---------|---------|---------|----
  01|                                                                
  02|~                                                               
  03|~      ╭─────────────────────────────────────────────────╮      
  04|~      │>                                            3/3 │      
  05|~      │──────────────────────────────────────────────── │      
  06|~      │▌ foo                                            │      
  07|~      │  bar                                            │      
  08|~      │  baz                                            │      
  09|~      │                                                 │      
  10|~      │                                                 │      
  11|~      │                                                 │      
  12|~      │                                                 │      
  13|~      │                                                 │      
  14|~      │                                                 │      
  15|~      │                                                 │      
  16|~      │╭───────────────────────────────────────────────╮│      
  17|~      ││ foo                                           ││      
  18|~      ││                                               ││      
  19|~      ││                                               ││      
  20|~      ││                                               ││      
  21|~      │╰───────────────────────────────────────────────╯│      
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
  04|~      │>                                            3/3 │      
  05|~      │──────────────────────────────────────────────── │      
  06|~      │▌ foo                                            │      
  07|~      │  bar                                            │      
  08|~      │  baz                                            │      
  09|~      │                                                 │      
  10|~      │                                                 │      
  11|~      │                                                 │      
  12|~      │                                                 │      
  13|~      │                                                 │      
  14|~      │                                                 │      
  15|~      │                                                 │      
  16|~      │╭───────────────────────────────────────────────╮│      
  17|~      ││                                               ││      
  18|~      ││                                               ││      
  19|~      ││                                               ││      
  20|~      ││                                               ││      
  21|~      │╰───────────────────────────────────────────────╯│      
  22|~      ╰─────────────────────────────────────────────────╯      
  23|~                                                               
  24|[No Name]                                     0,0-1          All
  25|                                                                
  26|                                                                
  27|                                                                
  28|-- TERMINAL --                                1,3           All 
  Traceback:
    /build/source/lua/fzf-lua/test/screenshot.lua:210
    /build/source/lua/fzf-lua/test/helpers.lua:290
    tests/win_spec.lua:219
    tests/win_spec.lua:294

[1;31mFAIL[0m in tests/win_spec.lua | win | toggle |  | 1 + args { "F", {profile = "border-fused"} }:
  [1mFailed expectation for screenshot equality to reference at "tests/screenshots/tests-win_spec.lua---win---toggle------1-+-args-{-'F',-{profile-=-'border-fused'}-}-002".[0m
  Different `text` cell at line 15 column 9. Reference: "f". Observed: " ".
  Reference:
  --|---------|---------|---------|---------|---------|---------|----
  01|                                                                
  02|~                                                               
  03|~      ╭─────────────────────────────────────────────────╮      
  04|~      │>                                            3/3 │      
  05|~      │──────────────────────────────────────────────── │      
  06|~      │▌ foo                                            │      
  07|~      │  bar                                            │      
  08|~      │  baz                                            │      
  09|~      │                                                 │      
  10|~      │                                                 │      
  11|~      │                                                 │      
  12|~      │                                                 │      
  13|~      │                                                 │      
  14|~      │─────────────────────────────────────────────────│      
  15|~      │foo                                              │      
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
  04|~      │>                                            3/3 │      
  05|~      │──────────────────────────────────────────────── │      
  06|~      │▌ foo                                            │      
  07|~      │  bar                                            │      
  08|~      │  baz                                            │      
  09|~      │                                                 │      
  10|~      │                                                 │      
  11|~      │                                                 │      
  12|~      │                                                 │      
  13|~      │                                                 │      
  14|~      │─────────────────────────────────────────────────│      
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
  Traceback:
    /build/source/lua/fzf-lua/test/screenshot.lua:210
    /build/source/lua/fzf-lua/test/helpers.lua:290
    tests/win_spec.lua:219
    tests/win_spec.lua:294

[1;31mFAIL[0m in tests/win_spec.lua | win | reuse | 1 + args { {winopts = {split = "enew"}} }:
  [1mFailed expectation for screenshot equality to reference at "tests/screenshots/tests-win_spec.lua---win---reuse---1-+-args-{-{winopts-=-{split-=-'enew'}}-}".[0m
  Different `text` cell at line 15 column 3. Reference: "r". Observed: " ".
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
  14|╭──────────────────────────────────────────────────────────────╮
  15|│ resue windows, change from builtin to fzf preview            │
  16|│                                                              │
  17|│                                                              │
  18|│                                                              │
  19|│                                                              │
  20|│                                                              │
  21|│                                                              │
  22|│                                                              │
  23|╰──────────────────────────────────────────────────────────────╯
  24| > fzf-lua  fzf_exec                                            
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
  24| > fzf-lua  fzf_exec                                            
  25|                                                                
  26|                                                                
  27|                                                                
  28|-- TERMINAL --                                                  
  Traceback:
    /build/source/lua/fzf-lua/test/screenshot.lua:210
    /build/source/lua/fzf-lua/test/helpers.lua:290
    /build/source/lua/fzf-lua/test/helpers.lua:501
    tests/win_spec.lua:330

make: *** [Makefile:15: test] Error 1
```
lscpu output:
```
Architecture:                aarch64
  CPU op-mode(s):            32-bit, 64-bit
  Byte Order:                Little Endian
CPU(s):                      4
  On-line CPU(s) list:       0-3
Vendor ID:                   ARM
  Model name:                Cortex-A72
    Model:                   3
    Thread(s) per core:      1
    Core(s) per cluster:     4
    Socket(s):               -
    Cluster(s):              1
    Stepping:                r0p3
    CPU(s) scaling MHz:      47%
    CPU max MHz:             1500.0000
    CPU min MHz:             600.0000
    BogoMIPS:                108.00
    Flags:                   fp asimd evtstrm crc32 cpuid
Caches (sum of all):         
  L1d:                       128 KiB (4 instances)
  L1i:                       192 KiB (4 instances)
  L2:                        1 MiB (1 instance)
NUMA:                        
  NUMA node(s):              1
  NUMA node0 CPU(s):         0-3
Vulnerabilities:             
  Gather data sampling:      Not affected
  Indirect target selection: Not affected
  Itlb multihit:             Not affected
  L1tf:                      Not affected
  Mds:                       Not affected
  Meltdown:                  Not affected
  Mmio stale data:           Not affected
  Reg file data sampling:    Not affected
  Retbleed:                  Not affected
  Spec rstack overflow:      Not affected
  Spec store bypass:         Vulnerable
  Spectre v1:                Mitigation; __user pointer sanitization
  Spectre v2:                Vulnerable
  Srbds:                     Not affected
  Tsx async abort:           Not affected
```
