From: "Libadoxon" <Libadoxon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: obs-studio: crash on selecting pipewire source
Date: Wed, 25 Mar 2026 18:38:54 +0000
Message-ID: <503459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503459
X-GitHub-Login: Libadoxon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When trying to use the Pipewire screen capture source in OBS it crashes once selecting anything.

### Steps to reproduce

- Make a new scene
- Add Screen Capture (PipeWire)
- Select anything

### Expected behaviour

Dont crash

### Screenshots

_No response_

### Relevant log output

```console
debug: Found portal inhibitor
debug: Attempted path: /nix/store/r3ig7pcdmjz9ghqfw1jb7smdljhcxswx-obs-studio-32.1.0/bin/../share/obs/obs-studio/locale/en-US.ini
debug: Attempted path: /nix/store/r3ig7pcdmjz9ghqfw1jb7smdljhcxswx-obs-studio-32.1.0/bin/../share/obs/obs-studio/locale.ini
debug: Attempted path: /nix/store/r3ig7pcdmjz9ghqfw1jb7smdljhcxswx-obs-studio-32.1.0/bin/../share/obs/obs-studio/themes
debug: Attempted path: /nix/store/r3ig7pcdmjz9ghqfw1jb7smdljhcxswx-obs-studio-32.1.0/bin/../share/obs/obs-studio/themes/
warning: Crash or unclean shutdown detected
qt.qpa.services: Failed to register with host portal QDBusError("org.freedesktop.portal.Error.Failed", "Could not register app ID: Connection already associated with an application ID")
info: [Safe Mode] Safe mode launch selected, loading third-party plugins is disabled
info: Platform: Wayland
info: CPU Name: AMD Ryzen 9 7950X 16-Core Processor
info: CPU Speed: 4922.429MHz
info: Physical Cores: 16, Logical Cores: 32
info: Physical Memory: 63905MB Total, 12594MB Free
info: Kernel Version: Linux 6.19.9
info: Distribution: NixOS "26.05"
info: Desktop Environment: Hyprland (Hyprland)
info: Session Type: wayland
info: Current Date/Time: 2026-03-25, 19:21:19
info: Browser Hardware Acceleration: true
info: Qt Version: 6.10.2 (runtime), 6.10.2 (compiled)
info: Portable mode: false
warning: Safe Mode enabled.
info: OBS 32.1.0 (linux)
info: ---------------------------------
info: ---------------------------------
info: audio settings reset:
	samples per sec: 48000
	speakers:        2
	max buffering:   960 milliseconds
	buffering type:  dynamically increasing
info: ---------------------------------
info: Initializing OpenGL...
info: Using EGL/Wayland
info: Initialized EGL 1.5
info: Loading up OpenGL on adapter AMD AMD Radeon RX 6800 (radeonsi, navi21, ACO, DRM 3.64, 6.19.9)
info: OpenGL loaded successfully, version 4.6 (Core Profile) Mesa 26.0.3, shading language 4.60
info: ---------------------------------
info: video settings reset:
	base resolution:   2560x1080
	output resolution: 2560x1080
	downscale filter:  Bicubic
	fps:               60/1
	format:            NV12
	YUV mode:          Rec. 709/Partial
info: NV12 texture support enabled
info: P010 texture support not available
info: Audio monitoring device:
	name: Default
	id: default
info: ---------------------------------
warning: Failed to load 'en-US' text for module: 'decklink-captions.so'
warning: Failed to load 'en-US' text for module: 'decklink-output-ui.so'
libDeckLinkAPI.so: cannot open shared object file: No such file or directory
warning: A DeckLink iterator could not be created.  The DeckLink drivers may not be installed
warning: Failed to initialize module 'decklink.so'
warning: Skipping module 'frontend-tools', not on safe list
warning: Skipping module 'libcef', not on safe list
warning: Skipping module 'libEGL', not on safe list
warning: Skipping module 'libGLESv2', not on safe list
warning: Skipping module 'libvk_swiftshader', not on safe list
info: [pipewire] Available capture sources:
info: [pipewire]     - Monitor source
info: [pipewire]     - Window source
info: [obs-browser]: Version 2.26.8
info: [obs-browser]: CEF Version 127.0.6533.120 (runtime), 127.0.0-6533-fix-stutter-and-osr-extra-info.3042+g176b09c+chromium-127.0.6533.120 (compiled)
info: VAAPI: API version 1.23
info: FFmpeg VAAPI H264 encoding supported
info: FFmpeg VAAPI AV1 encoding not supported
info: FFmpeg VAAPI HEVC encoding supported
error: os_dlopen(libnvidia-encode.so.1->libnvidia-encode.so.1): libnvidia-encode.so.1: cannot open shared object file: No such file or directory

info: NVENC not supported
warning: Failed to initialize module 'obs-nvenc.so'
warning: Skipping module 'obs-websocket', not on safe list
info: [vlc-video]: VLC 3.0.23 Vetinari found, VLC video source enabled
info: ---------------------------------
info:   Loaded Modules:
info:     vlc-video.so
info:     text-freetype2.so
info:     rtmp-services.so
info:     obs-x264.so
info:     obs-webrtc.so
info:     obs-vst.so
info:     obs-transitions.so
info:     obs-qsv11.so
info:     obs-outputs.so
info:     obs-libfdk.so
info:     obs-filters.so
info:     obs-ffmpeg.so
info:     obs-browser.so
info:     linux-v4l2.so
info:     linux-pulseaudio.so
info:     linux-pipewire.so
info:     linux-jack.so
info:     linux-capture.so
info:     linux-alsa.so
info:     image-source.so
info:     decklink-output-ui.so
info:     decklink-captions.so
info: ---------------------------------
info: ---------------------------------
info: Available Encoders:
info:   Video Encoders:
info: 	- ffmpeg_svt_av1 (SVT-AV1)
info: 	- ffmpeg_aom_av1 (AOM AV1)
info: 	- ffmpeg_vaapi_tex (FFmpeg VAAPI H.264)
info: 	- hevc_ffmpeg_vaapi_tex (FFmpeg VAAPI HEVC)
info: 	- obs_x264 (x264)
info:   Audio Encoders:
info: 	- ffmpeg_aac (FFmpeg AAC)
info: 	- ffmpeg_opus (FFmpeg Opus)
info: 	- ffmpeg_pcm_s16le (FFmpeg PCM (16-bit))
info: 	- ffmpeg_pcm_s24le (FFmpeg PCM (24-bit))
info: 	- ffmpeg_pcm_f32le (FFmpeg PCM (32-bit float))
info: 	- ffmpeg_alac (FFmpeg ALAC (24-bit))
info: 	- ffmpeg_flac (FFmpeg FLAC (16-bit))
info: 	- libfdk_aac (libfdk AAC)
info: ==== Startup complete ===============================================
info: All scene data cleared
info: ------------------------------------------------
info: Device for 'Audio Output Capture' source Desktop Audio is also used for audio monitoring.
Deduplication logic is being applied to all monitored sources.
info: pulse-input: Server name: 'PulseAudio (on PipeWire 1.6.2) 15.0.0'
info: pulse-input: Audio format: s24le, 48000 Hz, 2 channels
info: pulse-input: Sample format s24le not supported by OBS,using float32le instead for recording
info: pulse-input: Started recording from 'alsa_output.usb-SteelSeries_Arctis_Nova_Pro_Wireless-00.iec958-stereo.monitor' (default)
info: [Loaded global audio device]: 'Desktop Audio'
info: pulse-input: Server name: 'PulseAudio (on PipeWire 1.6.2) 15.0.0'
info: pulse-input: Audio format: float32le, 48000 Hz, 2 channels
info: pulse-input: Started recording from 'rnnoise_source' (default)
info: [Loaded global audio device]: 'Mic/Aux'
info: PipeWire initialized
info: v4l2-input: Start capture from /dev/video0
info: Device for 'Audio Output Capture' source Desktop Audio is also used for audio monitoring.
Deduplication logic is being applied to all monitored sources.
info: v4l2-input: Input: 0
info: v4l2-input: Resolution: 640x480
info: v4l2-input: Pixelformat: MJPG
info: v4l2-input: Linesize: 0 Bytes
info: v4l2-input: Framerate: 30.00 fps
info: v4l2-input: /dev/video0: select timeout set to 166666 (5x frame periods)
info: PipeWire initialized
info: Switched to scene 'Scene 2'
info: ------------------------------------------------
info: Loaded scenes:
info: - scene 'Scene':
info:     - source: 'Screen Capture (PipeWire)' (pipewire-screen-capture-source)
info:     - source: 'Video Capture Device (V4L2)' (v4l2_input)
info: - scene 'Scene 2':
info:     - source: 'Screen Capture (PipeWire) 2' (pipewire-screen-capture-source)
info: ------------------------------------------------
info: [pipewire] Screencast session created
info: [pipewire] Screencast session created
error: v4l2-input: /dev/video0: select timed out
error: v4l2-input: /dev/video0: failed to log status
info: adding 21 milliseconds of audio buffering, total audio buffering is now 21 milliseconds (source: Desktop Audio)

info: [pipewire] Asking for monitor and window
info: [pipewire] Asking for monitor and window
info: [pipewire] source selected, setting up screencast
info: [pipewire] source selected, setting up screencast
info: [pipewire] Server version: 1.6.2
info: [pipewire] Library version: 1.6.2
info: [pipewire] Header version: 1.6.2
info: [pipewire] Created stream 0x5560a7252c90
info: [pipewire] Stream 0x5560a7252c90 state: "connecting" (error: none)
info: [pipewire] Playing stream 0x5560a7252c90
info: [pipewire] Stream 0x5560a7252c90 state: "paused" (error: none)
info: [pipewire] Server version: 1.6.2
info: [pipewire] Library version: 1.6.2
info: [pipewire] Header version: 1.6.2
info: [pipewire] Created stream 0x5560a721ded0
info: [pipewire] Stream 0x5560a721ded0 state: "connecting" (error: none)
info: [pipewire] Playing stream 0x5560a721ded0
info: [pipewire] Stream 0x5560a721ded0 state: "paused" (error: none)
info: [pipewire] Negotiated format:
info: [pipewire]     Format: 12 (Spa:Enum:VideoFormat:BGRA)
info: [pipewire]     Modifier: 0x0
info: [pipewire]     Size: 1920x1080
info: [pipewire]     Framerate: 0/1
info: [pipewire] Negotiated format:
info: [pipewire]     Format: 12 (Spa:Enum:VideoFormat:BGRA)
info: [pipewire]     Modifier: 0x20000002096bb03
info: [pipewire]     Size: 1920x1080
info: [pipewire]     Framerate: 0/1
info: [pipewire] Stream 0x5560a7252c90 state: "streaming" (error: none)
info: [pipewire] Negotiated format:
info: [pipewire]     Format: 12 (Spa:Enum:VideoFormat:BGRA)
info: [pipewire]     Modifier: 0x0
info: [pipewire]     Size: 1920x1080
info: [pipewire]     Framerate: 0/1
info: [pipewire] Negotiated format:
info: [pipewire]     Format: 12 (Spa:Enum:VideoFormat:BGRA)
info: [pipewire]     Modifier: 0x20000002096bb03
info: [pipewire]     Size: 1920x1080
info: [pipewire]     Framerate: 0/1
info: [pipewire] Stream 0x5560a721ded0 state: "streaming" (error: none)
error: Cannot create EGLImage: Arguments are inconsistent (for example, a valid context requires buffers not supplied by a valid surface).
info: [pipewire] Renegotiating stream
error: Cannot create EGLImage: Arguments are inconsistent (for example, a valid context requires buffers not supplied by a valid surface).
info: [pipewire] Renegotiating stream
info: [pipewire] Stream 0x5560a7252c90 state: "paused" (error: none)
info: [pipewire] Stream 0x5560a721ded0 state: "paused" (error: none)
info: [pipewire] Negotiated format:
info: [pipewire]     Format: 12 (Spa:Enum:VideoFormat:BGRA)
info: [pipewire]     Modifier: 0x20000002096bb03
info: [pipewire]     Size: 1920x1080
info: [pipewire]     Framerate: 0/1
info: [pipewire] Negotiated format:
info: [pipewire] Negotiated format:
info: [pipewire]     Format: 12 (Spa:Enum:VideoFormat:BGRA)
info: [pipewire]     Format: 12 (Spa:Enum:VideoFormat:BGRA)
info: [pipewire]     Modifier: 0x200000020967b03
info: [pipewire]     Modifier: 0x20000002096bb03
info: [pipewire]     Size: 1920x1080
info: [pipewire]     Size: 1920x1080
info: [pipewire]     Framerate: 0/1
info: [pipewire]     Framerate: 0/1
info: [pipewire] Negotiated format:
info: [pipewire]     Format: 12 (Spa:Enum:VideoFormat:BGRA)
info: [pipewire]     Modifier: 0x200000020967b03
info: [pipewire]     Size: 1920x1080
info: [pipewire]     Framerate: 0/1
info: [pipewire] Stream 0x5560a7252c90 state: "streaming" (error: none)
info: [pipewire] Stream 0x5560a721ded0 state: "streaming" (error: none)
error: Cannot create EGLImage: Arguments are inconsistent (for example, a valid context requires buffers not supplied by a valid surface).
info: [pipewire] Renegotiating stream
error: Cannot create EGLImage: Arguments are inconsistent (for example, a valid context requires buffers not supplied by a valid surface).
info: [pipewire] Renegotiating stream
info: [pipewire] Stream 0x5560a7252c90 state: "paused" (error: none)
info: [pipewire] Stream 0x5560a721ded0 state: "paused" (error: none)
info: [pipewire] Negotiated format:
info: [pipewire]     Format: 12 (Spa:Enum:VideoFormat:BGRA)
info: [pipewire]     Modifier: 0x200000020967b03
info: [pipewire]     Size: 1920x1080
info: [pipewire]     Framerate: 0/1
info: [pipewire] Negotiated format:
info: [pipewire]     Format: 12 (Spa:Enum:VideoFormat:BGRA)
info: [pipewire]     Size: 1920x1080
info: [pipewire]     Framerate: 0/1
info: [pipewire] Negotiated format:
info: [pipewire]     Format: 12 (Spa:Enum:VideoFormat:BGRA)
info: [pipewire]     Modifier: 0x200000020967b03
info: [pipewire]     Size: 1920x1080
info: [pipewire]     Framerate: 0/1
info: [pipewire] Negotiated format:
info: [pipewire]     Format: 12 (Spa:Enum:VideoFormat:BGRA)
info: [pipewire]     Size: 1920x1080
info: [pipewire]     Framerate: 0/1
info: [pipewire] Stream 0x5560a7252c90 state: "streaming" (error: none)
info: [pipewire] Stream 0x5560a721ded0 state: "streaming" (error: none)
zsh: segmentation fault (core dumped)  obs
```

### Additional context

This might be related to https://github.com/obsproject/obs-studio/issues/9733. Any other screen sharing through pipewire works. This also only started happening after I updated, before that everything worked. I'm on git Hyprland, but since its only OBS I dont think its the issue here. 

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.9, NixOS, 26.05 (Yarara), 26.05.20260321.6c9a78c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/s7bvgynzfisna3jdq2cr4jx73xnhxs27-source`

### Notify maintainers


@jb55
@materusPL
@fpletz
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/503459
