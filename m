From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL_compat: 1.2.70 -> 1.2.72
Date: Mon, 08 Dec 2025 09:47:20 +0000
Message-ID: <467531.c3625985916@nixpkgs.nixlore.dev>
In-Reply-To: <467531@nixpkgs.nixlore.dev>
References: <467531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467531#issuecomment-3625985916
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
dosbox> clang++ -DHAVE_CONFIG_H -I. -I..  -I../include -I/SDL -I/nix/store/y09nm8hxq5kw2fz57r6ylib9rgjnrpps-SDL_compat-1.2.72/include/SDL -I/nix/store/y09nm8hxq5kw2fz57r6ylib9rgjnrpps-SDL_compat-1.2.72/include/SDL -I/nix/store/cp50z0j8jfrglfi6nanw0362cldbl5m8-SDL_net-1.2.8-
unstable-2025-04-21/include/SDL -I/nix/store/gfb1a0ydvbfvbn0q4jsfyy0qyi6pa19p-SDL_sound-1.0.3/include/SDL -D_THREAD_SAFE  -g -O2 -mno-ms-bitfields  -c -o dosbox.o dosbox.cpp
dosbox> clang++  -g -O2 -mno-ms-bitfields    -o dosbox dosbox.o  cpu/libcpu.a debug/libdebug.a dos/libdos.a fpu/libfpu.a  hardware/libhardware.a gui/libgui.a ints/libints.a misc/libmisc.a shell/libshell.a hardware/mame/libmame.a hardware/serialport/libserial.a libs/gui_tk/l
ibgui_tk.a -lSDL_sound  -L/nix/store/y09nm8hxq5kw2fz57r6ylib9rgjnrpps-SDL_compat-1.2.72/lib -lSDLmain -lSDL -Wl,-framework,Cocoa -L/nix/store/y09nm8hxq5kw2fz57r6ylib9rgjnrpps-SDL_compat-1.2.72/lib -L/nix/store/y09nm8hxq5kw2fz57r6ylib9rgjnrpps-SDL_compat-1.2.72/lib -L/nix/st
ore/cp50z0j8jfrglfi6nanw0362cldbl5m8-SDL_net-1.2.8-unstable-2025-04-21/lib -L/nix/store/gfb1a0ydvbfvbn0q4jsfyy0qyi6pa19p-SDL_sound-1.0.3/lib -lpng -lz -lSDL_net -framework OpenGL -framework CoreMIDI -framework AudioUnit -framework AudioToolbox
dosbox> ld: warning: ignoring file debug/libdebug.a, building for macOS-arm64 but attempting to link with file built for macOS-arm64
dosbox> ld: warning: ignoring file fpu/libfpu.a, building for macOS-arm64 but attempting to link with file built for macOS-arm64
dosbox> ld: warning: ignoring file libs/gui_tk/libgui_tk.a, building for macOS-arm64 but attempting to link with file built for macOS-arm64
dosbox> ld: warning: ignoring file hardware/libhardware.a, building for macOS-arm64 but attempting to link with file built for macOS-arm64
dosbox> ld: warning: ignoring file dos/libdos.a, building for macOS-arm64 but attempting to link with file built for macOS-arm64
dosbox> ld: warning: ignoring file misc/libmisc.a, building for macOS-arm64 but attempting to link with file built for macOS-arm64
dosbox> ld: warning: ignoring file hardware/mame/libmame.a, building for macOS-arm64 but attempting to link with file built for unknown-unsupported file format ( 0x21 0x3C 0x61 0x72 0x63 0x68 0x3E 0x0A 0x2F 0x20 0x20 0x20 0x20 0x20 0x20 0x20 )
dosbox> ld: warning: ignoring file hardware/serialport/libserial.a, building for macOS-arm64 but attempting to link with file built for unknown-unsupported file format ( 0x21 0x3C 0x61 0x72 0x63 0x68 0x3E 0x0A 0x2F 0x20 0x20 0x20 0x20 0x20 0x20 0x20 )
dosbox> ld: warning: ignoring file cpu/libcpu.a, building for macOS-arm64 but attempting to link with file built for unknown-unsupported file format ( 0x21 0x3C 0x61 0x72 0x63 0x68 0x3E 0x0A 0x2F 0x20 0x20 0x20 0x20 0x20 0x20 0x20 )
dosbox> ld: warning: ignoring file ints/libints.a, building for macOS-arm64 but attempting to link with file built for unknown-unsupported file format ( 0x21 0x3C 0x61 0x72 0x63 0x68 0x3E 0x0A 0x2F 0x20 0x20 0x20 0x20 0x20 0x20 0x20 )
dosbox> ld: warning: ignoring file shell/libshell.a, building for macOS-arm64 but attempting to link with file built for unknown-unsupported file format ( 0x21 0x3C 0x61 0x72 0x63 0x68 0x3E 0x0A 0x2F 0x20 0x20 0x20 0x20 0x20 0x20 0x20 )
dosbox> ld: warning: ignoring file gui/libgui.a, building for macOS-arm64 but attempting to link with file built for unknown-unsupported file format ( 0x21 0x3C 0x61 0x72 0x63 0x68 0x3E 0x0A 0x2F 0x20 0x20 0x20 0x20 0x20 0x20 0x20 )
```

The dosbox failure doesn't seem related to the SDL bump, i'll just go ahead and merge
