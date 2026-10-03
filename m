From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmrconfig: {fix build by pinning gcc15stdenv, cleanup}
Date: Sat, 03 Oct 2026 16:04:09 +0000
Message-ID: <569548.c5970871262@nixpkgs.nixlore.dev>
In-Reply-To: <569548@nixpkgs.nixlore.dev>
References: <569548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569548#issuecomment-5970871262
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would a compile flag like `-std=c++17` or `-std=gnu++17 perhaps work instead?

Nope, this one breaks at:
```nix
  env.NIX_CFLAGS_COMPILE = ''
      -std=c17
      -Wno-implicit-function-declaration
  '';
```
```
       > Running phase: buildPhase
       > build flags: SHELL=/nix/store/10dxp0qxqxxsyiljrh2kp0xqhz6arhcx-bash-5.3p15/bin/bash VERSION=1.1 GITCOUNT=0
       > gcc -g -O -Wall -Werror -DVERSION='"1.1.0"'   -c -o main.o main.c
       > gcc -g -O -Wall -Werror -DVERSION='"1.1.0"'   -c -o util.o util.c
       > util.c: In function 'is_file':
       > util.c:90:26: error: 'S_IFMT' undeclared (first use in this function)
       >    90 |     return (st.st_mode & S_IFMT) == S_IFREG;
       >       |                          ^~~~~~
       > util.c:90:26: note: each undeclared identifier is reported only once for each function it appears in
       > util.c:90:37: error: 'S_IFREG' undeclared (first use in this function); did you mean 'S_ISREG'?
       >    90 |     return (st.st_mode & S_IFMT) == S_IFREG;
       >       |                                     ^~~~~~~
       >       |                                     S_ISREG
       > make: *** [<builtin>: util.o] Error 1
```
