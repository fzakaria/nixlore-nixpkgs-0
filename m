From: "Systemabel" <Systemabel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasticity 25.3.x: stuttering & lag, unusable
Date: Thu, 14 May 2026 16:59:14 +0000
Message-ID: <487729.c4452826758@nixpkgs.nixlore.dev>
In-Reply-To: <487729@nixpkgs.nixlore.dev>
References: <487729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487729#issuecomment-4452826758
X-GitHub-Login: Systemabel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi again, I had my version of Plasticity fixed to the version you provided above, but it seems the behavior was reverted back to how it was when I opened this issue. Switching to the pkgs.plasticity on version 25.3.9 shows the issue remains. It only started again a few days ago. Could this be due to an amdgpu driver updates or kernel updates?

I'm using the

Here's the log:

   25.3.8 log
```
11:53:30.896 › MAIN: Process starting...
11:53:30.898 › MAIN: Application version 25.3.8
11:53:30.900 › MAIN: ...Process started

DevTools listening on ws://127.0.0.1:9223/devtools/browser/cd7befc9-6690-4ff1-bb23-612281ed17f0
11:53:30.968 › MAIN: App ready
loading file:///nix/store/xrfdg770b3y7j6717yp7yddf2xgm8zb2-plasticity-25.3.8/lib/Plasticity/resources/app/.webpack/renderer/app_window/index.html file:///nix/store/xrfdg770b3y7j6717yp7yddf2xgm8zb2-plasticity-25.3.8/lib/Plasticity/resources/app/.webpack/renderer/app_window/index.html
[1949823:0514/115331.083731:ERROR:angle_platform_impl.cc(44)] Display.cpp:1066 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
ERR: Display.cpp:1066 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
[1949823:0514/115331.083842:ERROR:gl_display.cc(520)] EGL Driver message (Critical) eglInitialize: glXQueryExtensionsString returned NULL
[1949823:0514/115331.083895:ERROR:gl_display.cc(790)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[1949823:0514/115331.084843:ERROR:angle_platform_impl.cc(44)] Display.cpp:1066 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
ERR: Display.cpp:1066 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
[1949823:0514/115331.084899:ERROR:gl_display.cc(520)] EGL Driver message (Critical) eglInitialize: glXQueryExtensionsString returned NULL
[1949823:0514/115331.084930:ERROR:gl_display.cc(790)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[1949823:0514/115331.084960:ERROR:gl_display.cc(824)] Initialization of all EGL display types failed.
[1949823:0514/115331.085015:ERROR:gl_ozone_egl.cc(26)] GLDisplayEGL::Initialize failed.
[1949823:0514/115331.105697:ERROR:angle_platform_impl.cc(44)] Display.cpp:1066 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
ERR: Display.cpp:1066 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
[1949823:0514/115331.105752:ERROR:gl_display.cc(520)] EGL Driver message (Critical) eglInitialize: glXQueryExtensionsString returned NULL
[1949823:0514/115331.105779:ERROR:gl_display.cc(790)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[1949823:0514/115331.106445:ERROR:angle_platform_impl.cc(44)] Display.cpp:1066 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
ERR: Display.cpp:1066 (initialize): ANGLE Display::initialize error 12289: glXQueryExtensionsString returned NULL
[1949823:0514/115331.106481:ERROR:gl_display.cc(520)] EGL Driver message (Critical) eglInitialize: glXQueryExtensionsString returned NULL
[1949823:0514/115331.106504:ERROR:gl_display.cc(790)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[1949823:0514/115331.106527:ERROR:gl_display.cc(824)] Initialization of all EGL display types failed.
[1949823:0514/115331.106549:ERROR:gl_ozone_egl.cc(26)] GLDisplayEGL::Initialize failed.
[1949823:0514/115331.108133:ERROR:viz_main_impl.cc(186)] Exiting GPU process due to errors during initialization
MESA-LOADER: failed to open dri: /nix/store/j193mfi0f921y0kfs8vjc1znnr45ispv-glibc-2.40-66/lib/libc.so.6: version `GLIBC_ABI_GNU2_TLS' not found (required by /nix/store/b793hmy0383vxaax7hiaslzmizzd3pmg-mesa-26.0.6/lib/libgallium-26.0.6.so) (search paths /run/opengl-driver/lib/gbm, suffix _gbm)
11:53:31.351 › RENDER: Process starting...
11:53:31.419 › RENDER: License validity: true
11:53:31.806 › RENDER: ... Process started
[1949855:0514/115331.892228:ERROR:gl_utils.cc(402)] [.WebGL-0x293000f22a00]GL Driver Message (OpenGL, Performance, GL_CLOSE_PATH_NV, High): GPU stall due to ReadPixels
[1949855:0514/115332.675269:ERROR:gl_utils.cc(402)] [.WebGL-0x293000f22a00]GL Driver Message (OpenGL, Performance, GL_CLOSE_PATH_NV, High): GPU stall due to ReadPixels
[1949855:0514/115332.714745:ERROR:gl_utils.cc(402)] [.WebGL-0x293000f22a00]GL Driver Message (OpenGL, Performance, GL_CLOSE_PATH_NV, High): GPU stall due to ReadPixels
[1949855:0514/115333.089720:ERROR:gl_utils.cc(402)] [.WebGL-0x293000f22a00]GL Driver Message (OpenGL, Performance, GL_CLOSE_PATH_NV, High): GPU stall due to ReadPixels (this message will no longer repeat)
11:53:33.100 › MAIN: Main window loaded
^C11:54:16.279 › MAIN: Main window closed
```
and this

   25.3.9 log
```
11:56:27.613 › MAIN: Process starting...
11:56:27.615 › MAIN: Application version 25.3.9
11:56:27.617 › MAIN: ...Process started

