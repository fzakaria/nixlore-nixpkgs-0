From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xonotic: add Darwin app bundle support
Date: Mon, 05 Oct 2026 08:36:05 +0000
Message-ID: <521771.c5990987616@nixpkgs.nixlore.dev>
In-Reply-To: <521771@nixpkgs.nixlore.dev>
References: <521771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521771#issuecomment-5990987616
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philocalyst after building I see these files:
```sh
❯ ls --tree results/*/
results/d0-blind-id-aarch64-darwin
├── bin
│   └── blind_id
├── include
│   └── d0_blind_id
│       ├── d0.h
│       ├── d0_blind_id.h
│       └── d0_rijndael.h
└── lib
    ├── libd0_blind_id.0.dylib
    ├── libd0_blind_id.a
    ├── libd0_blind_id.dylib -> libd0_blind_id.0.dylib
    ├── libd0_blind_id.la
    ├── libd0_rijndael.0.dylib
    ├── libd0_rijndael.a
    ├── libd0_rijndael.dylib -> libd0_rijndael.0.dylib
    ├── libd0_rijndael.la
    └── pkgconfig
        ├── d0_blind_id.pc
        └── d0_rijndael.pc
results/xonotic-darkplaces-aarch64-darwin
└── bin
    ├── darkplaces-dedicated
    └── darkplaces-sdl
```
after starting `results/xonotic-darkplaces-aarch64-darwin/bin/darkplaces-dedicated`  I get these logs
```log
❯ results/xonotic-darkplaces-aarch64-darwin/bin/darkplaces-dedicated
Game is DarkPlaces-Quake using base gamedir id1
gamename for server filtering: DarkPlaces-Quake
DarkPlaces-Quake Mac OS X 00:00:00 Jan  1 1980 - release
Playing shareware version.
Skeletal animation uses generic code path (SSE not compiled in)
couldn't exec quake.rc
couldn't exec default.cfg
execing config.cfg
couldn't exec autoexec.cfg
SpawnServer: no map file named maps/start.bsp
^C⏎                                                                                                                                                                                                            
```
after starting `results/xonotic-darkplaces-aarch64-darwin/bin/darkplaces-sdl` I get
```log
$ results/xonotic-darkplaces-aarch64-darwin/bin/darkplaces-sdl
Game is DarkPlaces-Quake using base gamedir id1
gamename for server filtering: DarkPlaces-Quake
DarkPlaces-Quake Mac OS X 00:00:00 Jan  1 1980 - release
Playing shareware version.
Skeletal animation uses generic code path (SSE not compiled in)
DPSOFTRAST not available (SSE2 not compiled in)
Failed to init SDL joystick subsystem:
couldn't exec quake.rc
couldn't exec default.cfg
execing config.cfg
couldn't exec autoexec.cfg
Client using an automatically assigned port
Client opened a socket on address 0.0.0.0:0
Client opened a socket on address [0:0:0:0:0:0:0:0]:0
Linked against SDL version 2.32.72
Using SDL library version 2.32.72
GL_VENDOR: Apple
GL_RENDERER: Apple M3 Max
GL_VERSION: 2.1 Metal - 90.5
vid.support.arb_multisample 1
vid.support.gl20shaders 1
NOTE: requested 1x AA, got 0x AA
Video Mode: fullscreen 2294x1490x32x0.00hz
S_Startup: initializing sound output format: 48000Hz, 16 bit, 2 channels...
Wanted audio Specification:
	Channels  : 2
	Format    : 0x8010
	Frequency : 48000
	Samples   : 2048
Obtained audio specification:
	Channels  : 2
	Format    : 0x8010
	Frequency : 48000
	Samples   : 2048
Sound format: 48000Hz, 2 channels, 16 bits per sample
CDAudio_Init: No CD in player.
Can't get initial CD volume
CD Audio Initialized
]quit
```
and these screenshots:
https://github.com/user-attachments/assets/24eb1760-548e-445c-abd5-65367c0b5d4a
https://github.com/user-attachments/assets/f107e569-a3ca-4478-9788-72f064f5863d
