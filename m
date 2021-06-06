From: "cpages" <cpages@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: minecraft: game doesn't launch after #114134
Date: Sun, 06 Jun 2021 16:43:05 +0000
Message-ID: <114732.c855426965@nixpkgs.nixlore.dev>
In-Reply-To: <114732@nixpkgs.nixlore.dev>
References: <114732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114732#issuecomment-855426965
X-GitHub-Login: cpages
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I finally got to spend some time on this, but couldn't get it working. There are several issues:

- The latest launcher-core versions are not available as .tar.gz in the usual place and I couldn't find a new url. I got past that with some manual packaging from another installation
- The launcher downloads the latest version of itself in ~/.minecraft/launcher and runs from there, so our current patching is not enough. I got past that overriding that folder with patched exec and libs
- Some new dependancies: at-spi2-core, at-spi2-atk, libdrm and mesa for the launcher to run in the first place
- The latest version comes with a libEGL and libGLESv2 of its own, and if I try to run with them I get this error:

```
[0606/180442.529380:INFO:main_context.cpp(136)] CEF initialized successfully.
[0606/180442.532314:INFO:main_context.cpp(138)] CEF version: 86.0.23+ga2c2edf+chromium-86.0.4240.193
sh: orca: no s'ha trobat l'ordre
Created browser window for reuse: 0x1c00001
[0606/180442.593253:ERROR:browser_main_loop.cc(269)] Gdk: _gdk_frame_clock_freeze: assertion 'GDK_IS_FRAME_CLOCK (clock)' failed
[0606/180446.122626:ERROR:browser_main_loop.cc(269)] Gdk: _gdk_frame_clock_thaw: assertion 'GDK_IS_FRAME_CLOCK (clock)' failed
[0606/180446.127778:ERROR:gl_surface_egl.cc(767)] EGL Driver message (Critical) eglMakeCurrent: Failed to make the GLX context current
[0606/180446.128377:ERROR:gl_surface_egl.cc(767)] EGL Driver message (Critical) eglMakeCurrent: Failed to make the GLX context current
[0606/180446.128673:ERROR:skia_output_surface_impl_on_gpu.cc(1204)] Failed to make current.
[0606/180446.130206:WARNING:xproto_util.cc(51)] X error received: serial 438, error_code 170 (GLXBadWindow), request_code 151, minor_code 5 (X_GLXMakeCurrent)
[0606/180446.131171:WARNING:xproto_util.cc(51)] X error received: serial 439, error_code 162 (GLXBadContextTag), request_code 151, minor_code 5 (X_GLXMakeCurrent)
[0606/180446.131242:ERROR:skia_output_surface_impl_on_gpu.cc(1204)] Failed to make current.
[0606/180446.488750:WARNING:gpu_process_host.cc(1262)] The GPU process has crashed 1 time(s)
[0606/180446.554331:WARNING:gpu_process_host.cc(990)] Reinitialized the GPU process after a crash. The reported initialization time was 61 ms
```

I also tried to remove them and symlink to the ones provided by libglvnd, but then I get this:

```
[0606/180625.352677:INFO:main_context.cpp(136)] CEF initialized successfully.
[0606/180625.352769:INFO:main_context.cpp(138)] CEF version: 86.0.23+ga2c2edf+chromium-86.0.4240.193
sh: orca: no s'ha trobat l'ordre
Created browser window for reuse: 0x2000001
[0606/180625.410317:ERROR:browser_main_loop.cc(269)] Gdk: _gdk_frame_clock_freeze: assertion 'GDK_IS_FRAME_CLOCK (clock)' failed
[0606/180625.435734:ERROR:gl_surface_egl.cc(767)] EGL Driver message (Error) eglCreateContext: EGL_BAD_MATCH error: In eglCreateContext: Failure in argument parsing

[0606/180625.435815:ERROR:gl_context_egl.cc(248)] eglCreateContext failed with error EGL_BAD_MATCH
[0606/180625.435862:ERROR:gles2_command_buffer_stub.cc(319)] ContextResult::kFatalFailure: Failed to create context.
[0606/180639.602514:ERROR:browser_main_loop.cc(269)] Gdk: _gdk_frame_clock_thaw: assertion 'GDK_IS_FRAME_CLOCK (clock)' failed
[0606/180639.604516:INFO:LauncherAppRenderer.cpp(505)] OnContextReleased: no frame (unknown context), browser id=1
[0606/180639.605945:INFO:LauncherAppRenderer.cpp(69)] OnBrowserDestroyed: id=1
```
Moreover, in some cases the launcher re-downloads the files in ~/.minecraft/launcher overriding my patched copies, so the situation is now similar to steam, so maybe we have to solve it in a similar way.