DevTools listening on ws://127.0.0.1:9223/devtools/browser/4ffb82a8-a82e-45ba-889d-ed410bd13bb1
11:56:27.687 › MAIN: App ready
loading file:///nix/store/8qr7y02jgwcmhq0f2zzy5wzkls1k8sz4-plasticity-25.3.9/lib/Plasticity/resources/app/.webpack/renderer/app_window/index.html file:///nix/store/8qr7y02jgwcmhq0f2zzy5wzkls1k8sz4-plasticity-25.3.9/lib/Plasticity/resources/app/.webpack/renderer/app_window/index.html
[1956582:0514/115627.901722:FATAL:gpu_init.cc(497)] Passthrough is not supported, GL is egl, ANGLE is
[1956547:0514/115628.388469:ERROR:gpu_process_host.cc(957)] GPU process exited unexpectedly: exit_code=133
[1956627:0514/115628.452716:FATAL:gpu_init.cc(497)] Passthrough is not supported, GL is egl, ANGLE is
[1956547:0514/115628.933706:ERROR:gpu_process_host.cc(957)] GPU process exited unexpectedly: exit_code=133
[1956649:0514/115628.999589:FATAL:gpu_init.cc(497)] Passthrough is not supported, GL is egl, ANGLE is
[1956547:0514/115629.476965:ERROR:gpu_process_host.cc(957)] GPU process exited unexpectedly: exit_code=133
11:56:29.729 › RENDER: Process starting...
11:56:29.782 › RENDER: License validity: true
11:56:30.159 › RENDER: ... Process started
[1956671:0514/115630.250968:ERROR:gl_utils.cc(402)] [.WebGL-0x3ad000f48600]GL Driver Message (OpenGL, Performance, GL_CLOSE_PATH_NV, High): GPU stall due to ReadPixels
[1956671:0514/115630.939706:ERROR:gl_utils.cc(402)] [.WebGL-0x3ad000f48600]GL Driver Message (OpenGL, Performance, GL_CLOSE_PATH_NV, High): GPU stall due to ReadPixels
[1956671:0514/115630.978303:ERROR:gl_utils.cc(402)] [.WebGL-0x3ad000f48600]GL Driver Message (OpenGL, Performance, GL_CLOSE_PATH_NV, High): GPU stall due to ReadPixels
[1956671:0514/115631.281356:ERROR:gl_utils.cc(402)] [.WebGL-0x3ad000f48600]GL Driver Message (OpenGL, Performance, GL_CLOSE_PATH_NV, High): GPU stall due to ReadPixels (this message will no longer repeat)
11:56:31.293 › MAIN: Main window loaded
^C11:58:04.210 › MAIN: Main window closed
```
Edit: I fixed this though creating my own package with the plasticity.nix as template. Here's the changes: [my commit](https://github.com/NixOS/nixpkgs/commit/24165783aff30abd51017f226b7db5dde33599ae)
Those changes are pulled directly from PR [#487732](https://github.com/NixOS/nixpkgs/pull/487732)
