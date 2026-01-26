From: "ayaadev" <ayaadev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kdenlive
Date: Mon, 26 Jan 2026 04:26:10 +0000
Message-ID: <483540.c3797849733@nixpkgs.nixlore.dev>
In-Reply-To: <483540@nixpkgs.nixlore.dev>
References: <483540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483540#issuecomment-3797849733
X-GitHub-Login: ayaadev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting a similar error to what @mio-19 posted:
```nix
error: Cannot build '/nix/store/nm4whxk6b2k65dan5q30l3x3dhf15qi0-ffmpeg-full-7.1.1.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/...-ffmpeg-full-7.1.1-lib
         /nix/store/...-ffmpeg-full-7.1.1-bin
         /nix/store/...-ffmpeg-full-7.1.1-dev
         /nix/store/...-ffmpeg-full-7.1.1-data
         /nix/store/...-ffmpeg-full-7.1.1-man
         /nix/store/...-ffmpeg-full-7.1.1-doc
         /nix/store/...-ffmpeg-full-7.1.1
       Last 25 log lines:
       > CC      libavcodec/qoi_parser.o
       > CC      libavcodec/qoidec.o
       > CC  libavcodec/qoienc.o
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
```
