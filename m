From: "MementoMortes" <MementoMortes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: weston: sddm not starting up with wayland following 15.0.0 update
Date: Wed, 04 Mar 2026 18:18:26 +0000
Message-ID: <496361.c3999305354@nixpkgs.nixlore.dev>
In-Reply-To: <496361@nixpkgs.nixlore.dev>
References: <496361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496361#issuecomment-3999305354
X-GitHub-Login: MementoMortes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having the same issue. journalctl output looks as follows:

Log snippet
```log
Mär 04 17:39:41 systemname sddm-helper[2435]: [PAM] Starting...
Mär 04 17:39:41 systemname sddm-helper[2435]: [PAM] Authenticating...
Mär 04 17:39:41 systemname sddm-helper[2435]: [PAM] returning.
Mär 04 17:39:41 systemname sddm-helper[2466]: Jumping to VT 1
Mär 04 17:39:41 systemname sddm-helper[2466]: VT mode fixed
Mär 04 17:39:41 systemname sddm-helper-start-wayland[2466]: Starting Wayland process "/nix/store/ha3i0cxdkdbx5yk1hf21zqgld82fb4wy-weston-15.0.0/bin/weston --shell=kiosk -c /nix/store/bwd0068dv73mv975ay29r380z7j4s3xf-weston.ini" "sddm"
Mär 04 17:39:41 systemname sddm-helper-start-wayland[2466]: started succesfully "/nix/store/ha3i0cxdkdbx5yk1hf21zqgld82fb4wy-weston-15.0.0/bin/weston --shell=kiosk -c /nix/store/bwd0068dv73mv975ay29r380z7j4s3xf-weston.ini"
Mär 04 17:39:41 systemname sddm-helper-start-wayland[2466]: "Date: 2026-03-04 CET\n[17:39:41.811] weston 15.0.0\n               https://wayland.freedesktop.org\n               Bug reports to: https://gitlab.freedesktop.org/wayland/weston/issues/\n               Build: 15.0.0\n[17:39:41.811] Command line: /nix/store/ha3i0cxdkdbx5yk1hf21zqgld82fb4wy-weston-15.0.0/bin/weston --shell=kiosk -c /nix/store/bwd0068dv73mv975ay29r380z7j4s3xf-weston.ini\n"
Mär 04 17:39:41 systemname sddm-helper-start-wayland[2466]: "[17:39:41.811] OS: Linux, 6.18.15, #1-NixOS SMP PREEMPT_DYNAMIC Fri Feb 27 21:05:10 UTC 2026, x86_64\n[17:39:41.811] Flight recorder: enabled, scopes subscribed: log\n"
Mär 04 17:39:41 systemname sddm-helper-start-wayland[2466]: "[17:39:41.811] Using config file '/nix/store/bwd0068dv73mv975ay29r380z7j4s3xf-weston.ini'\n"
Mär 04 17:39:41 systemname sddm-helper-start-wayland[2466]: "[17:39:41.812] Output repaint window is 7 ms maximum.\n"
Mär 04 17:39:41 systemname sddm-helper-start-wayland[2466]: "[17:39:41.812] Loading module '/nix/store/ha3i0cxdkdbx5yk1hf21zqgld82fb4wy-weston-15.0.0/lib/libweston-15/drm-backend.so'\n"
Mär 04 17:39:41 systemname sddm-helper-start-wayland[2466]: "[17:39:41.815] initializing drm backend\n"
Mär 04 17:39:41 systemname sddm-helper-start-wayland[2466]: "[17:39:41.815] Trying libseat launcher...\n"
Mär 04 17:39:41 systemname sddm-helper-start-wayland[2466]: "[17:39:41.815] [libseat/backend/seatd.c:64] Could not connect to socket /run/seatd.sock: No such file or directory\n"
Mär 04 17:39:41 systemname sddm-helper-start-wayland[2466]: "[17:39:41.815] [libseat/libseat.c:76] Backend 'seatd' failed to open seat, skipping\n"
Mär 04 17:39:41 systemname sddm-helper-start-wayland[2466]: "[17:39:41.816] [libseat/libseat.c:73] Seat opened with backend 'logind'\n"
Mär 04 17:39:41 systemname sddm-helper-start-wayland[2466]: "[17:39:41.816] libseat: session control granted\n"
Mär 04 17:39:41 systemname sddm-helper-start-wayland[2466]: "[17:39:41.818] using /dev/dri/card2\n"
Mär 04 17:39:41 systemname sddm-helper-start-wayland[2466]: "[17:39:41.818] DRM: supports atomic modesetting\n[17:39:41.818] DRM: supports GBM modifiers\n"
Mär 04 17:39:41 systemname sddm-helper-start-wayland[2466]: "[17:39:41.818] DRM: supports Atomic async page flip\n[17:39:41.818] DRM: supports picture aspect ratio\n"
Mär 04 17:39:41 systemname sddm-helper-start-wayland[2466]: "[17:39:41.821] Loading module '/nix/store/ha3i0cxdkdbx5yk1hf21zqgld82fb4wy-weston-15.0.0/lib/libweston-15/gl-renderer.so'\n"
Mär 04 17:39:42 systemname sddm-helper-start-wayland[2466]: "[17:39:42.050] Using rendering device: /dev/dri/renderD129\n[17:39:42.050] EGL version: 1.5\n[17:39:42.050] EGL vendor: NVIDIA\n[17:39:42.050] EGL client APIs: OpenGL_ES OpenGL\n[17:39:42.050] EGL features:\n               EGL Wayland extension: yes\n               context priority: yes\n               buffer age: yes\n               partial update: yes\n               swap buffers with damage: yes\n               configless context: yes\n               surfaceless context: yes\n               dmabuf support: modifiers\n               fence sync: yes (native, wait)\n"
Mär 04 17:39:42 systemname sddm-helper-start-wayland[2466]: "[17:39:42.085] GL version: OpenGL ES 3.2 NVIDIA 580.126.18\n[17:39:42.085] GLSL version: OpenGL ES GLSL ES 3.20\n[17:39:42.085] GL vendor: NVIDIA Corporation\n[17:39:42.085] GL renderer: NVIDIA GeForce RTX 4080 SUPER/PCIe/SSE2\n"
Mär 04 17:39:42 systemname sddm-helper-start-wayland[2466]: "[17:39:42.087] GL ES 3.2 - renderer features:\n               read-back format: ARGB8888\n               glReadPixels supports y-flip: no\n               glReadPixels supports PBO: yes\n               wl_shm 10 bpc formats: yes\n               wl_shm 16 bpc formats: yes\n               wl_shm half-float formats: yes\n               internal R and RG formats: yes\n               OES_EGL_image_external: yes\n               GPU timeline: yes\n               Texture immutability: yes\n               Required precision: yes\n"
Mär 04 17:39:42 systemname sddm-helper-start-wayland[2466]: "[17:39:42.087] Using GL renderer\n"
Mär 04 17:39:42 systemname sddm-helper-start-wayland[2466]: "[17:39:42.096] event6  - Power Button: is tagged by udev as: Keyboard\n[17:39:42.096] event6  - Power Button: device is a keyboard\n"
Mär 04 17:39:42 systemname sddm-helper-start-wayland[2466]: "[17:39:42.097] event8  - Video Bus: is tagged by udev as: Keyboard\n"
Mär 04 17:39:42 systemname sddm-helper-start-wayland[2466]: "[17:39:42.097] event8  - Video Bus: device is a keyboard\n"
Mär 04 17:39:42 systemname sddm-helper-start-wayland[2466]: "[17:39:42.098] event5  - Power Button: is tagged by udev as: Keyboard\n"
Mär 04 17:39:42 systemname sddm-helper-start-wayland[2466]: "[17:39:42.098] event5  - Power Button: device is a keyboard\n"
Mär 04 17:39:42 systemname sddm-helper-start-wayland[2466]: "[17:39:42.098] event4  - Sleep Button: is tagged by udev as: Keyboard\n"
Mär 04 17:39:42 systemname sddm-helper-start-wayland[2466]: "[17:39:42.098] event4  - Sleep Button: device is a keyboard\n"
Mär 04 17:39:42 systemname sddm-helper-start-wayland[2466]: "[17:39:42.099] event13 - HDA NVidia HDMI/DP,pcm=3: is tagged by udev as: Switch\n"
Mär 04 17:39:42 systemname sddm-helper-start-wayland[2466]: "[17:39:42.099] event13 - not using input device '/dev/input/event13'\n"
Mär 04 17:39:42 systemname sddm-helper-start-wayland[2466]: "[17:39:42.099] event14 - HDA NVidia HDMI/DP,pcm=7: is tagged by udev as: Switch\n"
Mär 04 17:39:42 systemname sddm-helper-start-wayland[2466]: "[17:39:42.099] event14 - not using input device '/dev/input/event14'\n"
Mär 04 17:39:42 systemname sddm-helper-start-wayland[2466]: "[17:39:42.100] event15 - HDA NVidia HDMI/DP,pcm=8: is tagged by udev as: Switch\n"
Mär 04 17:39:42 systemname sddm-helper-start-wayland[2466]: "[17:39:42.100] event15 - not using input device '/dev/input/event15'\n"
Mär 04 17:39:42 systemname sddm-helper-start-wayland[2466]: "[17:39:42.100] event16 - HDA NVidia HDMI/DP,pcm=9: is tagged by udev as: Switch\n"
Mär 04 17:39:42 systemname sddm-helper-start-wayland[2466]: "[17:39:42.100] event16 - not using input device '/dev/input/event16'\n"
Mär 04 17:39:42 systemname sddm-helper-start-wayland[2466]: "[17:39:42.101] event0  - keyboard : is tagged by udev as: Keyboard\n"
Mär 04 17:39:42 systemname sddm-helper-start-wayland[2466]: "[17:39:42.101] event0  - keyboard : device is a keyboard\n"
Mär 04 17:39:42 systemname sddm-helper-start-wayland[2466]: "[17:39:42.102] event1  - keyboard  Keyboard: is tagged by udev as: Keyboard\n"
Mär 04 17:39:42 systemname sddm-helper-start-wayland[2466]: "[17:39:42.102] event1  - keyboard  Keyboard: device is a keyboard\n"
Mär 04 17:39:42 systemname sddm-helper-start-wayland[2466]: "[17:39:42.157] event2  - mouse: is tagged by udev as: Mouse\n"
Mär 04 17:39:42 systemname sddm-helper-start-wayland[2466]: "[17:39:42.157] event2  - mouse: device set to 2400 DPI\n"
Mär 04 17:39:42 systemname sddm-helper-start-wayland[2466]: "[17:39:42.157] event2  - mouse: device is a pointer\n"
Mär 04 17:39:42 systemname sddm-helper-start-wayland[2466]: "[17:39:42.163] event3  - mouse Keyboard: is tagged by udev as: Keyboard\n"
Mär 04 17:39:42 systemname sddm-helper-start-wayland[2466]: "[17:39:42.164] event3  - mouse Keyboard: device is a keyboard\n"
Mär 04 17:39:42 systemname sddm-helper-start-wayland[2466]: "[17:39:42.168] event9  - HDA Intel PCH HDMI/DP,pcm=3: is tagged by udev as: Switch\n"
Mär 04 17:39:42 systemname sddm-helper-start-wayland[2466]: "[17:39:42.169] event9  - not using input device '/dev/input/event9'\n"
Mär 04 17:39:42 systemname sddm-helper-start-wayland[2466]: "[17:39:42.172] event10 - HDA Intel PCH HDMI/DP,pcm=7: is tagged by udev as: Switch\n"
Mär 04 17:39:42 systemname sddm-helper-start-wayland[2466]: "[17:39:42.173] event10 - not using input device '/dev/input/event10'\n"
Mär 04 17:39:42 systemname sddm-helper-start-wayland[2466]: "[17:39:42.176] event11 - HDA Intel PCH HDMI/DP,pcm=8: is tagged by udev as: Switch\n"
Mär 04 17:39:42 systemname sddm-helper-start-wayland[2466]: "[17:39:42.177] event11 - not using input device '/dev/input/event11'\n"
Mär 04 17:39:42 systemname sddm-helper-start-wayland[2466]: "[17:39:42.179] event12 - HDA Intel PCH HDMI/DP,pcm=9: is tagged by udev as: Switch\n"
Mär 04 17:39:42 systemname sddm-helper-start-wayland[2466]: "[17:39:42.179] event12 - not using input device '/dev/input/event12'\n"
Mär 04 17:39:42 systemname sddm-helper-start-wayland[2466]: "[17:39:42.181] event7  - Intel HID events: is tagged by udev as: Keyboard\n"
Mär 04 17:39:42 systemname sddm-helper-start-wayland[2466]: "[17:39:42.181] event7  - Intel HID events: device is a keyboard\n"
Mär 04 17:39:42 systemname sddm-helper-start-wayland[2466]: "[17:39:42.183] event17 - ydotoold virtual device: is tagged by udev as: Keyboard\n[17:39:42.183] event17 - ydotoold virtual device: emulating high-resolution scroll wheel events.\n"
Mär 04 17:39:42 systemname sddm-helper-start-wayland[2466]: "[17:39:42.183] event17 - ydotoold virtual device: device is a keyboard\n"
Mär 04 17:39:42 systemname sddm-helper-start-wayland[2466]: "[17:39:42.198] libinput: configuring device \"Power Button\".\n[17:39:42.198] libinput: configuring device \"Video Bus\".\n[17:39:42.198] libinput: configuring device \"Power Button\".\n[17:39:42.198] libinput: configuring device \"Sleep Button\".\n[17:39:42.198] libinput: configuring device \"keyboard \".\n[17:39:42.198] libinput: configuring device \"keyboard  Keyboard\".\n[17:39:42.198] libinput: configuring device \"mouse\".\n[17:39:42.198]           left-handed=false\n"
Mär 04 17:39:42 systemname sddm-helper-start-wayland[2466]: "[17:39:42.198] libinput: configuring device \"mouse Keyboard\".\n[17:39:42.198] libinput: configuring device \"Intel HID events\".\n[17:39:42.198] libinput: configuring device \"ydotoold virtual device\".\n"
Mär 04 17:39:42 systemname sddm-helper-start-wayland[2466]: "[17:39:42.198] DRM: head 'HDMI-A-2' found, connector 128 is disconnected.\n"
Mär 04 17:39:42 systemname sddm-helper-start-wayland[2466]: "[17:39:42.237] DRM: EDID for the following head fails conformity:\nBlock 1, CTA-861 Extension Block:\n  Video Capability Data Block: IT video formats are always overscanned, but bit 7 of Byte 3 of the CTA-861 Extension header is set to underscanned.\n  Colorimetry Data Block: Reserved bits MD0-MD3 must be 0.\n\n[17:39:42.237] DRM: head 'DP-2' found, connector 131 is connected, EDID make 'Acer Technologies', model 'XB273U NV', serial '6133130024201'\n               Supported EOTF modes: SDR, ST2084\n               Supported colorimetry modes: default, BT.2020 (YCC), BT.2020 (RGB)\n               Supported VRR modes: (none), Game\n"
Mär 04 17:39:42 systemname sddm-helper-start-wayland[2466]: "[17:39:42.274] DRM: EDID for the following head fails conformity:\nBlock 1, CTA-861 Extension Block:\n  Video Capability Data Block: IT video formats are always overscanned, but bit 7 of Byte 3 of the CTA-861 Extension header is set to underscanned.\n  Colorimetry Data Block: Reserved bits MD0-MD3 must be 0.\n\n[17:39:42.274] DRM: head 'DP-3' found, connector 135 is connected, EDID make 'Acer Technologies', model 'XB273U NV', serial '6133130864201'\n               Supported EOTF modes: SDR, ST2084\n               Supported colorimetry modes: default, BT.2020 (YCC), BT.2020 (RGB)\n               Supported VRR modes: (none), Game\n"
Mär 04 17:39:42 systemname sddm-helper-start-wayland[2466]: "[17:39:42.274] DRM: head 'DP-4' found, connector 139 is disconnected.\n"
Mär 04 17:39:42 systemname sddm-helper-start-wayland[2466]: "[17:39:42.274] Registered plugin API 'weston_drm_output_api_v1' of size 40\n[17:39:42.274] Registered plugin API 'weston_drm_virtual_output_api_v2' of size 48\n[17:39:42.274] Color manager: no-op\n                 protocol support: no\n[17:39:42.274] Setting output 'DP-2' to color AUTO format\n[17:39:42.274] Output 'DP-2' attempts EOTF mode SDR and colorimetry mode default.\n[17:39:42.274] Output 'DP-2' using color profile: stock sRGB color profile\n[17:39:42.275] Chosen EGL config details: id:  24 rgba: 8 8 8 0 buf: 24 dep:  0 stcl: 0 int: 0-1 type: win|pbf val: fix vis_id: XRGB8888 (0x34325258)\n"
Mär 04 17:39:42 systemname sddm-helper-start-wayland[2466]: "[17:39:42.275] Output DP-2 (crtc 62) video modes:\n               2560x1440@60.0, preferred, current, 241.5 MHz\n               2560x1440@170.1, 666.5 MHz\n               2560x1440@165.0, 646.6 MHz\n               2560x1440@143.9, 592.0 MHz\n               2560x1440@120.0, 497.8 MHz\n               1920x1080@119.9, 296.7 MHz\n               1920x1080@60.0, 148.5 MHz\n               1920x1080@59.9, 148.3 MHz\n               1920x1080@50.0, 148.5 MHz\n               1280x1440@59.9, 156.0 MHz\n               1280x1024@75.0, 135.0 MHz\n               1280x1024@60.0, 108.0 MHz\n               1280x720@59.9, 74.2 MHz\n               1280x720@50.0, 74.2 MHz\n               1024x768@120.0, 115.5 MHz\n               1024x768@100.0, 112.2 MHz\n               1024x768@75.0, 78.8 MHz\n               1024x768@70.1, 75.0 MHz\n               1024x768@60.0, 65.0 MHz\n               800x600@120.0, 73.2 MHz\n               800x600@99.7, 67.2 MHz\n               800x600@75.0, 49.5 MHz\n               800x600@72.2, 50.0 MHz\n               800x600@60.3, 40.0 MHz\n               800x600@56.2, 36.0 MHz\n               720x576@50.0, 27.0 MHz\n               720x480@59.9, 27.0 MHz\n               640x480@119.5, 52.5 MHz\n               640x480@99.8, 42.5 MHz\n               640x480@75.0, 31.5 MHz\n               640x480@72.8, 31.5 MHz\n               640x480@59.9, 25.2 MHz\n[17:39:42.275] associating input device event6 with output DP-2 (none by udev)\n[17:39:42.275] associating input device event8 with output DP-2 (none by udev)\n[17:39:42.275] associating input device event5 with output DP-2 (none by udev)\n[17:39:42.275] associating input device event4 with output DP-2 (none by udev)\n[17:39:42.275] associating input device event0 with output DP-2 (none by udev)\n[17:39:42.275] associating input device event1 with output DP-2 (none by udev)\n[17:39:42.275] associating input device event2 with output DP-2 (none by udev)\n[17:39:42.275] associating input device event3 with output DP-2 (none by udev)\n[17:39:42.275] associating input device event7 with output DP-2 (none by udev)\n[17:39:42.275] associating input device event17 with output DP-2 (none by udev)\n[17:39:42.275] Output 'DP-2' enabled with head(s) DP-2\n[17:39:42.275] Setting output 'DP-3' to color AUTO format\n[17:39:42.275] Output 'DP-3' attempts EOTF mode SDR and colorimetry mode default.\n[17:39:42.275] Output 'DP-3' using color profile: stock sRGB color profile\n"
Mär 04 17:39:42 systemname sddm-helper-start-wayland[2466]: "[17:39:42.275] Chosen EGL config details: id:  24 rgba: 8 8 8 0 buf: 24 dep:  0 stcl: 0 int: 0-1 type: win|pbf val: fix vis_id: XRGB8888 (0x34325258)\n"
Mär 04 17:39:42 systemname sddm-helper-start-wayland[2466]: Directory "/run/user/175" has changed, checking for Wayland socket
Mär 04 17:39:42 systemname sddm-helper-start-wayland[2466]: Found Wayland socket "/run/user/175/wayland-1"
Mär 04 17:39:42 systemname sddm-helper-start-wayland[2466]: "[17:39:42.275] Output DP-3 (crtc 81) video modes:\n               2560x1440@60.0, preferred, current, 241.5 MHz\n               2560x1440@170.1, 666.5 MHz\n               2560x1440@165.0, 646.6 MHz\n               2560x1440@143.9, 592.0 MHz\n               2560x1440@120.0, 497.8 MHz\n               1920x1080@119.9, 296.7 MHz\n               1920x1080@60.0, 148.5 MHz\n               1920x1080@59.9, 148.3 MHz\n               1920x1080@50.0, 148.5 MHz\n               1280x1440@59.9, 156.0 MHz\n               1280x1024@75.0, 135.0 MHz\n               1280x1024@60.0, 108.0 MHz\n               1280x720@59.9, 74.2 MHz\n               1280x720@50.0, 74.2 MHz\n               1024x768@120.0, 115.5 MHz\n               1024x768@100.0, 112.2 MHz\n               1024x768@75.0, 78.8 MHz\n               1024x768@70.1, 75.0 MHz\n               1024x768@60.0, 65.0 MHz\n               800x600@120.0, 73.2 MHz\n               800x600@99.7, 67.2 MHz\n               800x600@75.0, 49.5 MHz\n               800x600@72.2, 50.0 MHz\n               800x600@60.3, 40.0 MHz\n               800x600@56.2, 36.0 MHz\n               720x576@50.0, 27.0 MHz\n               720x480@59.9, 27.0 MHz\n               640x480@119.5, 52.5 MHz\n               640x480@99.8, 42.5 MHz\n               640x480@75.0, 31.5 MHz\n               640x480@72.8, 31.5 MHz\n               640x480@59.9, 25.2 MHz\n[17:39:42.275] Output 'DP-3' enabled with head(s) DP-3\n[17:39:42.275] Compositor capabilities:\n               arbitrary surface rotation: yes\n               screen capture uses y-flip: yes\n               cursor planes: yes\n               arbitrary resolutions: no\n               view mask clipping: yes\n               explicit sync: yes\n               color operations: yes\n               color representation: yes\n               presentation clock: CLOCK_MONOTONIC, id 1\n               presentation clock resolution: 0.000000001 s\n[17:39:42.276] Loading module '/nix/store/ha3i0cxdkdbx5yk1hf21zqgld82fb4wy-weston-15.0.0/lib/weston/kiosk-shell.so'\n"
Mär 04 17:39:42 systemname sddm-helper-start-wayland[2466]: "weston: ../libweston/renderer-gl/gl-shaders.c:765: gl_shader_load_config_representation: Assertion `shader->yuv_coefficients_uniform == -1' failed.\n"
Mär 04 17:39:42 systemname systemd-coredump[2485]: [🡕] Process 2470 (weston) of user 175 dumped core.
                                                 
                                                 Module /nix/store/ha3i0cxdkdbx5yk1hf21zqgld82fb4wy-weston-15.0.0/bin/weston without build-id.
                                                 Module kiosk-shell.so without build-id.
                                                 Module libpciaccess.so.0 without build-id.
                                                 Module libbz2.so.1 without build-id.
                                                 Module liblzma.so.5 without build-id.
                                                 Module libxml2.so.16 without build-id.
                                                 Module libz.so.1 without build-id.
                                                 Module libstdc++.so.6 without build-id.
                                                 Module libdrm_intel.so.1 without build-id.
                                                 Module libdrm_amdgpu.so.1 without build-id.
                                                 Module libxshmfence.so.1 without build-id.
                                                 Module libxcb-sync.so.1 without build-id.
                                                 Module libsensors.so.5 without build-id.
                                                 Module libzstd.so.1 without build-id.
                                                 Module libgcc_s.so.1 without build-id.
                                                 Module libxcb-shm.so.0 without build-id.
                                                 Module libxcb-xfixes.so.0 without build-id.
                                                 Module libxcb-randr.so.0 without build-id.
                                                 Module libexpat.so.1 without build-id.
                                                 Module libX11-xcb.so.1 without build-id.
                                                 Module libX11.so.6 without build-id.
                                                 Module libXdmcp.so.6 without build-id.
                                                 Module libXau.so.6 without build-id.
                                                 Module libxcb-present.so.0 without build-id.
                                                 Module libxcb-dri3.so.0 without build-id.
                                                 Module libxcb.so.1 without build-id.
                                                 Module libGLdispatch.so.0 without build-id.
                                                 Module libGLESv2.so.2 without build-id.
                                                 Module libEGL.so.1 without build-id.
                                                 Module gl-renderer.so without build-id.
                                                 Module libseat.so.1 without build-id.
                                                 Module libgbm.so.1 without build-id.
                                                 Module drm-backend.so without build-id.
                                                 Module libpcre2-8.so.0 without build-id.
                                                 Module libcap-ng.so.0 without build-id.
                                                 Module libgudev-1.0.so.0 without build-id.
                                                 Module libaudit.so.1 without build-id.
                                                 Module libwacom.so.9 without build-id.
                                                 Module libmtdev.so.1 without build-id.
                                                 Module libffi.so.8 without build-id.
                                                 Module libpam.so.0 without build-id.
                                                 Module libxkbcommon.so.0 without build-id.
                                                 Module libdrm.so.2 without build-id.
                                                 Module libdisplay-info.so.2 without build-id.
                                                 Module libevdev.so.2 without build-id.
                                                 Module libinput.so.10 without build-id.
                                                 Module libweston-15.so.0 without build-id.
                                                 Module libexec_weston.so.0 without build-id.
                                                 Stack trace of thread 2470:
                                                 #0  0x00007f4897c9fdcc __pthread_kill_implementation (libc.so.6 + 0x9fdcc)
                                                 #1  0x00007f4897c4265e raise (libc.so.6 + 0x4265e)
                                                 #2  0x00007f4897c29350 abort (libc.so.6 + 0x29350)
                                                 #3  0x00007f4897c292b9 __assert_fail_base.cold (libc.so.6 + 0x292b9)
                                                 #4  0x00007f4896cc8ceb gl_renderer_use_program.cold (gl-renderer.so + 0x7ceb)
                                                 #5  0x00007f4896cd1471 gl_renderer_repaint_output (gl-renderer.so + 0x10471)
                                                 #6  0x00007f4896f934ab drm_output_render_gl (drm-backend.so + 0x204ab)
                                                 #7  0x00007f4896f871dc drm_output_render (drm-backend.so + 0x141dc)
                                                 #8  0x00007f4896f8737e drm_output_repaint (drm-backend.so + 0x1437e)
                                                 #9  0x00007f4897bb0de3 output_repaint_timer_handler (libweston-15.so.0 + 0x39de3)
                                                 #10 0x00007f4897e6a252 wl_event_loop_dispatch (libwayland-server.so.0 + 0xd252)
                                                 #11 0x00007f4897e676d5 wl_display_run (libwayland-server.so.0 + 0xa6d5)
                                                 #12 0x00007f4897e9f4f6 wet_main (libexec_weston.so.0 + 0x144f6)
                                                 #13 0x00007f4897c2b285 __libc_start_call_main (libc.so.6 + 0x2b285)
                                                 #14 0x00007f4897c2b338 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2b338)
                                                 #15 0x000055998c65a085 _start (/nix/store/ha3i0cxdkdbx5yk1hf21zqgld82fb4wy-weston-15.0.0/bin/weston + 0x1085)
                                                 ELF object binary architecture: AMD x86-64
Mär 04 17:39:42 systemname systemd[1]: systemd-coredump@0-1-2484_2485-0.service: Deactivated successfully.
Mär 04 17:39:42 systemname sddm-helper-start-wayland[2466]: wayland compositor finished 6 QProcess::CrashExit
Mär 04 17:39:42 systemname sddm-helper-start-wayland[2466]: quitting helper-start-wayland
Mär 04 17:39:42 systemname sddm-helper-start-wayland[2466]: Stopping... "/nix/store/511hfrnnpqx3yfxnadpjfhd80f58r51a-sddm-wrapped/bin/sddm-greeter-qt6"
Mär 04 17:39:42 systemname sddm-helper-start-wayland[2466]: wayland greeter finished 15 QProcess::CrashExit
Mär 04 17:39:42 systemname sddm-helper-start-wayland[2466]: quitting helper-start-wayland
Mär 04 17:39:42 systemname sddm-helper[2435]: [PAM] Closing session
Mär 04 17:39:42 systemname sddm-helper[2435]: [PAM] Ended.
Mär 04 17:39:42 systemname sddm[2430]: Auth: sddm-helper exited successfully
```
