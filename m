From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dos2unix: 7.5.5 -> 7.5.6
Date: Mon, 10 Aug 2026 20:51:01 +0000
Message-ID: <528086.c5245818323@nixpkgs.nixlore.dev>
In-Reply-To: <528086@nixpkgs.nixlore.dev>
References: <528086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528086#issuecomment-5245818323
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin now somehow fails:
```
2026-08-10T18:21:34.5417610Z dos2unix> no configure script, doing nothing
2026-08-10T18:21:34.5465660Z dos2unix> Running phase: buildPhase
2026-08-10T18:21:34.5552350Z dos2unix> build flags: -j3 SHELL=/nix/store/y3ls2pccgxg9yw5jsqillvp1xgldzy5f-bash-5.3p15/bin/bash prefix=/nix/store/42yiijc5ihnkqapnhcjwvbni58vpga6n-dos2unix-7.5.6
2026-08-10T18:21:34.8475520Z dos2unix> clang   -DVER_REVISION=\"7.5.6\" -DVER_DATE=\"2026-05-28\" -DVER_AUTHOR=\"'Erwin Waterlander'\" -DDEBUG=0 -I/usr/local/include  -DD2U_UNICODE -D_LARGEFILE_SOURCE -D_FILE_OFFSET_BITS=64 -DENABLE_NLS -DLOCALEDIR=\"/nix/store/42yiijc5ihnkqapnhcjwvbni58vpga6n-dos2unix-7.5.6/share/locale\" -DPACKAGE=\"dos2unix\" -O2 -Wall -Wextra -Wconversion    -c dos2unix.c -o dos2unix.o
2026-08-10T18:21:34.8478070Z dos2unix> clang   -DVER_REVISION=\"7.5.6\" -DVER_DATE=\"2026-05-28\" -DVER_AUTHOR=\"'Erwin Waterlander'\" -DDEBUG=0 -I/usr/local/include  -DD2U_UNICODE -D_LARGEFILE_SOURCE -D_FILE_OFFSET_BITS=64 -DENABLE_NLS -DLOCALEDIR=\"/nix/store/42yiijc5ihnkqapnhcjwvbni58vpga6n-dos2unix-7.5.6/share/locale\" -DPACKAGE=\"dos2unix\" -O2 -Wall -Wextra -Wconversion    -c querycp.c -o querycp.o
2026-08-10T18:21:34.8498710Z dos2unix> clang   -DVER_REVISION=\"7.5.6\" -DVER_DATE=\"2026-05-28\" -DVER_AUTHOR=\"'Erwin Waterlander'\" -DDEBUG=0 -I/usr/local/include  -DD2U_UNICODE -D_LARGEFILE_SOURCE -D_FILE_OFFSET_BITS=64 -DENABLE_NLS -DLOCALEDIR=\"/nix/store/42yiijc5ihnkqapnhcjwvbni58vpga6n-dos2unix-7.5.6/share/locale\" -DPACKAGE=\"dos2unix\" -O2 -Wall -Wextra -Wconversion    -c common.c -o common.o
2026-08-10T18:21:34.9379530Z dos2unix> In file included from common.c:27:
2026-08-10T18:21:34.9454920Z dos2unix> ./common.h:45:10: fatal error: 'libintl.h' file not found
2026-08-10T18:21:34.9516660Z dos2unix>    45 | #include <libintl.h>
2026-08-10T18:21:34.9577730Z dos2unix>       |          ^~~~~~~~~~~
2026-08-10T18:21:34.9661130Z dos2unix> In file included from dos2unix.c:66:
2026-08-10T18:21:34.9664000Z dos2unix> ./common.h:45:10: fatal error: 'libintl.h' file not found
2026-08-10T18:21:34.9665530Z dos2unix>    45 | #include <libintl.h>
2026-08-10T18:21:34.9666240Z dos2unix>       |          ^~~~~~~~~~~
2026-08-10T18:21:34.9670420Z dos2unix> clang   -DVER_REVISION=\"7.5.6\" -DVER_DATE=\"2026-05-28\" -DVER_AUTHOR=\"'Erwin Waterlander'\" -DDEBUG=0 -I/usr/local/include  -DD2U_UNICODE -D_LARGEFILE_SOURCE -D_FILE_OFFSET_BITS=64 -DENABLE_NLS -DLOCALEDIR=\"/nix/store/42yiijc5ihnkqapnhcjwvbni58vpga6n-dos2unix-7.5.6/share/locale\" -DPACKAGE=\"dos2unix\" -O2 -Wall -Wextra -Wconversion    -c unix2dos.c -o unix2dos.o
2026-08-10T18:21:34.9830200Z dos2unix> 1 error generated.
2026-08-10T18:21:34.9883880Z dos2unix> make: *** [Makefile:387: dos2unix.o] Error 1
2026-08-10T18:21:34.9884510Z dos2unix> make: *** Waiting for unfinished jobs....
2026-08-10T18:21:34.9912290Z dos2unix> 1 error generated.
2026-08-10T18:21:34.9993190Z dos2unix> make: *** [Makefile:381: common.o] Error 1
2026-08-10T18:21:35.0413630Z dos2unix> In file included from unix2dos.c:56:
2026-08-10T18:21:35.0414070Z dos2unix> ./common.h:45:10: fatal error: 'libintl.h' file not found
2026-08-10T18:21:35.0414350Z dos2unix>    45 | #include <libintl.h>
2026-08-10T18:21:35.0414950Z dos2unix>       |          ^~~~~~~~~~~
2026-08-10T18:21:35.0639050Z dos2unix> 1 error generated.
2026-08-10T18:21:35.0703030Z dos2unix> make: *** [Makefile:390: unix2dos.o] Error 1
```
