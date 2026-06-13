From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plex-desktop: disabling bundled gmmlib
Date: Sat, 13 Jun 2026 00:01:22 +0000
Message-ID: <528535.c4696648477@nixpkgs.nixlore.dev>
In-Reply-To: <528535@nixpkgs.nixlore.dev>
References: <528535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528535#issuecomment-4696648477
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, got it. Yeah, actually It's just failing to load the driver and defaulting to software rendering.

```
[MPVEngine/mpv] vaapi: libva: VA-API version 1.23.0
[MPVEngine/mpv] vaapi: libva: Trying to open /run/opengl-driver/lib/dri/iHD_drv_video.so
[MPVEngine/mpv] vaapi: libva: dlopen of /run/opengl-driver/lib/dri/iHD_drv_video.so failed: /run/opengl-driver/lib/dri/iHD_drv_video.so: undefined symbol: _ZN6GmmLib16GmmClientContext9GmmGetAILEv
[MPVEngine/mpv] vaapi: libva: Trying to open /usr/lib/dri/iHD_drv_video.so
[MPVEngine/mpv] vaapi: libva: Trying to open /usr/lib32/dri/iHD_drv_video.so
[MPVEngine/mpv] vaapi: libva: Trying to open /usr/lib/x86_64-linux-gnu/dri/iHD_drv_video.so
[MPVEngine/mpv] vaapi: libva: Trying to open /usr/lib/i386-linux-gnu/dri/iHD_drv_video.so
[MPVEngine/mpv] vaapi: libva: va_openDriver() returns -1
[MPVEngine/mpv] vaapi: libva: Trying to open /run/opengl-driver/lib/dri/i965_drv_video.so
[MPVEngine/mpv] vaapi: libva: Found init function __vaDriverInit_1_23
[MPVEngine/mpv] vaapi: libva: /run/opengl-driver/lib/dri/i965_drv_video.so init failed
[MPVEngine/mpv] vaapi: libva: va_openDriver() returns -1
[MPVEngine/mpv] vd: Could not create device.
[MPVEngine/mpv] vd: Using software decoding.
```

And, using the patched version fixes this. Stuttering is just my hardware. Thanks for pointing this out, I think we can move ahead with this.
