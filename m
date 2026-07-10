From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plwm: init at 0.5
Date: Fri, 10 Jul 2026 06:34:37 +0000
Message-ID: <425585.r4669121683@nixpkgs.nixlore.dev>
In-Reply-To: <425585@nixpkgs.nixlore.dev>
References: <425585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425585#pullrequestreview-4669121683
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are several compile errors similar to:

```
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/029bcj2xknxxs4dhacdnwcsgnib5jzja-bash-5.3p15/bin/bash
mkdir bin
gcc -c -std=c99 -I/nix/store/9vpfn44h5skj1hqh2yabcx8xj1b44pz7-swi-prolog-10.0.2/lib/swipl/include -Wall -Wextra -Wconversion -Wshadow -pedantic -pedantic-errors -O2 -fpic src/plx.c -o bin/plx.o
src/plx.c:118:45: error: ISO C forbids initialization between function pointer and 'void *' [-Wpedantic]
  118 |         { "x_open_display"            ,  2, x_open_display             , 0 }, /* pass "" for XOpenDisplay(NULL) */
      |                                             ^~~~~~~~~~~~~~
src/plx.c:118:45: note: (near initialization for 'predicates[0].function')
```
