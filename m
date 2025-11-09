From: "zierf" <zierf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcef: drop
Date: Sun, 09 Nov 2025 17:16:32 +0000
Message-ID: <458774.c3508538498@nixpkgs.nixlore.dev>
In-Reply-To: <458774@nixpkgs.nixlore.dev>
References: <458774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458774#issuecomment-3508538498
X-GitHub-Login: zierf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somehow the NVENC support in the recording section got lost along the way.
```SH
info: [obs-browser]: Version 2.26.2
info: [obs-browser]: CEF Version 127.0.6533.120 (runtime), 127.0.0-6533-fix-stutter-and-osr-extra-info.3042+g176b09c+chromium-127.0.6533.120 (compiled)
info: [obs-browser]: Blacklisted driver detected, disabling browser source hardware acceleration.
info: VAAPI: API version 1.22
info: FFmpeg VAAPI H264 encoding supported
info: FFmpeg VAAPI AV1 encoding supported
info: FFmpeg VAAPI HEVC encoding supported
warning: [NVENC] Test process failed: nvenc_lib
info: NVENC not supported
warning: Failed to initialize module 'obs-nvenc.so'
```
https://github.com/user-attachments/assets/f2c873d7-a391-4c34-9302-33c5b3e9978c

---

For comparison, here is the output and list of codecs from before.
```SH
info: [obs-browser]: Version 2.26.2
info: [obs-browser]: CEF Version 138.0.7204.97 (runtime), 138.0.17+gac9b751+chromium-138.0.7204.97 (compiled)
info: [obs-browser]: Blacklisted driver detected, disabling browser source hardware acceleration.
info: VAAPI: API version 1.22
info: FFmpeg VAAPI H264 encoding supported
info: FFmpeg VAAPI AV1 encoding supported
info: FFmpeg VAAPI HEVC encoding supported
info: [obs-nvenc] NVENC version: 12.1 (compiled) / 13.0 (driver), CUDA driver version: 13.0, AV1 supported: true
```
https://github.com/user-attachments/assets/443747ec-79b1-4f45-a332-23e16d08be78

---
```NIX
programs.obs-studio = {
  enable = true;
  enableVirtualCamera = true;
  plugins =
    with pkgs.obs-studio-plugins; [
      input-overlay
      obs-backgroundremoval
      obs-gstreamer
      obs-pipewire-audio-capture
      obs-shaderfilter
      obs-vaapi
      obs-vkcapture
    ];
};
```
