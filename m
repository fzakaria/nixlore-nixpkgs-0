From: "vicgeentor" <vicgeentor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdarr: init at 2.58.02
Date: Thu, 29 Jan 2026 10:11:04 +0000
Message-ID: <482166.c3816687060@nixpkgs.nixlore.dev>
In-Reply-To: <482166@nixpkgs.nixlore.dev>
References: <482166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482166#issuecomment-3816687060
X-GitHub-Login: vicgeentor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some important lines from the nixpkgs-review run:
```
error: Cannot build '/nix/store/fbd7ssy3ila376fi3m9976q2v8h003jf-ffmpeg-full-7.1.1.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/0y2hvajinwy3nrvlhs5m2n6z056klshc-ffmpeg-full-7.1.1-doc
         /nix/store/9xdwz48h1118nrfzr4i2fj1n5qkcj8bl-ffmpeg-full-7.1.1-dev
         /nix/store/kq2lmc9k0nyahfnxcl58qjmyl46dx8c4-ffmpeg-full-7.1.1-man
         /nix/store/np47nkx7j64bl6ixadrvxcpkfwhar7xi-ffmpeg-full-7.1.1-bin
         /nix/store/w2jqjcwchkkdwjfy81p6l1c93db1mrlm-ffmpeg-full-7.1.1-data
         /nix/store/wprj2g3vmq3ffacdj3vkpzn0zxp92jfd-ffmpeg-full-7.1.1-lib
         /nix/store/xb0fpadvfvynszqq1167s1jwnhg7nc3m-ffmpeg-full-7.1.1
       Last 25 log lines:
       > HOSTCC  libavcodec/qdm2_tablegen.o
       > CC   libavcodec/qdmc.o
       > CC    libavcodec/qdrw.o
       > In file included from libavcodec/tableprint_vlc.h:40,
       >                  from libavcodec/qdm2_tablegen.c:24:
       > libavcodec/vlc.c: In function 'ff_vlc_init_multi_from_lengths':
       > libavcodec/vlc.c:530:20: error: implicit declaration of function 'av_malloc'; did you mean 'av_mallocz'? [-Wimplicit-function-declaration]
       >   530 |     multi->table = av_malloc(sizeof(*multi->table) << nb_bits);
       >       |                    ^~~~~~~~~
       >       |                    av_mallocz
       > libavcodec/vlc.c:530:18: warning: assignment to 'VLC_MULTI_ELEM *' from 'int' makes pointer from integer without a cast [-Wint-conversion]
       >   530 |     multi->table = av_malloc(sizeof(*multi->table) << nb_bits);
       >       |                  ^
       > In file included from libavcodec/qdm2_tablegen.c:26:
       > libavcodec/qdm2_tablegen.h: In function 'build_vlc':
       > libavcodec/qdm2_tablegen.h:120:30: warning: pointer targets in passing argument 4 of 'ff_vlc_init_from_lengths' differ in signedness [-Wpointer-sign]
       >   120 |                              &tab[0][1], 2, &tab[0][0], 2, 1,
       >       |                              ^~~~~~~~~~
       >       |                              |
       >       |                              const uint8_t * {aka const unsigned char *}
       > libavcodec/vlc.c:307:44: note: expected 'const int8_t *' {aka 'const signed char *'} but argument is of type 'const uint8_t *' {aka 'const unsigned char *'}
       >   307 |                              const int8_t *lens, int lens_wrap,
       >       |                              ~~~~~~~~~~~~~~^~~~
       > make: *** [ffbuild/common.mak:201: libavcodec/qdm2_tablegen.o] Error 1
       > make: *** Waiting for unfinished jobs....
       For full logs, run:
         nix log /nix/store/fbd7ssy3ila376fi3m9976q2v8h003jf-ffmpeg-full-7.1.1.drv
```
