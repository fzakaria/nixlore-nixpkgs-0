From: "daveoconnor" <daveoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kdenlive
Date: Mon, 26 Jan 2026 18:13:25 +0000
Message-ID: <483540.c3800995262@nixpkgs.nixlore.dev>
In-Reply-To: <483540@nixpkgs.nixlore.dev>
References: <483540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483540#issuecomment-3800995262
X-GitHub-Login: daveoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having the same issue with `build_vlc`, I tried ffmpeg_7-full as a workaround and it didn't work for me.
```
error: Cannot build '/nix/store/nm4whxk6b2k65dan5q30l3x3dhf15qi0-ffmpeg-full-7.1.1.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/19vsyhcqpjknmkr4ybf9dxd9s32cdqa4-ffmpeg-full-7.1.1-lib
         /nix/store/26n6fwkvrkky7y8z41c5zfi7lw3yhq0n-ffmpeg-full-7.1.1-bin
         /nix/store/7m77lkx839q7v6lg4zjjq8bsvch0fxx3-ffmpeg-full-7.1.1-dev
         /nix/store/ckpi27c03v8xaczn8ba0sdx95qb06lbk-ffmpeg-full-7.1.1-data
         /nix/store/csx21rshzgpf1g2qgmkamsylw8a7gz41-ffmpeg-full-7.1.1-man
         /nix/store/f76phrx0x72z87g2bnhrfjk9kvmz1jd5-ffmpeg-full-7.1.1-doc
         /nix/store/x23a7fa70xgwx6vsdql8my6cwib8d104-ffmpeg-full-7.1.1
       Last 25 log lines:
       > CC      libavcodec/qoadec.o
       > CC  libavcodec/qoi_parser.o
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
       > CC    libavcodec/qoidec.o
       > make: *** [ffbuild/common.mak:201: libavcodec/qdm2_tablegen.o] Error 1
       > make: *** Waiting for unfinished jobs....
       For full logs, run:
         nix log /nix/store/nm4whxk6b2k65dan5q30l3x3dhf15qi0-ffmpeg-full-7.1.1.drv
```
