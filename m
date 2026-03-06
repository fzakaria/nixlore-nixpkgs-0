From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yquake2: move icon to spec-compliant location and fix build with GCC 15
Date: Fri, 06 Mar 2026 21:11:34 +0000
Message-ID: <492744.c4014183893@nixpkgs.nixlore.dev>
In-Reply-To: <492744@nixpkgs.nixlore.dev>
References: <492744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492744#issuecomment-4014183893
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Locally when I try to build it I get for `nix-build -A yquake2-ctf`:
```
make[1]: Entering directory '/build/source'
===> CC src/g_ai.c
In file included from src/header/local.h:30,
                 from src/g_ai.c:29:
src/header/shared.h:40:15: error: cannot use keyword 'false' as enumeration constant
   40 | typedef enum {false, true}  qboolean;
      |               ^~~~~
src/header/shared.h:40:15: note: 'false' is a keyword with '-std=c23' onwards
make[1]: *** [Makefile:163: build/src/g_ai.o] Error 1
```
