From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] groff: 1.23.0 -> 1.24.1
Date: Sun, 01 Mar 2026 19:08:02 +0000
Message-ID: <481765.c3980801785@nixpkgs.nixlore.dev>
In-Reply-To: <481765@nixpkgs.nixlore.dev>
References: <481765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481765#issuecomment-3980801785
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this update breaks `man-db`, looks determinitstic:

```
$ nix build --no-link github:NixOS/nixpkgs/pull/481765/merge#man-db --cores 1
...
       > fatal.c:30:10: fatal error: verror.h: No such file or directory
       >    30 | #include "verror.h"
       >       |          ^~~~~~~~~~
       > compilation terminated.
       > make[2]: *** [Makefile:2406: libman_la-fatal.lo] Error 1
       > make[2]: Leaving directory '/build/source/lib'
       > make[1]: *** [Makefile:2289: all-recursive] Error 1
       > make[1]: Leaving directory '/build/source'
       > make: *** [Makefile:2221: all] Error 2
       For full logs, run:
         nix log /nix/store/r0a721avsbpwji7zaaa6lfw69j52fjqs-man-db-2.13.1.drv
```
