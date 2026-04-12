From: "Lippiece" <Lippiece@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cataclysm-dda (cdda-experimental-2026-04-10-0513): segfault crash on execution
Date: Sun, 12 Apr 2026 16:54:54 +0000
Message-ID: <509311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509311
X-GitHub-Login: Lippiece
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The https://github.com/CleverRaven/Cataclysm-DDA/releases/tag/cdda-experimental-2026-04-10-0513 build of [cataclysm-dda](https://github.com/CleverRaven/Cataclysm-DDA) introduces crash on executing `cataclysm-tiles`. I don't know if it's related to upstream or NixOS because the issue is tied to specific release, so I'm reporting it in both.

### Steps to reproduce

1. Run https://github.com/CleverRaven/Cataclysm-DDA/releases/tag/cdda-experimental-2026-04-10-0513.
2. Crash.
3. Run previous build.
4. Game runs.

### Expected behaviour

Game should launch

### Screenshots

_No response_

### Relevant log output
```console
Catapult launcher wrote this log:

<details><summary>Catapult log</summary>
<p>


The program has crashed.
See the log file for a stack trace.
CRASH LOG FILE: /home/lippiece/.config/nixos/packages/catapult/dda/userdata/config/crash.log
VERSION: cdda-experimental-2026-04-10-0513 4efd95e-dirty
TYPE: Signal
MESSAGE: SIGSEGV: Segmentation fault
Error creating SDL message box: zenity reported error or failed to launch: 129
STACK TRACE:

    0x561,5ed,d3b,182    …/src/debug.cpp:1,042    bt_full
    0x561,5ed,d3b,182    …/src/debug.cpp:1,307    debug_write_backtrace
    0x561,5ed,d02,83e    …/src/crash.cpp:90    log_crash
    0x561,5ed,d02,4ae    …/src/crash.cpp:147    [unknown func]
    0x7ff,4dd,242,78f    [unknown src]:0    [unknown func]
    0x7ff,4dd,a83,c0e    [unknown src]:0    [unknown func]
    0x7ff,4dd,a73,f11    [unknown src]:0    [unknown func]
    0x561,5ee,e3e,9ba    …/src/sdl_wrappers.cpp:80    CreateTexture
    0x561,5ee,e4f,c8a    …/src/sdltiles.cpp:240    SetupRenderTarget
    0x561,5ee,e51,90e    …/src/sdltiles.cpp:372    WinCreate
    0x561,5ee,e51,90e    …/src/sdltiles.cpp:3,877    init_interface
    0x561,5ee,4b8,c86    …/src/main.cpp:769    main
    0x7ff,4dd,22b,284    [unknown src]:0    [unknown func]
    0x7ff,4dd,22b,337    [unknown src]:0    [unknown func]
    0x561,5ed,82d,104    [unknown src]:0    [unknown func]
    0xf,fff,fff,fff,fff,fff    [unknown src]:0    [unknown func]


</p>
</details> 

KDE provided this stacktrace:

<details><summary>KDE stacktrace</summary>
<p>


           PID: 131363 (cataclysm-tiles)
           UID: 1000 (lippiece)
           GID: 100 (users)
        Signal: 6 (ABRT)
     Timestamp: Sun 2026-04-12 18:48:01 EET (6s ago)
  Command Line: ./cataclysm-tiles --userdir /home/lippiece/.config/nixos/packages/catapult/dda/userdata
    Executable: /home/lippiece/.config/nixos/packages/catapult/dda/game1/cataclysm-tiles
 Control Group: /user.slice/user-1000.slice/user@1000.service/app.slice/tmux-spawn-bd55fc0c-f160-4e8b-ad66-dba9faafd00d.scope
          Unit: user@1000.service
     User Unit: tmux-spawn-bd55fc0c-f160-4e8b-ad66-dba9faafd00d.scope
         Slice: user-1000.slice
     Owner UID: 1000 (lippiece)
       Boot ID: c11aa45357174e7090048b796e33e2c1
    Machine ID: 6f3937cf52bf4ab58ec2ca1aa99f36f6
      Hostname: mothership
       Storage: /var/lib/systemd/coredump/core.cataclysm-tiles.1000.c11aa45357174e7090048b796e33e2c1.131363.1776012481000000.zst (present)
  Size on Disk: 8.5M
       Message: Process 131363 (cataclysm-tiles) of user 1000 dumped core.
                
                Module /nix/store/1fy4004v7q0xi6c5jrr7ld2dinh22vy7-libglvnd-1.7.0/lib/libEGL.so.1.1.0 without build-id.
                Module /nix/store/1fy4004v7q0xi6c5jrr7ld2dinh22vy7-libglvnd-1.7.0/lib/libGLESv1_CM.so.1.2.0 without build-id.
                Module /nix/store/1fy4004v7q0xi6c5jrr7ld2dinh22vy7-libglvnd-1.7.0/lib/libGL.so.1.7.0 without build-id.
                Module /nix/store/qi7spcan9lv78ag41bsmjrrhqrw496kq-libx11-1.8.13/lib/libX11.so.6.4.0 without build-id.
                Module /nix/store/yiwj0i2acsrbggh73nrb9iq6whbz4043-libxrandr-1.5.5/lib/libXrandr.so.2.2.0 without build-id.
                Module /nix/store/qwq97znps5chnmz6sgxbwkxijk013g63-libxi-1.8.2/lib/libXi.so.6.1.0 without build-id.
                Module /nix/store/9949ljg3jcxpsj5nk7chj6ldc8z70rid-libxinerama-1.1.6/lib/libXinerama.so.1.0.0 without build-id.
                Module /nix/store/hnnh7n24q1sn4rdwz1y19xhjxc0vlypi-libxcursor-1.2.3/lib/libXcursor.so.1.0.2 without build-id.
                Module /nix/store/k6jinrpyk622lcnj2k55yd7qn07vff3a-libxext-1.3.7/lib/libXext.so.6.4.0 without build-id.
                Module /nix/store/ab3753m6i7isgvzphlar0a8xb84gl96i-gcc-15.2.0-lib/lib/libstdc++.so.6.0.34 without build-id.
                Module /nix/store/hbnbbbx1n96v1waiiaid9fmg4li4i1kp-gcc-15.2.0-libgcc/lib/libgcc_s.so.1 without build-id.
                Module /nix/store/22w17fc7m0v6m26xmn70rbwkscndkyvr-libz-1.2.8.2025.03.07/lib/libz.so.1.2.8 without build-id.
                Module /nix/store/7k518zhin2mfg5hgmv0acml8zjfxg51h-SDL2_mixer-2.8.1/lib/libSDL2_mixer-2.0.so.0.800.1 without build-id.
                Module /nix/store/ldyiyphqy3imqjj3n6h6vvrb7amdj1fa-freetype-2.13.3/lib/libfreetype.so.6.20.2 without build-id.
                Module /nix/store/8az637s9c359ffqabgysla3zllavk3bc-SDL2_image-2.8.8/lib/libSDL2_image-2.0.so.0.800.8 without build-id.
                Module /nix/store/0h31prmd6vw2s6di3mhmgxf2ik7z00z4-SDL2_ttf-2.24.0/lib/libSDL2_ttf-2.0.so.0.2400.0 without build-id.
                Module libgbm.so.1 without build-id.
                Module libpciaccess.so.0 without build-id.
                Module libxml2.so.16 without build-id.
                Module libffi.so.8 without build-id.
                Module libdrm_intel.so.1 without build-id.
                Module libdrm_amdgpu.so.1 without build-id.
                Module libxshmfence.so.1 without build-id.
                Module libxcb-sync.so.1 without build-id.
                Module libxcb-randr.so.0 without build-id.
                Module libsensors.so.5 without build-id.
                Module libxcb-xfixes.so.0 without build-id.
                Module libxcb-present.so.0 without build-id.
                Module libxcb-dri3.so.0 without build-id.
                Module libexpat.so.1 without build-id.
                Module libxcb-shm.so.0 without build-id.
                Module libXxf86vm.so.1 without build-id.
                Module libX11-xcb.so.1 without build-id.
                Module libxcb-glx.so.0 without build-id.
                Module libdrm.so.2 without build-id.
                Module libGLdispatch.so.0 without build-id.
                Module libGLX.so.0 without build-id.
                Module libXfixes.so.3 without build-id.
                Module libXrender.so.1 without build-id.
                Module libXdmcp.so.6 without build-id.
                Module libXau.so.6 without build-id.
                Module libxcb.so.1 without build-id.
                Module libsamplerate.so.0 without build-id.
                Module libpulsecommon-17.0.so without build-id.
                Module libmp3lame.so.0 without build-id.
                Module libmpg123.so.0 without build-id.
                Module libvorbisenc.so.2 without build-id.
                Module libvorbis.so.0 without build-id.
                Module libFLAC.so.14 without build-id.
                Module libpcre2-8.so.0 without build-id.
                Module libopus.so.0 without build-id.
                Module libogg.so.0 without build-id.
                Module libjack.so.0 without build-id.
                Module libasound.so.2 without build-id.
                Module libpulse.so.0 without build-id.
                Module libpulse-simple.so.0 without build-id.
                Module libsndfile.so.1 without build-id.
                Module libgomp.so.1 without build-id.
                Module libsharpyuv.so.0 without build-id.
                Module libzstd.so.1 without build-id.
                Module liblzma.so.5 without build-id.
                Module libLerc.so.4 without build-id.
                Module libjpeg.so.62 without build-id.
                Module libdeflate.so.0 without build-id.
                Module libgraphite2.so.3 without build-id.
                Module libbrotlicommon.so.1 without build-id.
                Module libwavpack.so.1 without build-id.
                Module libopusfile.so.0 without build-id.
                Module libfluidsynth.so.3 without build-id.
                Module libxmp.so.4 without build-id.
                Module libgme.so.0 without build-id.
                Module libwebp.so.7 without build-id.
                Module libwebpdemux.so.2 without build-id.
                Module libtiff.so.6 without build-id.
                Module libharfbuzz.so.0 without build-id.
                Module libbrotlidec.so.1 without build-id.
                Module libpng16.so.16 without build-id.
                Module libbz2.so.1 without build-id.
                Stack trace of thread 131363:
                #0  0x00007f3506e9fdcc __pthread_kill_implementation (/nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/libc.so.6 + 0x9fdcc)
                #1  0x00007f3506e4265e raise (/nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/libc.so.6 + 0x4265e)
                #2  0x00007f3506e29350 abort (/nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/libc.so.6 + 0x29350)
                #3  0x000055cf0cf0b4c0 _ZL14signal_handleri (/home/lippiece/.config/nixos/packages/catapult/dda/game1/cataclysm-tiles + 0xb184c0)
                #4  0x00007f3506e42790 __restore_rt (/nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/libc.so.6 + 0x42790)
                #5  0x00007f3507883c0e n/a (libSDL2-2.0.so.0 + 0x83c0e)
                #6  0x00007f3507873f12 n/a (libSDL2-2.0.so.0 + 0x73f12)
                #7  0x000055cf0e0479bb CreateTexture (/home/lippiece/.config/nixos/packages/catapult/dda/game1/cataclysm-tiles + 0x1c549bb)
                #8  0x000055cf0e058c8b SetupRenderTarget (/home/lippiece/.config/nixos/packages/catapult/dda/game1/cataclysm-tiles + 0x1c65c8b)
                #9  0x000055cf0e05a90f WinCreate (/home/lippiece/.config/nixos/packages/catapult/dda/game1/cataclysm-tiles + 0x1c6790f)
                #10 0x000055cf0d6c1c87 main (/home/lippiece/.config/nixos/packages/catapult/dda/game1/cataclysm-tiles + 0x12cec87)
                #11 0x00007f3506e2b285 __libc_start_call_main (/nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/libc.so.6 + 0x2b285)
                #12 0x00007f3506e2b338 __libc_start_main@@GLIBC_2.34 (/nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/libc.so.6 + 0x2b338)
                #13 0x000055cf0ca36105 _start (/home/lippiece/.config/nixos/packages/catapult/dda/game1/cataclysm-tiles + 0x643105)
                
                Stack trace of thread 131365:
                #0  0x00007f3506ea6922 __syscall_cancel_arch (/nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/libc.so.6 + 0xa6922)
                #1  0x00007f3506e9a00c __internal_syscall_cancel (/nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/libc.so.6 + 0x9a00c)
                #2  0x00007f3506e9a78c __futex_abstimed_wait_common (/nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/libc.so.6 + 0x9a78c)
                #3  0x00007f3506e9d1ee pthread_cond_wait@@GLIBC_2.3.2 (/nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/libc.so.6 + 0x9d1ee)
                #4  0x00007ef500b3ec49 cnd_wait (libgallium-26.0.4.so + 0x73ec49)
                #5  0x00007ef500af261c util_queue_thread_func (libgallium-26.0.4.so + 0x6f261c)
                #6  0x00007ef500b3eb78 impl_thrd_routine (libgallium-26.0.4.so + 0x73eb78)
                #7  0x00007f3506e9dd53 start_thread (/nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/libc.so.6 + 0x9dd53)
                #8  0x00007f3506f2563c __clone3 (/nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/libc.so.6 + 0x12563c)
                
                Stack trace of thread 131366:
                #0  0x00007f3506ea6922 __syscall_cancel_arch (/nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/libc.so.6 + 0xa6922)
                #1  0x00007f3506e9a00c __internal_syscall_cancel (/nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/libc.so.6 + 0x9a00c)
                #2  0x00007f3506e9a78c __futex_abstimed_wait_common (/nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/libc.so.6 + 0x9a78c)
                #3  0x00007f3506e9d1ee pthread_cond_wait@@GLIBC_2.3.2 (/nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/libc.so.6 + 0x9d1ee)
                #4  0x00007ef500b3ec49 cnd_wait (libgallium-26.0.4.so + 0x73ec49)
                #5  0x00007ef500af261c util_queue_thread_func (libgallium-26.0.4.so + 0x6f261c)
                #6  0x00007ef500b3eb78 impl_thrd_routine (libgallium-26.0.4.so + 0x73eb78)
                #7  0x00007f3506e9dd53 start_thread (/nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/libc.so.6 + 0x9dd53)
                #8  0x00007f3506f2563c __clone3 (/nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/libc.so.6 + 0x12563c)
                
                Stack trace of thread 131371:
                #0  0x00007f3506ea6922 __syscall_cancel_arch (/nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/libc.so.6 + 0xa6922)
                #1  0x00007f3506e9a00c __internal_syscall_cancel (/nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-gli


</p>
</details>
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.11, NixOS, 26.05 (Yarara), 26.05.20260409.4c1018d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/lippiece/.config/nix/nix.conf:/nix/store/xqvf655d3brlxm2jw9jpc3nd8gi6pl44-plasma-workspace-6.6.4/etc/xdg/nix/nix.conf:/nix/store/q9gr6qd554bhfq20rql45c706dmkbla1-kglobalacceld-6.6.4/etc/xdg/nix/nix.conf:/nix/store/ljkzqlp40ga335xafy1h3wr4s07ykn91-baloo-6.24.0/etc/xdg/nix/nix.conf:/home/lippiece/.config/kdedefaults/nix/nix.conf:/home/lippiece/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/lippiece/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/lippiece/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/lippiece/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/m1srmdgh3bf4rd0wv0wcib7bqr9xxrwz-lix-2.95.1/share`
 - channels(root): `""`
 - nixpkgs: `/home/lippiece/.nix-defexpr/channels/nixpkgs`

### Notify maintainers

_No response_

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/509311
