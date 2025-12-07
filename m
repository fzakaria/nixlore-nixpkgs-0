From: "claymorwan" <claymorwan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: droidcam-obs: plugin doesn't load because of libvacodec version too high
Date: Sun, 07 Dec 2025 18:50:49 +0000
Message-ID: <468755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468755
X-GitHub-Login: claymorwan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The plugin doesn't load anymore, looking at the logs it seems to be about libvacodec being too high (version is 62, obs required is 61).
I suppose it might be that a build dependency doesn't have the correct version, not sure tho

### Steps to reproduce

1. install the plugin
2. open obs

### Expected behaviour

For the plugin to load correctly.

### Screenshots

https://github.com/user-attachments/assets/e26b566a-1dd6-409d-8d08-ec15f033ee09

### Relevant log output
```console
18:35:32.121: Platform: Wayland
18:35:32.121: CPU Name: AMD Ryzen 5 2600 Six-Core Processor
18:35:32.121: CPU Speed: 3867.313MHz
18:35:32.122: Physical Cores: 6, Logical Cores: 12
18:35:32.122: Physical Memory: 15916MB Total, 4274MB Free
18:35:32.122: Kernel Version: Linux 6.18.0
18:35:32.122: Distribution: NixOS "26.05"
18:35:32.122: Desktop Environment: Hyprland (Hyprland)
18:35:32.122: Session Type: wayland
18:35:32.124: Current Date/Time: 2025-12-07, 18:35:32
18:35:32.124: Browser Hardware Acceleration: true
18:35:32.124: Qt Version: 6.10.1 (runtime), 6.10.1 (compiled)
18:35:32.124: Portable mode: false
18:35:32.160: OBS 32.0.1 (linux)
18:35:32.160: ---------------------------------
18:35:32.161: ---------------------------------
18:35:32.161: audio settings reset:
18:35:32.161: 	samples per sec: 48000
18:35:32.161: 	speakers:        2
18:35:32.161: 	max buffering:   960 milliseconds
18:35:32.161: 	buffering type:  dynamically increasing
18:35:32.162: ---------------------------------
18:35:32.162: Initializing OpenGL...
18:35:32.162: Using EGL/Wayland
18:35:32.211: Initialized EGL 1.5
18:35:32.235: Loading up OpenGL on adapter AMD AMD Radeon RX 5500 XT (radeonsi, navi14, LLVM 21.1.2, DRM 3.64, 6.18.0)
18:35:32.235: OpenGL loaded successfully, version 4.6 (Core Profile) Mesa 25.3.1, shading language 4.60
18:35:32.276: ---------------------------------
18:35:32.276: video settings reset:
18:35:32.276: 	base resolution:   1920x1080
18:35:32.276: 	output resolution: 1280x720
18:35:32.276: 	downscale filter:  Bicubic
18:35:32.276: 	fps:               60/1
18:35:32.276: 	format:            NV12
18:35:32.276: 	YUV mode:          Rec. 709/Partial
18:35:32.276: NV12 texture support enabled
18:35:32.276: P010 texture support not available
18:35:32.280: Audio monitoring device:
18:35:32.280: 	name: Default
18:35:32.280: 	id: default
18:35:32.281: ---------------------------------
18:35:32.282: Failed to load 'en-US' text for module: 'decklink-captions.so'
18:35:32.284: Failed to load 'en-US' text for module: 'decklink-output-ui.so'
18:35:32.285: A DeckLink iterator could not be created.  The DeckLink drivers may not be installed
18:35:32.285: Failed to initialize module 'decklink.so'
18:35:32.456: [pipewire] Available capture sources:
18:35:32.457: [pipewire]     - Monitor source
18:35:32.457: [pipewire]     - Window source
18:35:32.471: v4l2loopback not installed, virtual camera not registered
18:35:32.473: [obs-browser]: Version 2.26.2
18:35:32.473: [obs-browser]: CEF Version 127.0.6533.120 (runtime), 127.0.0-6533-fix-stutter-and-osr-extra-info.3042+g176b09c+chromium-127.0.6533.120 (compiled)
18:35:32.483: VAAPI: API version 1.22
18:35:32.484: FFmpeg VAAPI H264 encoding supported
18:35:32.491: FFmpeg VAAPI AV1 encoding not supported
18:35:32.498: FFmpeg VAAPI HEVC encoding supported
18:35:32.504: os_dlopen(libnvidia-encode.so.1->libnvidia-encode.so.1): libnvidia-encode.so.1: cannot open shared object file: No such file or directory
18:35:32.504: 
18:35:32.504: NVENC not supported
18:35:32.504: Failed to initialize module 'obs-nvenc.so'
18:35:32.538: [obs-websocket] [obs_module_load] you can haz websockets (Version: 5.6.3 | RPC Version: 1)
18:35:32.538: [obs-websocket] [obs_module_load] Qt version (compile-time): 6.10.1 | Qt version (run-time): 6.10.1
18:35:32.538: [obs-websocket] [obs_module_load] Linked ASIO Version: 103600
18:35:32.544: [obs-websocket] [obs_module_load] Module loaded.
18:35:32.549: [vlc-video]: VLC 3.0.22 Vetinari found, VLC video source enabled
18:35:32.552: [droidcam-obs] libavcodec version 62 is too high (<= 61 required for this release).
18:35:32.552: Failed to initialize module 'droidcam-obs.so'
18:35:32.560: [input-overlay] Loading v5.1.0- () build time 1980.01.01 00:00
18:35:32.560: DEPRECATION: obs_frontend_get_global_config is deprecated. Use obs_frontend_get_app_config or obs_frontend_get_user_config explicitly instead.
18:35:32.560: [input-overlay] Initializing SDL2 for gamepad input (compile-time: 3.2.26, run-time:  3.2.26)
18:35:32.561: ---------------------------------
18:35:32.561:   Loaded Modules:
18:35:32.561:     linux-pipewire-audio.so
18:35:32.562:     libwlrobs.so
18:35:32.562:     input-overlay.so
18:35:32.562:     vlc-video.so
18:35:32.562:     text-freetype2.so
18:35:32.562:     rtmp-services.so
18:35:32.562:     obs-x264.so
18:35:32.562:     obs-websocket.so
18:35:32.562:     obs-webrtc.so
18:35:32.562:     obs-vst.so
18:35:32.562:     obs-transitions.so
18:35:32.562:     obs-qsv11.so
18:35:32.562:     obs-outputs.so
18:35:32.562:     obs-libfdk.so
18:35:32.562:     obs-filters.so
18:35:32.562:     obs-ffmpeg.so
18:35:32.562:     obs-browser.so
18:35:32.562:     linux-v4l2.so
18:35:32.562:     linux-pulseaudio.so
18:35:32.562:     linux-pipewire.so
18:35:32.562:     linux-jack.so
18:35:32.562:     linux-capture.so
18:35:32.562:     linux-alsa.so
18:35:32.562:     image-source.so
18:35:32.562:     frontend-tools.so
18:35:32.562:     decklink-output-ui.so
18:35:32.562:     decklink-captions.so
18:35:32.562: ---------------------------------
18:35:32.562: ---------------------------------
18:35:32.562: Available Encoders:
18:35:32.562:   Video Encoders:
18:35:32.562: 	- ffmpeg_svt_av1 (SVT-AV1)
18:35:32.562: 	- ffmpeg_aom_av1 (AOM AV1)
18:35:32.562: 	- ffmpeg_vaapi_tex (FFmpeg VAAPI H.264)
18:35:32.562: 	- hevc_ffmpeg_vaapi_tex (FFmpeg VAAPI HEVC)
18:35:32.562: 	- obs_x264 (x264)
18:35:32.562:   Audio Encoders:
18:35:32.562: 	- ffmpeg_aac (FFmpeg AAC)
18:35:32.562: 	- ffmpeg_opus (FFmpeg Opus)
18:35:32.562: 	- ffmpeg_pcm_s16le (FFmpeg PCM (16-bit))
18:35:32.562: 	- ffmpeg_pcm_s24le (FFmpeg PCM (24-bit))
18:35:32.562: 	- ffmpeg_pcm_f32le (FFmpeg PCM (32-bit float))
18:35:32.562: 	- ffmpeg_alac (FFmpeg ALAC (24-bit))
18:35:32.562: 	- ffmpeg_flac (FFmpeg FLAC (16-bit))
18:35:32.562: 	- libfdk_aac (libfdk AAC)
18:35:32.562: ==== Startup complete ===============================================
18:35:32.593: QObject::connect: No such slot io_settings_dialog::RefreshUi()
18:35:32.593: QObject::connect:  (receiver name: 'io_config_dialog')
18:35:32.613: Failed to register with host portal QDBusError("org.freedesktop.portal.Error.Failed", "Could not register app ID: Connection already associated with an application ID")
18:35:32.615: All scene data cleared
18:35:32.615: ------------------------------------------------
18:35:32.623: pulse-input: Server name: 'PulseAudio (on PipeWire 1.4.9) 15.0.0'
18:35:32.623: pulse-input: Audio format: s16le, 48000 Hz, 2 channels
18:35:32.623: pulse-input: Started recording from 'alsa_output.usb-Razer_Razer_Kraken_V3_HyperSense_000000000001-00.analog-stereo.monitor' (default)
18:35:32.623: [Loaded global audio device]: 'Desktop Audio'
18:35:32.624: pulse-input: Server name: 'PulseAudio (on PipeWire 1.4.9) 15.0.0'
18:35:32.624: pulse-input: Audio format: s16le, 48000 Hz, 2 channels
18:35:32.625: pulse-input: Started recording from 'alsa_input.usb-Razer_Razer_Kraken_V3_HyperSense_000000000001-00.analog-stereo' (default)
18:35:32.625: [Loaded global audio device]: 'Mic/Aux'
18:35:32.625: PipeWire initialized
18:35:32.627: Switched to scene 'Scene'
18:35:32.627: ------------------------------------------------
18:35:32.627: Loaded scenes:
18:35:32.627: - scene 'Scene':
18:35:32.627:     - source: 'Screen Capture (PipeWire)' (pipewire-screen-capture-source)
18:35:32.627: ------------------------------------------------
18:35:32.631: Device for 'Audio Output Capture' source is also used for audio monitoring:
18:35:32.631: Deduplication logic is being applied to all monitored sources.
18:35:32.631: 
18:35:32.683: [pipewire] Screencast session created
18:35:32.687: [input-overlay] No joysticks/gamepads found
18:35:32.687: [input-overlay] Wayland is not supported by libuiohook. Keyboard an mouse hook will not work.
18:35:32.687: 
18:35:32.757: [pipewire] Asking for monitor and window
18:35:32.772: [pipewire] source selected, setting up screencast
18:35:32.783: [pipewire] Server version: 1.4.9
18:35:32.783: [pipewire] Library version: 1.4.9
18:35:32.783: [pipewire] Header version: 1.4.9
18:35:32.783: [pipewire] Created stream 0x56439ee77cb0
18:35:32.783: [pipewire] Stream 0x56439ee77cb0 state: "connecting" (error: none)
18:35:32.783: [pipewire] Playing stream 0x56439ee77cb0
18:35:32.784: [pipewire] Stream 0x56439ee77cb0 state: "paused" (error: none)
18:35:32.816: [pipewire] Negotiated format:
18:35:32.816: [pipewire]     Format: 8 (Spa:Enum:VideoFormat:BGRx)
18:35:32.816: [pipewire]     Modifier: 0x0
18:35:32.816: [pipewire]     Size: 1920x1080
18:35:32.816: [pipewire]     Framerate: 0/1
18:35:32.817: [pipewire] Negotiated format:
18:35:32.817: [pipewire]     Format: 8 (Spa:Enum:VideoFormat:BGRx)
18:35:32.817: [pipewire]     Modifier: 0x20000000076bb02
18:35:32.817: [pipewire]     Size: 1920x1080
18:35:32.817: [pipewire]     Framerate: 0/1
18:35:32.819: [pipewire] Stream 0x56439ee77cb0 state: "streaming" (error: none)
18:35:32.825: Cannot create EGLImage: Arguments are inconsistent (for example, a valid context requires buffers not supplied by a valid surface).
18:35:32.825: [pipewire] Renegotiating stream
18:35:32.825: [pipewire] Stream 0x56439ee77cb0 state: "paused" (error: none)
18:35:32.826: [pipewire] Negotiated format:
18:35:32.826: [pipewire]     Format: 8 (Spa:Enum:VideoFormat:BGRx)
18:35:32.826: [pipewire]     Modifier: 0x20000000076bb02
18:35:32.826: [pipewire]     Size: 1920x1080
18:35:32.826: [pipewire]     Framerate: 0/1
18:35:32.826: [pipewire] Negotiated format:
18:35:32.826: [pipewire]     Format: 8 (Spa:Enum:VideoFormat:BGRx)
18:35:32.826: [pipewire]     Modifier: 0x200000000601b02
18:35:32.826: [pipewire]     Size: 1920x1080
18:35:32.826: [pipewire]     Framerate: 0/1
18:35:32.828: [pipewire] Stream 0x56439ee77cb0 state: "streaming" (error: none)
18:35:33.185: adding 21 milliseconds of audio buffering, total audio buffering is now 21 milliseconds (source: Desktop Audio)
18:35:33.185: 
18:35:38.701: ==== Shutting down ==================================================
18:35:38.710: pulse-input: Stopped recording from 'alsa_output.usb-Razer_Razer_Kraken_V3_HyperSense_000000000001-00.analog-stereo.monitor'
18:35:38.710: pulse-input: Got 242 packets with 290400 frames
18:35:38.711: pulse-input: Stopped recording from 'alsa_input.usb-Razer_Razer_Kraken_V3_HyperSense_000000000001-00.analog-stereo'
18:35:38.711: pulse-input: Got 241 packets with 289200 frames
18:35:38.711: [pipewire] Stream 0x56439ee77cb0 state: "paused" (error: none)
18:35:38.712: [pipewire] Stream 0x56439ee77cb0 state: "unconnected" (error: none)
18:35:38.740: All scene data cleared
18:35:38.740: ------------------------------------------------
18:35:38.823: [obs-websocket] [obs_module_unload] Shutting down...
18:35:38.823: Tried to call obs_frontend_remove_event_callback with no callbacks!
18:35:38.823: [obs-websocket] [obs_module_unload] Finished shutting down.
18:35:38.830: [Scripting] Total detached callbacks: 0
18:35:38.830: Freeing OBS context data
18:35:38.845: == Profiler Results =============================
18:35:38.845: run_program_init: 622.722 ms
18:35:38.845:  ┣OBSApp::AppInit: 18.534 ms
18:35:38.845:  ┃ ┗OBSApp::InitLocale: 0.914 ms
18:35:38.845:  ┗OBSApp::OBSInit: 550.937 ms
18:35:38.845:    ┣obs_startup: 2.696 ms
18:35:38.845:    ┗OBSBasic::OBSInit: 511.828 ms
18:35:38.845:      ┣OBSBasic::InitBasicConfig: 0.684 ms
18:35:38.845:      ┣OBSBasic::ResetAudio: 0.31 ms
18:35:38.845:      ┣OBSBasic::ResetVideo: 118.582 ms
18:35:38.845:      ┃ ┗obs_init_graphics: 114.516 ms
18:35:38.845:      ┃   ┗shader compilation: 39.517 ms
18:35:38.845:      ┣OBSBasic::InitOBSCallbacks: 0.013 ms
18:35:38.845:      ┣OBSBasic::InitHotkeys: 0.028 ms
18:35:38.845:      ┣obs_load_all_modules2: 280.687 ms
18:35:38.845:      ┃ ┣obs_init_module(decklink-captions.so): 0 ms
18:35:38.845:      ┃ ┣obs_init_module(decklink-output-ui.so): 0 ms
18:35:38.845:      ┃ ┣obs_init_module(decklink.so): 0.091 ms
18:35:38.845:      ┃ ┣obs_init_module(frontend-tools.so): 116.268 ms
18:35:38.846:      ┃ ┣obs_init_module(image-source.so): 0.006 ms
18:35:38.846:      ┃ ┣obs_init_module(linux-alsa.so): 0.001 ms
18:35:38.846:      ┃ ┣obs_init_module(linux-capture.so): 0 ms
18:35:38.846:      ┃ ┣obs_init_module(linux-jack.so): 0.001 ms
18:35:38.846:      ┃ ┣obs_init_module(linux-pipewire.so): 24.476 ms
18:35:38.846:      ┃ ┣obs_init_module(linux-pulseaudio.so): 0.002 ms
18:35:38.846:      ┃ ┣obs_init_module(linux-v4l2.so): 13.105 ms
18:35:38.846:      ┃ ┣obs_init_module(obs-browser.so): 0.058 ms
18:35:38.846:      ┃ ┣obs_init_module(obs-ffmpeg.so): 22.067 ms
18:35:38.846:      ┃ ┣obs_init_module(obs-filters.so): 0.019 ms
18:35:38.846:      ┃ ┣obs_init_module(obs-libfdk.so): 0.001 ms
18:35:38.846:      ┃ ┣obs_init_module(obs-nvenc.so): 0.141 ms
18:35:38.846:      ┃ ┃ ┗nvenc_check: 0.119 ms
18:35:38.846:      ┃ ┣obs_init_module(obs-outputs.so): 0.005 ms
18:35:38.846:      ┃ ┣obs_init_module(obs-qsv11.so): 14.955 ms
18:35:38.846:      ┃ ┣obs_init_module(obs-transitions.so): 0.008 ms
18:35:38.846:      ┃ ┣obs_init_module(obs-vst.so): 0.002 ms
18:35:38.846:      ┃ ┣obs_init_module(obs-webrtc.so): 0.004 ms
18:35:38.846:      ┃ ┣obs_init_module(obs-websocket.so): 5.961 ms
18:35:38.846:      ┃ ┣obs_init_module(obs-x264.so): 0.001 ms
18:35:38.846:      ┃ ┣obs_init_module(rtmp-services.so): 0.38 ms
18:35:38.846:      ┃ ┣obs_init_module(text-freetype2.so): 0.009 ms
18:35:38.846:      ┃ ┣obs_init_module(vlc-video.so): 1.621 ms
18:35:38.846:      ┃ ┣obs_init_module(droidcam-obs.so): 0.068 ms
18:35:38.846:      ┃ ┣obs_init_module(input-overlay.so): 0.128 ms
18:35:38.846:      ┃ ┣obs_init_module(libwlrobs.so): 0.002 ms
18:35:38.846:      ┃ ┗obs_init_module(linux-pipewire-audio.so): 0.007 ms
18:35:38.846:      ┣OBSBasic::InitService: 1.705 ms
18:35:38.846:      ┣OBSBasic::ResetOutputs: 0.201 ms
18:35:38.846:      ┣OBSBasic::CreateHotkeys: 0.027 ms
18:35:38.846:      ┣OBSBasic::InitPrimitives: 0.503 ms
18:35:38.846:      ┗OBSBasic::Load: 63.926 ms
18:35:38.846: obs_hotkey_thread(25 ms): min=0 ms, median=0 ms, max=0.001 ms, 99th percentile=0.001 ms, 100% below 25 ms
18:35:38.846: audio_thread(Audio): min=0.016 ms, median=0.074 ms, max=0.269 ms, 99th percentile=0.239 ms
18:35:38.846: obs_graphics_thread(16.6667 ms): min=0.162 ms, median=0.624 ms, max=16.718 ms, 99th percentile=2.165 ms, 99.7442% below 16.667 ms
18:35:38.846:  ┣tick_sources: min=0.001 ms, median=0.011 ms, max=0.04 ms, 99th percentile=0.018 ms
18:35:38.846:  ┣output_frame: min=0.133 ms, median=0.302 ms, max=0.724 ms, 99th percentile=0.443 ms
18:35:38.846:  ┃ ┗gs_context(video->graphics): min=0.133 ms, median=0.301 ms, max=0.723 ms, 99th percentile=0.443 ms
18:35:38.846:  ┃   ┣render_video: min=0.022 ms, median=0.103 ms, max=0.221 ms, 99th percentile=0.178 ms
18:35:38.846:  ┃   ┃ ┗render_main_texture: min=0.017 ms, median=0.098 ms, max=0.211 ms, 99th percentile=0.17 ms
18:35:38.846:  ┃   ┗gs_flush: min=0.003 ms, median=0.183 ms, max=0.559 ms, 99th percentile=0.291 ms
18:35:38.846:  ┗render_displays: min=0.003 ms, median=0.282 ms, max=16.523 ms, 99th percentile=0.671 ms
18:35:38.846: =================================================
18:35:38.846: == Profiler Time Between Calls ==================
18:35:38.846: obs_hotkey_thread(25 ms): min=25.036 ms, median=25.076 ms, max=25.152 ms, 100% within ±2% of 25 ms (0% lower, 0% higher)
18:35:38.846: obs_graphics_thread(16.6667 ms): min=16.607 ms, median=16.667 ms, max=16.725 ms, 100% within ±2% of 16.667 ms (0% lower, 0% higher)
18:35:38.846: =================================================
18:35:38.849: Number of memory leaks: 0
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.0, NixOS, 26.05 (Yarara), 26.05.20251205.f61125a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source`

### Notify maintainers

@NotAShelf
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/468755
