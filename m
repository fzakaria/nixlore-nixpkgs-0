From: "stvhay" <stvhay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mpv 0.41.0 produces binary that crashes with CODESIGNING Invalid Page on macOS 26.4 aarch64-darwin
Date: Thu, 16 Apr 2026 19:01:25 +0000
Message-ID: <510685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510685
X-GitHub-Login: stvhay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce
```
nix build github:NixOS/nixpkgs/817d1a3f570e604a3cad52c27eabc92af705db60#mpv-unwrapped
```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/job/nixpkgs/nixpkgs-25.11-darwin/mpv-unwrapped.aarch64-darwin

### Relevant log output
```console
Using versionCheckHook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/jqayyk764qxb0q4zii75d1zhg24gw56k-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
/nix/var/nix/builds/nix-54319-1541558534/source/TOOLS /nix/var/nix/builds/nix-54319-1541558534/source
patching script interpreter paths in docutils-wrapper.py dylib_unhell.py file2string.py gen-interface-changes.py gen-mpv-desktop.py macos-sdk-version.py macos-swift-lib-directory.py matroska.py osxbundle.py stats-conv.py gen-osd-font.sh idet.sh
docutils-wrapper.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/h3l9h1vmbzvgs4x1ffl0pqbmzhlk89yl-python3-3.13.12/bin/python3"
dylib_unhell.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/h3l9h1vmbzvgs4x1ffl0pqbmzhlk89yl-python3-3.13.12/bin/python3"
file2string.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/h3l9h1vmbzvgs4x1ffl0pqbmzhlk89yl-python3-3.13.12/bin/python3"
gen-interface-changes.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/h3l9h1vmbzvgs4x1ffl0pqbmzhlk89yl-python3-3.13.12/bin/python3"
gen-mpv-desktop.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/h3l9h1vmbzvgs4x1ffl0pqbmzhlk89yl-python3-3.13.12/bin/python3"
macos-sdk-version.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/h3l9h1vmbzvgs4x1ffl0pqbmzhlk89yl-python3-3.13.12/bin/python3"
macos-swift-lib-directory.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/h3l9h1vmbzvgs4x1ffl0pqbmzhlk89yl-python3-3.13.12/bin/python3"
matroska.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/h3l9h1vmbzvgs4x1ffl0pqbmzhlk89yl-python3-3.13.12/bin/python3"
osxbundle.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/h3l9h1vmbzvgs4x1ffl0pqbmzhlk89yl-python3-3.13.12/bin/python3"
stats-conv.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/h3l9h1vmbzvgs4x1ffl0pqbmzhlk89yl-python3-3.13.12/bin/python3"
gen-osd-font.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqyw7p8wq3pr9svqw10rnk0acg1ns0hf-bash-interactive-5.3p3/bin/sh"
idet.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqyw7p8wq3pr9svqw10rnk0acg1ns0hf-bash-interactive-5.3p3/bin/sh"
/nix/var/nix/builds/nix-54319-1541558534/source
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
mesonConfigurePhase flags: --prefix=/nix/store/v1n29hyqy34kbcjx85mi1az28qbhrzd1-mpv-0.41.0 --libdir=/nix/store/v1n29hyqy34kbcjx85mi1az28qbhrzd1-mpv-0.41.0/lib --libexecdir=/nix/store/v1n29hyqy34kbcjx85mi1az28qbhrzd1-mpv-0.41.0/libexec --bindir=/nix/store/v1n29hyqy34kbcjx85mi1az28qbhrzd1-mpv-0.41.0/bin --sbindir=/nix/store/v1n29hyqy34kbcjx85mi1az28qbhrzd1-mpv-0.41.0/sbin --includedir=/nix/store/s3789dr061gcsqd5576y0hdjy13n0ld0-mpv-0.41.0-dev/include --mandir=/nix/store/dgfnx23vx94midshcdi7a98nws5nsp6r-mpv-0.41.0-man/share/man --infodir=/nix/store/v1n29hyqy34kbcjx85mi1az28qbhrzd1-mpv-0.41.0/share/info --localedir=/nix/store/v1n29hyqy34kbcjx85mi1az28qbhrzd1-mpv-0.41.0/share/locale -Dauto_features=auto -Dwrap_mode=nodownload --buildtype=plain -Ddefault_library=shared -Dlibmpv=true -Dmanpage-build=enabled -Dcdda=disabled -Ddvbin=disabled -Ddvdnav=enabled -Dopenal=enabled -Dsdl2-audio=disabled -Dsdl2-gamepad=disabled -Dsdl2-video=disabled
The Meson build system
Version: 1.9.1
Source dir: /nix/var/nix/builds/nix-54319-1541558534/source
Build dir: /nix/var/nix/builds/nix-54319-1541558534/source/build
Build type: native build
Project name: mpv
Project version: 0.41.0
C compiler for the host machine: clang (clang 21.1.7 "clang version 21.1.7")
C linker for the host machine: clang ld64 954.16
Host machine cpu family: aarch64
Host machine cpu: aarch64
Program python3 found: YES (/nix/store/h3l9h1vmbzvgs4x1ffl0pqbmzhlk89yl-python3-3.13.12/bin/python3)
Found pkg-config: YES (/nix/store/smyy0bxgj580rpia02745mwpanp4cga6-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency libavcodec found: YES 62.11.100
Run-time dependency libavfilter found: YES 11.4.100
Run-time dependency libavformat found: YES 62.3.100
Run-time dependency libavutil found: YES 60.8.100
Run-time dependency libswresample found: YES 6.1.100
Run-time dependency libswscale found: YES 9.1.100
Run-time dependency libplacebo found: YES 7.351.0
Run-time dependency libass found: YES 0.17.4
Compiler for C supports arguments -Wdisabled-optimization: YES
Compiler for C supports arguments -Wempty-body: YES
Compiler for C supports arguments -Wformat: YES
Compiler for C supports arguments -Wimplicit-fallthrough: YES
Compiler for C supports arguments -Woverflow: YES
Compiler for C supports arguments -Wparentheses: YES
Compiler for C supports arguments -Wpointer-arith: YES
Compiler for C supports arguments -Wshadow: YES
Compiler for C supports arguments -Wundef: YES
Compiler for C supports arguments -Wvla: YES
Compiler for C supports arguments -Wno-cast-function-type: YES
Compiler for C supports arguments -Wno-format-zero-length: YES
Compiler for C supports arguments -Wno-missing-field-initializers: YES
Compiler for C supports arguments -Wno-sign-compare: YES
Compiler for C supports arguments -Wno-switch: YES
Compiler for C supports arguments -Wno-unused-parameter: YES
Compiler for C supports arguments -fno-math-errno: YES
Compiler for C supports arguments -fno-signed-zeros: YES
Compiler for C supports arguments -fno-trapping-math: YES
Compiler for C supports arguments -Wmissing-prototypes: YES
Compiler for C supports arguments -Wstrict-prototypes: YES
Compiler for C supports arguments -Werror=implicit-function-declaration: YES
Compiler for C supports arguments -Wno-pointer-sign: YES
Compiler for C supports arguments -Wformat -Werror=format-security: YES
Compiler for C supports link arguments -Wl,--nxcompat,--no-seh,--dynamicbase: NO
Compiler for C supports link arguments -Wl,-z,noexecstack: NO
Run-time dependency dl found: YES
Library atomic found: NO
Compiler for C supports link arguments -rdynamic: YES
Run-time dependency threads found: YES
Header "pthread.h" has symbol "pthread_condattr_setclock" with dependency threads: NO
Run-time dependency appleframeworks found: YES (Cocoa, IOKit, QuartzCore)
Checking for function "fork" : YES
Checking for function "ppoll" : NO
Checking for function "memrchr" : NO
Library windowsapp skipped: feature uwp disabled
Checking for function "glob" : YES
Header "sys/vt.h" has symbol "VT_GETMODE" : NO
Header "sys/consio.h" has symbol "VT_GETMODE" : NO
Header "dev/wscons/wsdisplay_usl_io.h" has symbol "VT_GETMODE" : NO
Checking for function "fstatfs" : YES
Checking for function "fstatfs" : NO
Compiler for C supports function attribute vector_size: YES
Program /nix/var/nix/builds/nix-54319-1541558534/source/TOOLS/docutils-wrapper.py found: YES (/nix/var/nix/builds/nix-54319-1541558534/source/TOOLS/docutils-wrapper.py)
Program /nix/var/nix/builds/nix-54319-1541558534/source/TOOLS/file2string.py found: YES (/nix/var/nix/builds/nix-54319-1541558534/source/TOOLS/file2string.py)
Program /nix/var/nix/builds/nix-54319-1541558534/source/TOOLS/matroska.py found: YES (/nix/var/nix/builds/nix-54319-1541558534/source/TOOLS/matroska.py)
Program /nix/var/nix/builds/nix-54319-1541558534/source/TOOLS/gen-mpv-desktop.py found: YES (/nix/var/nix/builds/nix-54319-1541558534/source/TOOLS/gen-mpv-desktop.py)
Program git found: NO
Dependency libcdio skipped: feature cdda disabled
Dependency libcdio_paranoia skipped: feature cdda disabled
Has header "linux/dvb/frontend.h" skipped: feature dvbin disabled
Run-time dependency dvdnav found: YES 6.1.1
Run-time dependency iconv found: YES
Run-time dependency mujs found: YES 1.3.6
Run-time dependency lcms2 found: YES 2.17
Run-time dependency libarchive found: YES 3.8.6
Run-time dependency libavdevice found: YES 62.1.100
Run-time dependency libbluray found: YES 1.3.4
Library m found: YES
Library rt found: NO
Run-time dependency lua found: YES 5.2.4
Run-time dependency rubberband found: YES 4.0.0
sdl2-config found: NO
Did not find CMake 'cmake'
Found CMake: NO
Run-time dependency sdl2 found: NO (tried pkgconfig, config-tool, framework and cmake)
Run-time dependency uchardet found: YES 0.0.8
Run-time dependency vapoursynth found: NO (tried pkgconfig, framework and cmake)
Run-time dependency vapoursynth-script found: NO (tried pkgconfig, framework and cmake)
Run-time dependency xfixes found: NO (tried pkgconfig, framework and cmake)
Run-time dependency x11 found: YES 1.8.12
Run-time dependency zimg found: YES 3.0.6
Run-time dependency zlib found: YES 1.3.2
Run-time dependency alsa found: NO (tried pkgconfig, framework and cmake)
Run-time dependency appleframeworks found: YES (Foundation, AudioToolbox)
Header "AudioToolbox/AudioToolbox.h" has symbol "kAudioUnitSubType_RemoteIO" : NO
Run-time dependency appleframeworks found: YES (CoreMedia, AVFoundation)
Run-time dependency appleframeworks found: YES (CoreFoundation, CoreAudio, AudioUnit, AudioToolbox)
Run-time dependency jack found: NO (tried pkgconfig, framework and cmake)
Run-time dependency openal found: YES 1.24.3
Header "aaudio/AAudio.h" has symbol "AAudioStream" skipped: feature aaudio disabled
Library OpenSLES found: NO
Header "sys/soundcard.h" has symbol "SNDCTL_DSP_HALT" : NO
Run-time dependency libpipewire-0.3 found: NO (tried pkgconfig, framework and cmake)
Run-time dependency libpulse found: NO (tried pkgconfig, framework and cmake)
Run-time dependency sndio found: NO (tried pkgconfig, framework and cmake)
Header "audioclient.h" has symbol "IAudioClient" skipped: feature wasapi disabled
Run-time dependency caca found: YES 0.99.beta20
Has header "d3d9.h" skipped: feature direct3d disabled
Run-time dependency libdrm found: NO (tried pkgconfig, framework and cmake)
Run-time dependency libdisplay-info found: NO (tried pkgconfig, framework and cmake)
Dependency gbm skipped: feature gbm disabled
Run-time dependency libjpeg found: NO (tried pkgconfig, framework and cmake)
Dependency shaderc skipped: feature shaderc disabled
Run-time dependency libsixel found: NO (tried pkgconfig, framework and cmake)
Checking for function "shm_open" : YES
Dependency spirv-cross-c-shared skipped: feature spirv-cross disabled
Run-time dependency wayland-client found: NO (tried pkgconfig, framework and cmake)
Run-time dependency wayland-cursor found: NO (tried pkgconfig, framework and cmake)
Run-time dependency wayland-protocols found: NO (tried pkgconfig, framework and cmake)
Run-time dependency xkbcommon found: NO (tried pkgconfig, framework and cmake)
Run-time dependency wayland-client found: NO (tried pkgconfig, framework and cmake)
Has header "linux/input-event-codes.h" with dependency wayland-client: NO
Program wayland-scanner found: NO
Dependency x11 found: YES 1.8.12 (cached)
Run-time dependency xscrnsaver found: NO (tried pkgconfig, framework and cmake)
Run-time dependency xext found: NO (tried pkgconfig, framework and cmake)
Run-time dependency xpresent found: NO (tried pkgconfig, framework and cmake)
Run-time dependency xrandr found: NO (tried pkgconfig, framework and cmake)
Dependency xv skipped: feature xv disabled
Run-time dependency appleframeworks found: YES (OpenGL)
Library EGL skipped: feature egl-angle-lib disabled
Run-time dependency egl found: NO (tried pkgconfig, framework and cmake)
Library EGL skipped: feature egl-android disabled
Dependency wayland-egl skipped: feature egl-wayland disabled
Run-time dependency vulkan found: YES 1.4.328
Header "vulkan/vulkan_core.h" has symbol "VK_VERSION_1_3" with dependency vulkan: YES
Checking for function "vkCreateDisplayPlaneSurfaceKHR" with dependency vulkan: YES
Run-time dependency ffnvcodec found: NO (tried pkgconfig, framework and cmake)
Header "OpenGLES/ES3/glext.h" has symbol "GL_RGB32F" : NO
Run-time dependency libva found: NO (tried pkgconfig, framework and cmake)
Dependency libva-drm skipped: feature vaapi-drm disabled
Dependency libva-wayland skipped: feature vaapi-wayland disabled
Dependency libva-x11 skipped: feature vaapi-x11 disabled
Dependency libva-win32 skipped: feature vaapi-win32 disabled
Dependency vdpau skipped: feature vdpau disabled
Run-time dependency appleframeworks found: YES (CoreVideo)
Program /nix/var/nix/builds/nix-54319-1541558534/source/TOOLS/macos-sdk-version.py found: YES (/nix/var/nix/builds/nix-54319-1541558534/source/TOOLS/macos-sdk-version.py)
Message: Detected macOS sdk path: /nix/store/b79f09y3ikb07zw8f6l9iws63bgigpgw-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk
Message: Detected macOS SDK: 14.4
Objective-C compiler for the host machine: clang (clang 21.1.7)
Objective-C linker for the host machine: clang ld64 954.16
Program xcrun found: YES (/nix/store/7p0wzsn735z1wy4ibvdf4wa8j4m8hvc0-xcbuild-0.1.1-unstable-2019-11-20-xcrun/bin/xcrun)
Program /nix/store/mzx48w55n50hc0w173a5z1nyzdg9y71a-swift-wrapper-5.10.1/bin/swiftc found: YES (/nix/store/mzx48w55n50hc0w173a5z1nyzdg9y71a-swift-wrapper-5.10.1/bin/swiftc)
Message: Detected Swift version: 5.10.1
Has header "AppKit/NSTouchBar.h" : YES
Program /nix/var/nix/builds/nix-54319-1541558534/source/TOOLS/macos-swift-lib-directory.py found: YES (/nix/var/nix/builds/nix-54319-1541558534/source/TOOLS/macos-swift-lib-directory.py)
Message: Detected Swift library directory: /nix/store/3y322ka7bccpcnqcbrq8saywa48c1pnj-swift-5.10.1-lib/lib/swift/macosx
Program rst2man found: YES (/nix/store/4vw4d9pcd88yg8lcdgrz7lbgwggy8x52-python3.13-docutils-0.21.2/bin/rst2man)
Program rst2html rst2html.py skipped: feature html-build disabled
Program rst2pdf skipped: feature pdf-build disabled
Configuring config.h using configuration
Message: List of enabled features: avfoundation bsd-fstatfs build-date caca cocoa coreaudio cplugins darwin dvdnav ffmpeg gl gl-cocoa glob glob-posix gpl iconv javascript lcms2 libarchive libass libavdevice libbluray libdl libplacebo lua mac-thread-name macos-10-15-4-features macos-11-3-features macos-11-features macos-12-features macos-cocoa-cb macos-media-player macos-touchbar openal posix posix-shm rubberband rubberband-3 swift uchardet vector videotoolbox-gl videotoolbox-pl vk-khr-display vulkan zimg zimg-st428 zlib
Fetching value of define "MPV_CLIENT_API_VERSION" : (((2) << 16) | (5) | 0UL)
Compiler for C supports link arguments -Wl,-Bsymbolic: NO
Program /nix/var/nix/builds/nix-54319-1541558534/source/TOOLS/osxbundle.py found: YES (/nix/var/nix/builds/nix-54319-1541558534/source/TOOLS/osxbundle.py)
Build targets in project: 31

mpv 0.41.0

    cocoa          : YES
    d3d11          : NO
    drm            : NO
    javascript     : YES
    libmpv         : YES
    lua            : YES
    opengl         : YES
    vulkan         : YES
    wayland        : NO
    x11            : NO

  User defined options
    auto_features  : auto
    bindir         : /nix/store/v1n29hyqy34kbcjx85mi1az28qbhrzd1-mpv-0.41.0/bin
    buildtype      : plain
    cdda           : disabled
    default_library: shared
    dvbin          : disabled
    dvdnav         : enabled
    includedir     : /nix/store/s3789dr061gcsqd5576y0hdjy13n0ld0-mpv-0.41.0-dev/include
    infodir        : /nix/store/v1n29hyqy34kbcjx85mi1az28qbhrzd1-mpv-0.41.0/share/info
    libdir         : /nix/store/v1n29hyqy34kbcjx85mi1az28qbhrzd1-mpv-0.41.0/lib
    libexecdir     : /nix/store/v1n29hyqy34kbcjx85mi1az28qbhrzd1-mpv-0.41.0/libexec
    libmpv         : true
    localedir      : /nix/store/v1n29hyqy34kbcjx85mi1az28qbhrzd1-mpv-0.41.0/share/locale
    mandir         : /nix/store/dgfnx23vx94midshcdi7a98nws5nsp6r-mpv-0.41.0-man/share/man
    manpage-build  : enabled
    openal         : enabled
    prefix         : /nix/store/v1n29hyqy34kbcjx85mi1az28qbhrzd1-mpv-0.41.0
    sbindir        : /nix/store/v1n29hyqy34kbcjx85mi1az28qbhrzd1-mpv-0.41.0/sbin
    sdl2-audio     : disabled
    sdl2-gamepad   : disabled
    sdl2-video     : disabled
    wrap_mode      : nodownload

Found ninja-1.13.1 at /nix/store/gnhd5rr6qzw47lji7jmijqmkk3jy881v-ninja-1.13.1/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j16
[1/261] Generating common/version.h with a custom command (wrapped by meson because command contains newlines, because command is too long)
[2/261] Generating ebml_defs.inc with a custom command
[3/261] Generating ebml_types.h with a custom command
[4/261] Generating etc/builtin.conf with a custom command
[5/261] Generating etc/mpv-icon-8bit-16x16.png with a custom command
[6/261] Generating etc/mpv-icon-8bit-32x32.png with a custom command
[7/261] Generating etc/mpv-icon-8bit-64x64.png with a custom command
[8/261] Generating etc/mpv-icon-8bit-128x128.png with a custom command
[9/261] Generating etc/input.conf with a custom command
[10/261] Generating player/javascript/defaults.js with a custom command
[11/261] Generating player/lua/defaults.lua with a custom command
[12/261] Generating player/lua/assdraw.lua with a custom command
[13/261] Generating player/lua/options.lua with a custom command
[14/261] Generating player/lua/osc.lua with a custom command
[15/261] Generating player/lua/ytdl_hook.lua with a custom command
[16/261] Generating player/lua/stats.lua with a custom command
[17/261] Generating player/lua/console.lua with a custom command
[18/261] Generating player/lua/auto_profiles.lua with a custom command
[19/261] Generating player/lua/input.lua with a custom command
[20/261] Generating player/lua/fzy.lua with a custom command
[21/261] Generating player/lua/select.lua with a custom command
[22/261] Generating player/lua/positioning.lua with a custom command
[23/261] Generating player/lua/commands.lua with a custom command
[24/261] Generating player/lua/context_menu.lua with a custom command
[25/261] Generating sub/osd_font.otf with a custom command
[26/261] Generating TOOLS/osxbundle/osxbundle with a custom command
[27/261] Compiling C object mpv.p/osdep_main-fn-mac.c.o
[28/261] Generating manpages with a custom command
[29/261] Generating osdep/mac/swift_targets with a custom command
../video/out/mac/gl_layer.swift:70:16: warning: 'CAOpenGLLayer' was deprecated in macOS 10.14: OpenGL is deprecated
class GLLayer: CAOpenGLLayer {
               ^
../osdep/mac/app_hub.swift:110:17: warning: variable 'path' was never mutated; consider changing to 'let' constant
            var path = $0.absoluteString
            ~~~ ^
            let
../video/out/mac/title_bar.swift:37:29: warning: 'light' was deprecated in macOS 10.14: Use a semantic material instead.  To force the appearance of a view hierarchy, set the `appearance` property to an appropriate NSAppearance value.
            if material == .light || material == .dark || material == .mediumLight || material == .ultraDark {
                            ^
../video/out/mac/title_bar.swift:37:51: warning: 'dark' was deprecated in macOS 10.14: Use a semantic material instead.  To force the appearance of a view hierarchy, set the `appearance` property to an appropriate NSAppearance value.
            if material == .light || material == .dark || material == .mediumLight || material == .ultraDark {
                                                  ^
../video/out/mac/title_bar.swift:37:72: warning: 'mediumLight' was deprecated in macOS 10.14: Use a semantic material instead.  To force the appearance of a view hierarchy, set the `appearance` property to an appropriate NSAppearance value.
            if material == .light || material == .dark || material == .mediumLight || material == .ultraDark {
                                                                       ^
../video/out/mac/title_bar.swift:37:100: warning: 'ultraDark' was deprecated in macOS 10.14: Use a semantic material instead.  To force the appearance of a view hierarchy, set the `appearance` property to an appropriate NSAppearance value.
            if material == .light || material == .dark || material == .mediumLight || material == .ultraDark {
                                                                                                   ^
../video/out/mac/title_bar.swift:130:40: warning: 'dark' was deprecated in macOS 10.14: Use a semantic material instead.  To force the appearance of a view hierarchy, set the `appearance` property to an appropriate NSAppearance value.
            case MAC_MAT_DARK: return .dark
                                       ^
../video/out/mac/title_bar.swift:131:41: warning: 'light' was deprecated in macOS 10.14: Use a semantic material instead.  To force the appearance of a view hierarchy, set the `appearance` property to an appropriate NSAppearance value.
            case MAC_MAT_LIGHT: return .light
                                        ^
../video/out/mac/title_bar.swift:132:48: warning: 'mediumLight' was deprecated in macOS 10.14: Use a semantic material instead.  To force the appearance of a view hierarchy, set the `appearance` property to an appropriate NSAppearance value.
            case MAC_MAT_MEDIUM_LIGHT: return .mediumLight
                                               ^
../video/out/mac/title_bar.swift:133:46: warning: 'ultraDark' was deprecated in macOS 10.14: Use a semantic material instead.  To force the appearance of a view hierarchy, set the `appearance` property to an appropriate NSAppearance value.
            case MAC_MAT_ULTRA_DARK: return .ultraDark
                                             ^
../video/out/mac/view.swift:35:9: warning: 'wantsBestResolutionOpenGLSurface' was deprecated in macOS 10.14: Use NSOpenGLView instead.
        wantsBestResolutionOpenGLSurface = true
        ^
../video/out/mac/view.swift:36:9: warning: 'wantsExtendedDynamicRangeOpenGLSurface' was deprecated in macOS 10.14: Use NSOpenGLView instead.
        wantsExtendedDynamicRangeOpenGLSurface = true
        ^
../osdep/mac/libmpv_helper.swift:109:13: warning: 'glGetIntegerv' was deprecated in macOS 10.14: OpenGL API deprecated. (Define GL_SILENCE_DEPRECATION to silence these warnings)
            glGetIntegerv(GLenum(GL_DRAW_FRAMEBUFFER_BINDING), &i)
            ^
../osdep/mac/libmpv_helper.swift:130:13: warning: 'glClearColor' was deprecated in macOS 10.14: OpenGL API deprecated. (Define GL_SILENCE_DEPRECATION to silence these warnings)
            glClearColor(0, 0, 0, 1)
            ^
../osdep/mac/libmpv_helper.swift:131:13: warning: 'glClear' was deprecated in macOS 10.14: OpenGL API deprecated. (Define GL_SILENCE_DEPRECATION to silence these warnings)
            glClear(GLbitfield(GL_COLOR_BUFFER_BIT))
            ^
../osdep/mac/libmpv_helper.swift:134:20: warning: 'CGLFlushDrawable' was deprecated in macOS 10.14: OpenGL API deprecated. (Define GL_SILENCE_DEPRECATION to silence these warnings)
        if !skip { CGLFlushDrawable(ctx) }
                   ^
../video/out/mac/gl_layer.swift:70:16: warning: 'CAOpenGLLayer' was deprecated in macOS 10.14: OpenGL is deprecated
class GLLayer: CAOpenGLLayer {
               ^
../video/out/mac/gl_layer.swift:115:9: warning: 'CGLSetParameter' was deprecated in macOS 10.14: OpenGL API deprecated. (Define GL_SILENCE_DEPRECATION to silence these warnings)
        CGLSetParameter(cglContext, kCGLCPSwapInterval, &i)
        ^
../video/out/mac/gl_layer.swift:176:9: warning: 'glGetIntegerv' was deprecated in macOS 10.14: OpenGL API deprecated. (Define GL_SILENCE_DEPRECATION to silence these warnings)
        glGetIntegerv(GLenum(GL_VIEWPORT), &dims)
        ^
../video/out/mac/gl_layer.swift:188:13: warning: 'NSDisableScreenUpdates()' was deprecated in macOS 10.11: As of 10.11 it is not generally necessary to take explicit action to achieve visual atomicity. +[NSAnimationContext runAnimationGroup:] and other similar methods can be used when a stronger than normal need for visual atomicity is required. The NSAnimationContext methods do not suffer from the same performance problems as NSDisableScreenUpdates.
            NSDisableScreenUpdates()
            ^
../video/out/mac/gl_layer.swift:195:13: warning: 'NSEnableScreenUpdates()' was deprecated in macOS 10.11: As of 10.11 it is not generally necessary to take explicit action to achieve visual atomicity. +[NSAnimationContext runAnimationGroup:] and other similar methods can be used when a stronger than normal need for visual atomicity is required. The NSAnimationContext methods do not suffer from the same performance problems as NSEnableScreenUpdates.
            NSEnableScreenUpdates()
            ^
../video/out/mac/gl_layer.swift:291:23: warning: 'CGLChoosePixelFormat' was deprecated in macOS 10.14: OpenGL API deprecated. (Define GL_SILENCE_DEPRECATION to silence these warnings)
                err = CGLChoosePixelFormat(format, &pix, &npix)
                      ^
../video/out/mac/gl_layer.swift:307:36: warning: 'CGLErrorString' was deprecated in macOS 10.14: OpenGL API deprecated. (Define GL_SILENCE_DEPRECATION to silence these warnings)
        let errS = String(cString: CGLErrorString(err))
                                   ^
../video/out/mac/gl_layer.swift:320:21: warning: 'CGLCreateContext' was deprecated in macOS 10.14: OpenGL API deprecated. (Define GL_SILENCE_DEPRECATION to silence these warnings)
        let error = CGLCreateContext(pixelFormat, nil, &context)
                    ^
../video/out/mac/gl_layer.swift:323:40: warning: 'CGLErrorString' was deprecated in macOS 10.14: OpenGL API deprecated. (Define GL_SILENCE_DEPRECATION to silence these warnings)
            let errS = String(cString: CGLErrorString(error))
                                       ^
[30/261] Compiling C object libmpv.2.dylib.p/audio_chmap_avchannel.c.o
[31/261] Compiling C object libmpv.2.dylib.p/audio_fmt-conversion.c.o
[32/261] Compiling C object libmpv.2.dylib.p/audio_filter_af_drop.c.o
[33/261] Compiling C object libmpv.2.dylib.p/audio_filter_af_format.c.o
[34/261] Compiling C object libmpv.2.dylib.p/audio_chmap_sel.c.o
[35/261] Compiling C object libmpv.2.dylib.p/audio_decode_ad_lavc.c.o
[36/261] Compiling C object libmpv.2.dylib.p/audio_decode_ad_spdif.c.o
[37/261] Compiling C object libmpv.2.dylib.p/audio_filter_af_scaletempo2.c.o
[38/261] Compiling C object libmpv.2.dylib.p/audio_format.c.o
[39/261] Compiling C object libmpv.2.dylib.p/audio_aframe.c.o
[40/261] Compiling C object libmpv.2.dylib.p/audio_filter_af_lavcac3enc.c.o
[41/261] Compiling C object libmpv.2.dylib.p/audio_filter_af_scaletempo.c.o
[42/261] Compiling C object libmpv.2.dylib.p/audio_out_ao_lavc.c.o
[43/261] Compiling C object libmpv.2.dylib.p/audio_out_ao.c.o
[44/261] Compiling C object libmpv.2.dylib.p/audio_chmap.c.o
[45/261] Compiling C object libmpv.2.dylib.p/audio_out_ao_null.c.o
[46/261] Compiling C object libmpv.2.dylib.p/common_codecs.c.o
[47/261] Compiling C object libmpv.2.dylib.p/audio_out_ao_pcm.c.o
[48/261] Compiling C object libmpv.2.dylib.p/common_av_log.c.o
[49/261] Compiling C object libmpv.2.dylib.p/common_version.c.o
[50/261] Compiling C object libmpv.2.dylib.p/common_stats.c.o
[51/261] Compiling C object libmpv.2.dylib.p/audio_filter_af_scaletempo2_internals.c.o
[52/261] Compiling C object libmpv.2.dylib.p/common_av_common.c.o
[53/261] Compiling C object libmpv.2.dylib.p/common_common.c.o
[54/261] Compiling C object libmpv.2.dylib.p/common_recorder.c.o
[55/261] Compiling C object libmpv.2.dylib.p/common_tags.c.o
[56/261] Compiling C object libmpv.2.dylib.p/audio_out_buffer.c.o
[57/261] Compiling C object libmpv.2.dylib.p/demux_codec_tags.c.o
[58/261] Compiling C object libmpv.2.dylib.p/common_encode_lavc.c.o
[59/261] Compiling C object libmpv.2.dylib.p/common_playlist.c.o
[60/261] Compiling C object libmpv.2.dylib.p/common_msg.c.o
[61/261] Compiling C object libmpv.2.dylib.p/demux_cue.c.o
[62/261] Compiling C object libmpv.2.dylib.p/demux_cache.c.o
[63/261] Compiling C object libmpv.2.dylib.p/demux_demux_cue.c.o
[64/261] Compiling C object libmpv.2.dylib.p/demux_demux_disc.c.o
[65/261] Compiling C object libmpv.2.dylib.p/demux_demux_mf.c.o
[66/261] Compiling C object libmpv.2.dylib.p/demux_demux_mpv.c.o
[67/261] Compiling C object libmpv.2.dylib.p/demux_demux_null.c.o
[68/261] Compiling C object libmpv.2.dylib.p/demux_demux_edl.c.o
[69/261] Compiling C object libmpv.2.dylib.p/demux_demux_raw.c.o
[70/261] Compiling C object libmpv.2.dylib.p/demux_packet.c.o
[71/261] Compiling C object libmpv.2.dylib.p/demux_demux_mkv_timeline.c.o
[72/261] Compiling C object libmpv.2.dylib.p/demux_packet_pool.c.o
[73/261] Compiling C object libmpv.2.dylib.p/demux_demux_lavf.c.o
[74/261] Compiling C object libmpv.2.dylib.p/demux_ebml.c.o
[75/261] Compiling C object libmpv.2.dylib.p/demux_demux_timeline.c.o
[76/261] Compiling C object libmpv.2.dylib.p/demux_timeline.c.o
[77/261] Compiling C object libmpv.2.dylib.p/demux_demux_playlist.c.o
[78/261] Compiling C object libmpv.2.dylib.p/filters_f_async_queue.c.o
[79/261] Compiling C object libmpv.2.dylib.p/filters_f_autoconvert.c.o
[80/261] Compiling C object libmpv.2.dylib.p/filters_f_auto_filters.c.o
[81/261] Compiling C object libmpv.2.dylib.p/filters_f_demux_in.c.o
[82/261] Compiling C object libmpv.2.dylib.p/filters_f_swscale.c.o
[83/261] Compiling C object libmpv.2.dylib.p/filters_f_hwtransfer.c.o
[84/261] Compiling C object libmpv.2.dylib.p/filters_f_utils.c.o
[85/261] Compiling C object libmpv.2.dylib.p/filters_f_decoder_wrapper.c.o
[86/261] Compiling C object libmpv.2.dylib.p/filters_frame.c.o
[87/261] Compiling C object libmpv.2.dylib.p/filters_user_filters.c.o
[88/261] Compiling C object libmpv.2.dylib.p/filters_f_output_chain.c.o
[89/261] Compiling C object libmpv.2.dylib.p/filters_f_swresample.c.o
[90/261] Compiling C object libmpv.2.dylib.p/input_event.c.o
[91/261] Compiling C object libmpv.2.dylib.p/filters_filter.c.o
[92/261] Compiling C object libmpv.2.dylib.p/demux_demux.c.o
[93/261] Compiling C object libmpv.2.dylib.p/input_ipc.c.o
[94/261] Compiling C object libmpv.2.dylib.p/input_cmd.c.o
[95/261] Compiling C object libmpv.2.dylib.p/filters_f_lavfi.c.o
[96/261] Compiling C object libmpv.2.dylib.p/input_keycodes.c.o
[97/261] Compiling C object libmpv.2.dylib.p/misc_charset_conv.c.o
[98/261] Compiling C object libmpv.2.dylib.p/misc_codepoint_width.c.o
[99/261] Compiling C object libmpv.2.dylib.p/misc_io_utils.c.o
[100/261] Compiling C object libmpv.2.dylib.p/misc_dispatch.c.o
[101/261] Compiling C object libmpv.2.dylib.p/misc_bstr.c.o
[102/261] Compiling C object libmpv.2.dylib.p/misc_natural_sort.c.o
[103/261] Compiling C object libmpv.2.dylib.p/misc_language.c.o
[104/261] Compiling C object libmpv.2.dylib.p/demux_demux_mkv.c.o
[105/261] Compiling C object libmpv.2.dylib.p/misc_json.c.o
[106/261] Compiling C object libmpv.2.dylib.p/misc_node.c.o
[107/261] Compiling C object libmpv.2.dylib.p/misc_path_utils.c.o
[108/261] Compiling C object libmpv.2.dylib.p/input_input.c.o
[109/261] Compiling C object libmpv.2.dylib.p/misc_random.c.o
[110/261] Compiling C object libmpv.2.dylib.p/misc_rendezvous.c.o
[111/261] Compiling C object libmpv.2.dylib.p/misc_thread_pool.c.o
[112/261] Compiling C object libmpv.2.dylib.p/misc_thread_tools.c.o
[113/261] Compiling C object libmpv.2.dylib.p/options_options.c.o
[114/261] Compiling C object libmpv.2.dylib.p/options_parse_commandline.c.o
[115/261] Compiling C object libmpv.2.dylib.p/options_parse_configfile.c.o
[116/261] Compiling C object libmpv.2.dylib.p/options_m_config_core.c.o
[117/261] Compiling C object libmpv.2.dylib.p/options_m_property.c.o
[118/261] Compiling C object libmpv.2.dylib.p/options_path.c.o
[119/261] Compiling C object libmpv.2.dylib.p/options_m_config_frontend.c.o
[120/261] Compiling C object libmpv.2.dylib.p/player_audio.c.o
[121/261] Compiling C object libmpv.2.dylib.p/player_external_files.c.o
[122/261] Compiling C object libmpv.2.dylib.p/player_configfiles.c.o
[123/261] Compiling C object libmpv.2.dylib.p/player_main.c.o
[124/261] Compiling C object libmpv.2.dylib.p/player_misc.c.o
[125/261] Compiling C object libmpv.2.dylib.p/player_osd.c.o
[126/261] Compiling C object libmpv.2.dylib.p/player_sub.c.o
[127/261] Compiling C object libmpv.2.dylib.p/player_client.c.o
[128/261] Compiling C object libmpv.2.dylib.p/player_screenshot.c.o
[129/261] Compiling C object libmpv.2.dylib.p/player_scripting.c.o
[130/261] Compiling C object libmpv.2.dylib.p/player_clipboard_clipboard.c.o
[131/261] Compiling C object libmpv.2.dylib.p/player_clipboard_clipboard-vo.c.o
[132/261] Compiling C object libmpv.2.dylib.p/player_playloop.c.o
[133/261] Compiling C object libmpv.2.dylib.p/stream_cookies.c.o
[134/261] Compiling C object libmpv.2.dylib.p/player_video.c.o
[135/261] Compiling C object libmpv.2.dylib.p/stream_stream_avdevice.c.o
[136/261] Compiling C object libmpv.2.dylib.p/player_loadfile.c.o
[137/261] Compiling C object libmpv.2.dylib.p/options_m_option.c.o
[138/261] Compiling C object libmpv.2.dylib.p/stream_stream.c.o
[139/261] Compiling C object libmpv.2.dylib.p/stream_stream_cb.c.o
[140/261] Compiling C object libmpv.2.dylib.p/stream_stream_edl.c.o
[141/261] Compiling C object libmpv.2.dylib.p/stream_stream_concat.c.o
[142/261] Compiling C object libmpv.2.dylib.p/stream_stream_file.c.o
[143/261] Compiling C object libmpv.2.dylib.p/stream_stream_memory.c.o
[144/261] Compiling C object libmpv.2.dylib.p/stream_stream_mf.c.o
[145/261] Compiling C object libmpv.2.dylib.p/stream_stream_null.c.o
[146/261] Compiling C object libmpv.2.dylib.p/stream_stream_mpv.c.o
[147/261] Compiling C object libmpv.2.dylib.p/stream_stream_lavf.c.o
[148/261] Compiling C object libmpv.2.dylib.p/stream_stream_slice.c.o
[149/261] Compiling C object libmpv.2.dylib.p/sub_img_convert.c.o
[150/261] Compiling C object libmpv.2.dylib.p/sub_ass_mp.c.o
[151/261] Compiling C object libmpv.2.dylib.p/sub_dec_sub.c.o
[152/261] Compiling C object libmpv.2.dylib.p/sub_lavc_conv.c.o
[153/261] Compiling C object libmpv.2.dylib.p/sub_osd.c.o
[154/261] Compiling C object libmpv.2.dylib.p/sub_filter_sdh.c.o
[155/261] Compiling C object libmpv.2.dylib.p/video_csputils.c.o
[156/261] Compiling C object libmpv.2.dylib.p/sub_osd_libass.c.o
[157/261] Compiling C object libmpv.2.dylib.p/video_filter_refqueue.c.o
[158/261] Compiling C object libmpv.2.dylib.p/sub_sd_lavc.c.o
[159/261] Compiling C object libmpv.2.dylib.p/video_filter_vf_sub.c.o
[160/261] Compiling C object libmpv.2.dylib.p/player_command.c.o
[161/261] Compiling C object libmpv.2.dylib.p/sub_draw_bmp.c.o
[162/261] Compiling C object libmpv.2.dylib.p/sub_sd_ass.c.o
[163/261] Compiling C object libmpv.2.dylib.p/video_fmt-conversion.c.o
[164/261] Compiling C object libmpv.2.dylib.p/video_image_loader.c.o
[165/261] Compiling C object libmpv.2.dylib.p/video_hwdec.c.o
[166/261] Compiling C object libmpv.2.dylib.p/video_decode_vd_lavc.c.o
[167/261] Compiling C object libmpv.2.dylib.p/video_filter_vf_format.c.o
[168/261] Compiling C object libmpv.2.dylib.p/video_out_aspect.c.o
[169/261] Compiling C object libmpv.2.dylib.p/video_out_bitmap_packer.c.o
[170/261] Compiling C object libmpv.2.dylib.p/video_mp_image_pool.c.o
[171/261] Compiling C object libmpv.2.dylib.p/video_out_dither.c.o
[172/261] Compiling C object libmpv.2.dylib.p/video_out_dr_helper.c.o
[173/261] Compiling C object libmpv.2.dylib.p/video_image_writer.c.o
[174/261] Compiling C object libmpv.2.dylib.p/video_out_filter_kernels.c.o
[175/261] Compiling C object libmpv.2.dylib.p/video_img_format.c.o
[176/261] Compiling C object libmpv.2.dylib.p/video_out_gpu_context.c.o
[177/261] Compiling C object libmpv.2.dylib.p/video_out_gpu_error_diffusion.c.o
[178/261] Compiling C object libmpv.2.dylib.p/video_out_gpu_hwdec.c.o
[179/261] Compiling C object libmpv.2.dylib.p/video_out_gpu_lcms.c.o
[180/261] Compiling C object libmpv.2.dylib.p/video_out_gpu_libmpv_gpu.c.o
[181/261] Compiling C object libmpv.2.dylib.p/video_out_gpu_osd.c.o
[182/261] Compiling C object libmpv.2.dylib.p/video_out_gpu_ra.c.o
[183/261] Compiling C object libmpv.2.dylib.p/video_out_gpu_spirv.c.o
[184/261] Compiling C object libmpv.2.dylib.p/video_out_gpu_utils.c.o
[185/261] Compiling C object libmpv.2.dylib.p/video_out_libmpv_sw.c.o
[186/261] Compiling C object libmpv.2.dylib.p/video_mp_image.c.o
[187/261] Compiling C object libmpv.2.dylib.p/video_out_gpu_user_shaders.c.o
[188/261] Compiling C object libmpv.2.dylib.p/video_out_vo_image.c.o
[189/261] Compiling C object libmpv.2.dylib.p/video_out_gpu_video_shaders.c.o
[190/261] Compiling C object libmpv.2.dylib.p/video_out_vo_gpu.c.o
[191/261] Compiling C object libmpv.2.dylib.p/video_out_vo_null.c.o
[192/261] Compiling C object libmpv.2.dylib.p/video_out_gpu_shader_cache.c.o
[193/261] Compiling C object libmpv.2.dylib.p/video_out_vo_libmpv.c.o
[194/261] Compiling C object libmpv.2.dylib.p/video_out_vo_lavc.c.o
[195/261] Compiling C object libmpv.2.dylib.p/video_out_win_state.c.o
[196/261] Compiling C object libmpv.2.dylib.p/video_out_vo.c.o
[197/261] Compiling C object libmpv.2.dylib.p/video_out_vo_tct.c.o
[198/261] Compiling C object libmpv.2.dylib.p/video_out_vo_kitty.c.o
[199/261] Compiling C object libmpv.2.dylib.p/osdep_io.c.o
[200/261] Compiling C object libmpv.2.dylib.p/osdep_subprocess.c.o
[201/261] Compiling C object libmpv.2.dylib.p/video_out_placebo_utils.c.o
[202/261] Compiling C object libmpv.2.dylib.p/osdep_timer.c.o
[203/261] Compiling C object libmpv.2.dylib.p/ta_ta_talloc.c.o
[204/261] Compiling C object libmpv.2.dylib.p/video_out_gpu_next_context.c.o
[205/261] Compiling C object libmpv.2.dylib.p/video_sws_utils.c.o
[206/261] Compiling C object libmpv.2.dylib.p/video_out_placebo_ra_pl.c.o
[207/261] Compiling C object libmpv.2.dylib.p/ta_ta.c.o
[208/261] Compiling C object libmpv.2.dylib.p/ta_ta_utils.c.o
[209/261] Compiling C object libmpv.2.dylib.p/osdep_threads-posix.c.o
[210/261] Compiling C object libmpv.2.dylib.p/osdep_language-mac.c.o
[211/261] Compiling C object libmpv.2.dylib.p/osdep_utils-mac.c.o
[212/261] Compiling C object libmpv.2.dylib.p/input_ipc-unix.c.o
[213/261] Compiling C object libmpv.2.dylib.p/osdep_subprocess-posix.c.o
[214/261] Compiling C object libmpv.2.dylib.p/osdep_poll_wrapper.c.o
[215/261] Compiling C object libmpv.2.dylib.p/video_repack.c.o
[216/261] Compiling C object libmpv.2.dylib.p/osdep_path-darwin.c.o
[217/261] Compiling C object libmpv.2.dylib.p/sub_filter_regex.c.o
[218/261] Compiling C object libmpv.2.dylib.p/osdep_als-voctrl.c.o
[219/261] Compiling C object libmpv.2.dylib.p/osdep_terminal-unix.c.o
[220/261] Compiling C object libmpv.2.dylib.p/osdep_timer-darwin.c.o
[221/261] Compiling C object libmpv.2.dylib.p/video_out_gpu_video.c.o
[222/261] Compiling C object libmpv.2.dylib.p/stream_stream_dvdnav.c.o
[223/261] Compiling C object libmpv.2.dylib.p/video_out_vo_gpu_next.c.o
[224/261] Compiling C object libmpv.2.dylib.p/demux_demux_libarchive.c.o
[225/261] Compiling C object libmpv.2.dylib.p/player_javascript.c.o
[226/261] Compiling C object libmpv.2.dylib.p/sub_filter_jsre.c.o
[227/261] Compiling C object libmpv.2.dylib.p/video_filter_vf_fingerprint.c.o
[228/261] Compiling C object libmpv.2.dylib.p/stream_stream_bluray.c.o
[229/261] Compiling C object libmpv.2.dylib.p/stream_stream_libarchive.c.o
[230/261] Compiling C object libmpv.2.dylib.p/audio_filter_af_rubberband.c.o
[231/261] Compiling C object libmpv.2.dylib.p/video_zimg.c.o
[232/261] Compiling Objective-C object libmpv.2.dylib.p/osdep_path-mac.m.o
[233/261] Compiling C object libmpv.2.dylib.p/audio_out_ao_coreaudio.c.o
[234/261] Compiling C object libmpv.2.dylib.p/audio_out_ao_openal.c.o
[235/261] Compiling C object libmpv.2.dylib.p/audio_out_ao_coreaudio_exclusive.c.o
[236/261] Compiling C object libmpv.2.dylib.p/audio_out_ao_coreaudio_properties.c.o
[237/261] Compiling C object libmpv.2.dylib.p/video_out_vo_caca.c.o
[238/261] Compiling C object libmpv.2.dylib.p/player_lua.c.o
[239/261] Compiling C object libmpv.2.dylib.p/video_out_opengl_common.c.o
[240/261] Compiling C object libmpv.2.dylib.p/video_out_opengl_formats.c.o
[241/261] Compiling C object libmpv.2.dylib.p/video_out_opengl_context.c.o
[242/261] Compiling C object libmpv.2.dylib.p/audio_out_ao_coreaudio_chmap.c.o
[243/261] Compiling C object libmpv.2.dylib.p/video_out_opengl_libmpv_gl.c.o
[244/261] Compiling C object libmpv.2.dylib.p/audio_out_ao_coreaudio_utils.c.o
[245/261] Compiling C object libmpv.2.dylib.p/video_out_opengl_utils.c.o
[246/261] Compiling Objective-C object libmpv.2.dylib.p/player_clipboard_clipboard-mac.m.o
In file included from ../player/clipboard/clipboard-mac.m:19:
./osdep/mac/swift.h:378:22: warning: 'CAOpenGLLayer' is deprecated: first deprecated in macOS 10.14 - OpenGL is deprecated [-Wdeprecated-declarations]
  378 | @interface GLLayer : CAOpenGLLayer
      |                      ^
/nix/store/b79f09y3ikb07zw8f6l9iws63bgigpgw-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAOpenGLLayer.h:19:12: note: 'CAOpenGLLayer' has been explicitly marked deprecated here
   19 | @interface CAOpenGLLayer : CALayer
      |            ^
1 warning generated.
[247/261] Compiling C object libmpv.2.dylib.p/video_out_vulkan_utils.c.o
[248/261] Compiling C object libmpv.2.dylib.p/video_filter_vf_gpu.c.o
[249/261] Compiling C object libmpv.2.dylib.p/video_out_hwdec_hwdec_vulkan.c.o
[250/261] Compiling Objective-C object libmpv.2.dylib.p/osdep_mac_app_bridge.m.o
In file included from ../osdep/mac/app_bridge.m:23:
./osdep/mac/swift.h:378:22: warning: 'CAOpenGLLayer' is deprecated: first deprecated in macOS 10.14 - OpenGL is deprecated [-Wdeprecated-declarations]
  378 | @interface GLLayer : CAOpenGLLayer
      |                      ^
/nix/store/b79f09y3ikb07zw8f6l9iws63bgigpgw-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAOpenGLLayer.h:19:12: note: 'CAOpenGLLayer' has been explicitly marked deprecated here
   19 | @interface CAOpenGLLayer : CALayer
      |            ^
1 warning generated.
[251/261] Compiling C object libmpv.2.dylib.p/video_out_opengl_ra_gl.c.o
[252/261] Compiling C object libmpv.2.dylib.p/video_out_vulkan_context.c.o
[253/261] Compiling C object libmpv.2.dylib.p/video_filter_vf_gpu_vulkan.c.o
[254/261] Compiling C object libmpv.2.dylib.p/video_out_vulkan_context_display.c.o
[255/261] Compiling C object libmpv.2.dylib.p/video_out_hwdec_hwdec_vt.c.o
[256/261] Compiling C object libmpv.2.dylib.p/video_out_hwdec_hwdec_mac_gl.c.o
[257/261] Compiling Objective-C object libmpv.2.dylib.p/audio_out_ao_avfoundation.m.o
[258/261] Compiling Objective-C object libmpv.2.dylib.p/video_out_hwdec_hwdec_vt_pl.m.o
[259/261] Compiling Objective-C object libmpv.2.dylib.p/video_out_vulkan_context_mac.m.o
In file included from ../video/out/vulkan/context_mac.m:21:
./osdep/mac/swift.h:378:22: warning: 'CAOpenGLLayer' is deprecated: first deprecated in macOS 10.14 - OpenGL is deprecated [-Wdeprecated-declarations]
  378 | @interface GLLayer : CAOpenGLLayer
      |                      ^
/nix/store/b79f09y3ikb07zw8f6l9iws63bgigpgw-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAOpenGLLayer.h:19:12: note: 'CAOpenGLLayer' has been explicitly marked deprecated here
   19 | @interface CAOpenGLLayer : CALayer
      |            ^
1 warning generated.
[260/261] Linking target libmpv.2.dylib
[261/261] Linking target mpv
/nix/var/nix/builds/nix-54319-1541558534/source /nix/var/nix/builds/nix-54319-1541558534/source/build
Creating macOS application bundle (version: 0.41.0)...
> copying bundle skeleton
> copying binary
> generating Info.plist
>> setting bundle category to video
> signing bundle with ad-hoc pseudo identity
libc++abi: terminating due to uncaught exception of type SigTool::NotAMachOFileException: std::exception
libc++abi: terminating due to uncaught exception of type SigTool::NotAMachOFileException: std::exception
libc++abi: terminating due to uncaught exception of type SigTool::NotAMachOFileException: std::exception
done.
/nix/var/nix/builds/nix-54319-1541558534/source/build
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
mesonInstallPhase flags: ''
Installing mpv.1 to /nix/store/dgfnx23vx94midshcdi7a98nws5nsp6r-mpv-0.41.0-man/share/man/man1
Installing libmpv.2.dylib to /nix/store/v1n29hyqy34kbcjx85mi1az28qbhrzd1-mpv-0.41.0/lib
Installing mpv to /nix/store/v1n29hyqy34kbcjx85mi1az28qbhrzd1-mpv-0.41.0/bin
Installing /nix/var/nix/builds/nix-54319-1541558534/source/include/mpv/client.h to /nix/store/s3789dr061gcsqd5576y0hdjy13n0ld0-mpv-0.41.0-dev/include/mpv
Installing /nix/var/nix/builds/nix-54319-1541558534/source/include/mpv/render.h to /nix/store/s3789dr061gcsqd5576y0hdjy13n0ld0-mpv-0.41.0-dev/include/mpv
Installing /nix/var/nix/builds/nix-54319-1541558534/source/include/mpv/render_gl.h to /nix/store/s3789dr061gcsqd5576y0hdjy13n0ld0-mpv-0.41.0-dev/include/mpv
Installing /nix/var/nix/builds/nix-54319-1541558534/source/include/mpv/stream_cb.h to /nix/store/s3789dr061gcsqd5576y0hdjy13n0ld0-mpv-0.41.0-dev/include/mpv
Installing /nix/var/nix/builds/nix-54319-1541558534/source/build/meson-private/mpv.pc to /nix/store/v1n29hyqy34kbcjx85mi1az28qbhrzd1-mpv-0.41.0/lib/pkgconfig
Installing /nix/var/nix/builds/nix-54319-1541558534/source/etc/mpv.conf to /nix/store/v1n29hyqy34kbcjx85mi1az28qbhrzd1-mpv-0.41.0/share/doc/mpv
Installing /nix/var/nix/builds/nix-54319-1541558534/source/etc/encoding-profiles.conf to /nix/store/v1n29hyqy34kbcjx85mi1az28qbhrzd1-mpv-0.41.0/share/doc/mpv
Installing /nix/var/nix/builds/nix-54319-1541558534/source/etc/input.conf to /nix/store/v1n29hyqy34kbcjx85mi1az28qbhrzd1-mpv-0.41.0/share/doc/mpv
Installing /nix/var/nix/builds/nix-54319-1541558534/source/etc/mplayer-input.conf to /nix/store/v1n29hyqy34kbcjx85mi1az28qbhrzd1-mpv-0.41.0/share/doc/mpv
Installing /nix/var/nix/builds/nix-54319-1541558534/source/etc/restore-old-bindings.conf to /nix/store/v1n29hyqy34kbcjx85mi1az28qbhrzd1-mpv-0.41.0/share/doc/mpv
Installing /nix/var/nix/builds/nix-54319-1541558534/source/etc/restore-osc-bindings.conf to /nix/store/v1n29hyqy34kbcjx85mi1az28qbhrzd1-mpv-0.41.0/share/doc/mpv
Installing /nix/var/nix/builds/nix-54319-1541558534/source/etc/mpv.bash-completion to /nix/store/v1n29hyqy34kbcjx85mi1az28qbhrzd1-mpv-0.41.0/share/bash-completion/completions
Installing /nix/var/nix/builds/nix-54319-1541558534/source/etc/_mpv.zsh to /nix/store/v1n29hyqy34kbcjx85mi1az28qbhrzd1-mpv-0.41.0/share/zsh/site-functions
Installing /nix/var/nix/builds/nix-54319-1541558534/source/etc/mpv.fish to /nix/store/v1n29hyqy34kbcjx85mi1az28qbhrzd1-mpv-0.41.0/share/fish/vendor_completions.d
Installing /nix/var/nix/builds/nix-54319-1541558534/source/etc/mpv.metainfo.xml to /nix/store/v1n29hyqy34kbcjx85mi1az28qbhrzd1-mpv-0.41.0/share/metainfo
Installing /nix/var/nix/builds/nix-54319-1541558534/source/etc/mpv-icon-8bit-16x16.png to /nix/store/v1n29hyqy34kbcjx85mi1az28qbhrzd1-mpv-0.41.0/share/icons/hicolor/16x16/apps
Installing /nix/var/nix/builds/nix-54319-1541558534/source/etc/mpv-icon-8bit-32x32.png to /nix/store/v1n29hyqy34kbcjx85mi1az28qbhrzd1-mpv-0.41.0/share/icons/hicolor/32x32/apps
Installing /nix/var/nix/builds/nix-54319-1541558534/source/etc/mpv-icon-8bit-64x64.png to /nix/store/v1n29hyqy34kbcjx85mi1az28qbhrzd1-mpv-0.41.0/share/icons/hicolor/64x64/apps
Installing /nix/var/nix/builds/nix-54319-1541558534/source/etc/mpv-icon-8bit-128x128.png to /nix/store/v1n29hyqy34kbcjx85mi1az28qbhrzd1-mpv-0.41.0/share/icons/hicolor/128x128/apps
Installing /nix/var/nix/builds/nix-54319-1541558534/source/etc/mpv-gradient.svg to /nix/store/v1n29hyqy34kbcjx85mi1az28qbhrzd1-mpv-0.41.0/share/icons/hicolor/scalable/apps
Installing /nix/var/nix/builds/nix-54319-1541558534/source/etc/mpv-symbolic.svg to /nix/store/v1n29hyqy34kbcjx85mi1az28qbhrzd1-mpv-0.41.0/share/icons/hicolor/symbolic/apps
Installing symlink pointing to libmpv.2.dylib to /nix/store/v1n29hyqy34kbcjx85mi1az28qbhrzd1-mpv-0.41.0/lib/libmpv.dylib
/nix/var/nix/builds/nix-54319-1541558534/source/TOOLS /nix/var/nix/builds/nix-54319-1541558534/source/build
/nix/var/nix/builds/nix-54319-1541558534/source/build
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
Moving /nix/store/v1n29hyqy34kbcjx85mi1az28qbhrzd1-mpv-0.41.0/share/doc to /nix/store/d5nzrllcjy4038zk03bwzdg45r2r7d37-mpv-0.41.0-doc/share/doc
Moving /nix/store/v1n29hyqy34kbcjx85mi1az28qbhrzd1-mpv-0.41.0/lib/pkgconfig to /nix/store/s3789dr061gcsqd5576y0hdjy13n0ld0-mpv-0.41.0-dev/lib/pkgconfig
Patching '/nix/store/s3789dr061gcsqd5576y0hdjy13n0ld0-mpv-0.41.0-dev/lib/pkgconfig/mpv.pc' includedir to output /nix/store/s3789dr061gcsqd5576y0hdjy13n0ld0-mpv-0.41.0-dev
checking for references to /nix/var/nix/builds/nix-54319-1541558534/ in /nix/store/v1n29hyqy34kbcjx85mi1az28qbhrzd1-mpv-0.41.0...
patching script interpreter paths in /nix/store/v1n29hyqy34kbcjx85mi1az28qbhrzd1-mpv-0.41.0
/nix/store/v1n29hyqy34kbcjx85mi1az28qbhrzd1-mpv-0.41.0/bin/umpv: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/h3l9h1vmbzvgs4x1ffl0pqbmzhlk89yl-python3-3.13.12/bin/python3"
/nix/store/v1n29hyqy34kbcjx85mi1az28qbhrzd1-mpv-0.41.0/bin/mpv_identify.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqyw7p8wq3pr9svqw10rnk0acg1ns0hf-bash-interactive-5.3p3/bin/sh"
stripping (with command strip and flags -S) in  /nix/store/v1n29hyqy34kbcjx85mi1az28qbhrzd1-mpv-0.41.0/lib /nix/store/v1n29hyqy34kbcjx85mi1az28qbhrzd1-mpv-0.41.0/bin /nix/store/v1n29hyqy34kbcjx85mi1az28qbhrzd1-mpv-0.41.0/Applications
checking for references to /nix/var/nix/builds/nix-54319-1541558534/ in /nix/store/s3789dr061gcsqd5576y0hdjy13n0ld0-mpv-0.41.0-dev...
patching script interpreter paths in /nix/store/s3789dr061gcsqd5576y0hdjy13n0ld0-mpv-0.41.0-dev
stripping (with command strip and flags -S) in  /nix/store/s3789dr061gcsqd5576y0hdjy13n0ld0-mpv-0.41.0-dev/lib
checking for references to /nix/var/nix/builds/nix-54319-1541558534/ in /nix/store/d5nzrllcjy4038zk03bwzdg45r2r7d37-mpv-0.41.0-doc...
patching script interpreter paths in /nix/store/d5nzrllcjy4038zk03bwzdg45r2r7d37-mpv-0.41.0-doc
checking for references to /nix/var/nix/builds/nix-54319-1541558534/ in /nix/store/dgfnx23vx94midshcdi7a98nws5nsp6r-mpv-0.41.0-man...
gzipping man pages under /nix/store/dgfnx23vx94midshcdi7a98nws5nsp6r-mpv-0.41.0-man/share/man/
patching script interpreter paths in /nix/store/dgfnx23vx94midshcdi7a98nws5nsp6r-mpv-0.41.0-man
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
Executing versionCheckPhase
Did not find version 0.41.0 in the output of the command /nix/store/v1n29hyqy34kbcjx85mi1az28qbhrzd1-mpv-0.41.0/bin/mpv --help

Did not find version 0.41.0 in the output of the command /nix/store/v1n29hyqy34kbcjx85mi1az28qbhrzd1-mpv-0.41.0/bin/mpv --version
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.4.0, macOS 26.4.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.4`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/0bmbb0b90pwz512l65ffk4f0sma5zajy-source`

### Notify maintainers

@fpletz @globin @SchweGELBin
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/510685
