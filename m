From: "TheAyes" <TheAyes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steam: coredump on amdgpu
Date: Sun, 24 May 2026 18:35:58 +0000
Message-ID: <523714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523714
X-GitHub-Login: TheAyes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Steam seems to coredump on AMD GPU's now. The Behavior is a little different under different proton versions...

With Experimental it takes down my entire system and crashes my desktop session

<See Screenshots>

---

On Proton-GE it simply crashes steam and the game fully freeze-locks and needs to be terminated.

### Steps to reproduce

For me personally reproducible with any steam game.

Tested with:
- Baba is You
- Shapez 2
- Deadlock
- Stellaris
- Drakantos
- Last Caretaker

1. Start Steam
2. Start a Game
3. Steam crashes and likely takes the game with it

### Expected behaviour

Things shouldn't crash

### Screenshots

https://github.com/user-attachments/assets/972af287-a1c1-40d6-a3d8-53c6cdaedcab

### Relevant log output
```console
Starting new game recording session for 736260
Creating new audio encoder for codec 5
Encoder audio init succeeded, now have 1 encoder(s)
Refreshing process list for game 736260
1 game pids rooted at pid 70143:
- 70143
GameScope focus changed to appID 0
Recording system audio
PulseAudio: Sink alsa_output.usb-Logitech_G733_Gaming_Headset_0000000000000000-00.analog-stereo is default
PulseAudio: Adding sink[70] alsa_output.usb-Focusrite_Scarlett_2i2_USB-00.HiFi__Line__sink with priority 1, monitor is alsa_output.usb-Focusrite_Scarlett_2i2_USB-00.HiFi__Line__sink.monitor
PulseAudio: Adding sink[77] alsa_output.usb-Logitech_G733_Gaming_Headset_0000000000000000-00.analog-stereo with priority 3, monitor is alsa_output.usb-Logitech_G733_Gaming_Headset_0000000000000000-00.analog-stereo.monitor
PulseAudio: Adding sink[79] alsa_output.pci-0000_0e_00.4.analog-stereo with priority 1, monitor is alsa_output.pci-0000_0e_00.4.analog-stereo.monitor
PulseAudio: Recording on device alsa_output.usb-Logitech_G733_Gaming_Headset_0000000000000000-00.analog-stereo.monitor
ERROR: ld.so: object '/home/ayes/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
Started voice recorder
PulseAudio: Connected to device alsa_output.usb-Logitech_G733_Gaming_Headset_0000000000000000-00.analog-stereo.monitor (77, not suspended).
PulseAudio: Using sample spec 's16le 2ch 48000Hz', channel map 'front-left,front-right'.
Audio mix: start=5969605111, returned=0
Audio source [System Pulse]: init=5969670460, adjustment=0, through=3616, last_start=3136, mixed=480, drop_before=0, drop_after=0
Audio source []: init=0, adjustment=0, through=0, last_start=0, mixed=0, drop_before=0, drop_after=0
Adding process 70145 for gameID 736260
Refreshing process list for game 736260
2 game pids rooted at pid 70143:
- 70143,70145
Adding process 70149 for gameID 736260
Refreshing process list for game 736260
3 game pids rooted at pid 70143:
- 70143,70145,70149
GameScope focus changed to appID 0
pressure-vessel-wrap[70145]: W: "/run/current-system/sw/bin/getent" is unlikely to appear in "/run/host"
pressure-vessel-wrap[70145]: W: Unable to determine architecture of provider / ldconfig: Error reading "(null)" ELF header: invalid `Elf' handle
pressure-vessel-wrap[70145]: W: "run/opengl-driver/share/drirc.d" is unlikely to appear in "/run/host"
pressure-vessel-wrap[70145]: W: "run/opengl-driver-32/share/drirc.d" is unlikely to appear in "/run/host"
pid 70330 != 70324, skipping destruction (fork without exec?)
Adding process 70324 for gameID 736260
Refreshing process list for game 736260
4 game pids rooted at pid 70143:
- 70143,70145,70149,70324
libsentry.so not found
Failed loading libsentry.so: libsentry.so: cannot open shared object file: No such file or directory
Backend name: 
[S_API] SteamAPI_Init(): Loaded '/home/ayes/.local/share/Steam/linux64/steamclient.so' OK.
Setting breakpad minidump AppID = 736260
SteamInternal_SetMinidumpSteamID:  Caching Steam ID:  76561198111946791 [API loaded no]
Initialized Steam API
Detected Steam language: English
Refreshing process list for game 736260
7 game pids rooted at pid 70143:
- 70143,70145,70149,70324,70353,70352,70351
Adding process 70352 for gameID 736260
Refreshing process list for game 736260
7 game pids rooted at pid 70143:
- 70143,70145,70149,70324,70353,70352,70351
Adding process 70351 for gameID 736260
Refreshing process list for game 736260
7 game pids rooted at pid 70143:
- 70143,70145,70149,70324,70353,70352,70351
Adding process 70353 for gameID 736260
Opening audio device
Audio: pulseaudio 44100 33056 2 1024
Preload audio took 0.000014499999999972868
Sound bank took 0.571218501
Set window
Create window: 854 480 8226
Adding window 58720258 (2) for process 70353 and gameID 736260
Adding window 58720264 (2) for process 70353 and gameID 736260
Renderer: AMD Radeon RX 7800 XT (radeonsi, navi32, ACO, DRM 3.64, 6.19.12-zen1) - AMD - 
Set window done
Image read took 0.0018253400000001196
GameScope focus changed to appID 0
Window title set to Baba Is You
Removing window 58720258 for process 70353 and gameID 736260
Full decompressed image bank: 61MB
Image preload took 0.11691993800000011
Setting frame: 0
Frame set
ListObject::dehighlight
ListObject::dehighlight
fopen nx: ./Data/load.lua
fopen nx: ./Data/syntax.lua
fopen nx: ./Data/clears.lua
fopen nx: ./Data/map.lua
fopen nx: ./Data/movement.lua
fopen nx: ./Data/blocks.lua
fopen nx: ./Data/rules.lua
fopen nx: ./Data/tools.lua
fopen nx: ./Data/features.lua
fopen nx: ./Data/undo.lua
fopen nx: ./Data/values.lua
fopen nx: ./Data/constants.lua
fopen nx: ./Data/effects.lua
fopen nx: ./Data/convert.lua
fopen nx: ./Data/dynamictiling.lua
fopen nx: ./Data/conditions.lua
fopen nx: ./Data/changes.lua
fopen nx: ./Data/colours.lua
fopen nx: ./Data/metadata.lua
fopen nx: ./Data/menu.lua
fopen nx: ./Data/update.lua
fopen nx: ./Data/ending.lua
fopen nx: ./Data/mapcursor.lua
fopen nx: ./Data/letterunits.lua
fopen nx: ./Data/vision.lua
fopen nx: ./Data/utf_decoder.lua
fopen nx: ./Data/modsupport.lua
fopen nx: ./Data/Editor/editor.lua
fopen nx: ./Data/Editor/editor_constants.lua
fopen nx: ./Data/Editor/editor_menudata.lua
fopen nx: ./Data/Editor/editor_objectlist.lua
fopen nx: ./Data/Editor/editor_objectlist_func.lua
fopen nx: ./Data/Editor/editor_undo.lua
fopen nx: ./Data/Editor/editor_tutorial.lua
fopen nx: ./Data/Editor/Tutorials/tutodata.lua
fopen nx: ./Data/Editor/Tutorials/tuto1.lua
fopen nx: ./Data/Editor/Tutorials/tuto2.lua
fopen nx: ./Data/Editor/Tutorials/tuto3.lua
fopen nx: ./Data/Editor/Tutorials/tuto4.lua
fopen nx: ./Data/Editor/Tutorials/tuto5.lua
fopen nx: ./Data/Editor/Tutorials/tuto6.lua
fopen nx: ./Data/Editor/Tutorials/tuto7.lua
fopen nx: ./Data/Editor/Tutorials/tuto8.lua
fopen nx: ./Data/Editor/Tutorials/tuto9.lua
fopen nx: ./Data/Editor/Tutorials/tuto10.lua
fopen nx: ./Data/debug.lua
TileMap::delete_all_tilesets
TileMap::set_tile_size: 24 24
TileMap::set_tile_size: 24 24
Loading ./Data/map0.m (Ini_map)
Loading ./Data/levels.m (Ini_levels)
Loading ./Data/Languages/lang_en.txt (Ini_lang)
Loading /home/ayes/.local/share/Baba_Is_You/SettingsC.txt (Ini_settings)
Loading /home/ayes/.local/share/Baba_Is_You/ba.ba (Ini_save)
Baba commandline: lang_en
Loading ./data.txt (Ini_log)
Could not load file ./data.txt
arg: ./Data/Lua/ .lua ./Data/Lua/*.lua
Set window visible: true
set fullscreen: true
FBO resized: 1920 1079
Changing record window: 0x3800008 (58720264)
Video capture state changed
Video capture state changed
>>> Switching video stream from NONE to GameOverlay_MovieStream_70353
Building new pipeline
Trying to create an encoder for recording: [hardware_enabled=true][hardware_suppressed=false]
Allowed Codecs: 5,4
Created encoder VAAPI for codec 5
CGameStreamVideoStageVAAPI: Reinitializing 1280x720 at 5600 Kbit/s and 30.00 FPS with quality 1
libav: libva: dlopen of /run/opengl-driver/lib/dri/radeonsi_drv_video.so failed: /run/opengl-driver/lib/dri/radeonsi_drv_video.so: wrong ELF class: ELFCLASS64

libav: libva: dlopen of /run/opengl-driver/lib/dri/radeonsi_drv_video.so failed: /run/opengl-driver/lib/dri/radeonsi_drv_video.so: wrong ELF class: ELFCLASS64
Video Encoder Changed
>>> Saw first frame, starting a session
Game Recording - Recording Started [recording=bg_736260_20260524_182450]
>>> First audio pts is 5972.975777s
>>> Recording new resolution 1280x720 using bitrate 5600kbps
>>> Capture method set to Game Delayed OpenGL NV12 + VAAPI HEVC
amdgpu: The CS has cancelled because the context is lost. This context is guilty of a hard recovery.
/home/ayes/.local/share/Steam/steam.sh: line 966: 65014 Aborted                    (core dumped) "$STEAMROOT/$STEAMEXEPATH" "$@"
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.12-zen1, NixOS, 26.05 (Yarara), 26.05.20260523.2991645`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/f78lkqnk63pd0kf52zf2wcx35p1nnalr-source`

### Notify maintainers

@Atemu @K900 @mkg20001

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/523714
