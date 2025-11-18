From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] [25.05] {electron-source.electron_39,electron_39-bin,electron-chromedriver_39}: init at 39.2.3, electron-{source,bin,chromedriver}: updates
Date: Tue, 18 Nov 2025 14:21:52 +0000
Message-ID: <462845.c3547848653@nixpkgs.nixlore.dev>
In-Reply-To: <462845@nixpkgs.nixlore.dev>
References: <462845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462845#issuecomment-3547848653
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I successfully built this on x86_64-linux and aarch64-linux.

I also tried building `netron` (with https://github.com/NixOS/nixpkgs/pull/462578) merged on top, but got some egl initialization failures:

```
[933866:1118/161457.204986:ERROR:ui/gl/angle_platform_impl.cc:42] Display.cpp:1093 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
ERR: Display.cpp:1093 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
[933866:1118/161457.205323:ERROR:ui/gl/egl_util.cc:92] EGL Driver message (Critical) eglInitialize: Failed to get system egl display
[933866:1118/161457.205405:ERROR:ui/gl/gl_display.cc:639] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[933866:1118/161457.205540:ERROR:ui/gl/angle_platform_impl.cc:42] Display.cpp:1093 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
ERR: Display.cpp:1093 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
[933866:1118/161457.205639:ERROR:ui/gl/egl_util.cc:92] EGL Driver message (Critical) eglInitialize: Failed to get system egl display
[933866:1118/161457.205733:ERROR:ui/gl/gl_display.cc:639] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[933866:1118/161457.205777:ERROR:ui/gl/gl_display.cc:674] Initialization of all EGL display types failed.
[933866:1118/161457.205814:ERROR:ui/ozone/common/gl_ozone_egl.cc:26] GLDisplayEGL::Initialize failed.
[933866:1118/161457.258378:ERROR:ui/gl/angle_platform_impl.cc:42] Display.cpp:1093 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
ERR: Display.cpp:1093 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
[933866:1118/161457.258525:ERROR:ui/gl/egl_util.cc:92] EGL Driver message (Critical) eglInitialize: Failed to get system egl display
[933866:1118/161457.258557:ERROR:ui/gl/gl_display.cc:639] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[933866:1118/161457.258603:ERROR:ui/gl/angle_platform_impl.cc:42] Display.cpp:1093 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
ERR: Display.cpp:1093 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
[933866:1118/161457.258627:ERROR:ui/gl/egl_util.cc:92] EGL Driver message (Critical) eglInitialize: Failed to get system egl display
[933866:1118/161457.258648:ERROR:ui/gl/gl_display.cc:639] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[933866:1118/161457.258668:ERROR:ui/gl/gl_display.cc:674] Initialization of all EGL display types failed.
[933866:1118/161457.258689:ERROR:ui/ozone/common/gl_ozone_egl.cc:26] GLDisplayEGL::Initialize failed.
[933866:1118/161457.260468:ERROR:components/viz/service/main/viz_main_impl.cc:189] Exiting GPU process due to errors during initialization
```

This might be an incompatibility with my system mesa vs what's in stable, not sure. I tried running it in gnome (wayland).

Running with `--disable-gpu` does work, I didn't yet test with other electron versions.
