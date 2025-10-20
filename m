From: "proteansec" <proteansec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sway: coredump starting around mid Sept 2025
Date: Mon, 20 Oct 2025 07:31:30 +0000
Message-ID: <449198.c3420910691@nixpkgs.nixlore.dev>
In-Reply-To: <449198@nixpkgs.nixlore.dev>
References: <449198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449198#issuecomment-3420910691
X-GitHub-Login: proteansec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have set unstablePkgs.sway linked to `"import <nixpkgs-unstable>"`. The same happens if I don't use unstable.sway; stable 1.10.1 also crashes.
```    sway = {
      enable = true;
      package = unstablePkgs.sway;
      xwayland.enable = true;
      wrapperFeatures.gtk = true;
      # Available only in sway session environment (after we've started or logged into sway via display manager using exec sway)
      # These packages are available only to GUI applications launched from within Sway
      # These packages are not placed into your global user shell environment ($PATH)—so if you open a TTY or run a terminal not launched by the Sway session, you won’t see those packages.
      extraPackages = with unstablePkgs; [
        polkit_gnome
        swayimg # image viewer
        geeqie # image viewer
        wofi
        swaylock
        waybar
        swayidle
        xwayland
        wdisplays
        wlr-randr
        bemenu # wayland clone of dmenu
        grim # screenshot functionality
        slurp # screenshot functionality
        wl-clipboard # wl-copy and wl-paste for copy/paste from stdin / stdout
        wf-recorder
        mako # notification system developed by swaywm maintainer
        (python312.withPackages(ps: with ps; [ i3pystatus keyring ]))
     ];
     extraSessionCommands = ''
       # Used to try to solve random sway crashes when resizing chrome
       export WLR_DRM_NO_ATOMIC=1

       export SDL_VIDEODRIVER=wayland
       export _JAVA_AWT_WM_NONREPARENTING=1
       export QT_QPA_PLATFORM=wayland
       export QT_WAYLAND_DISABLE_WINDOWDECORATION="1"
       export MOZ_ENABLE_WAYLAND=1
       export ELECTRON_OZONE_PLATFORM_HINT=auto
     '';
    };
```
My wlroots is at 0.19, yet sway is still crashing:
```
nix-store --query --requisites /run/current-system | grep wlroots
/nix/store/b9c70c82y2a4wq2r1l6896ral28al4iz-wlroots-0.19.0
```
Sway is unusable at the moment. Coredump looks like this:
```
           PID: 281702 (sway)
           UID: 1000 (myuser)
           GID: 100 (users)
        Signal: 6 (ABRT)
     Timestamp: Mon 2025-10-20 09:24:22 CEST (5min ago)
  Command Line: /nix/store/nba80mg0in0450plpd763i3m743ckd4f-sway-unwrapped-1.11/bin/sway
    Executable: /nix/store/nba80mg0in0450plpd763i3m743ckd4f-sway-unwrapped-1.11/bin/sway
 Control Group: /user.slice/user-1000.slice/session-17.scope
          Unit: session-17.scope
         Slice: user-1000.slice
       Session: 17
     Owner UID: 1000 (myuser)
       Boot ID: 32463672baca4bb78493019f2450008d
    Machine ID: 020f32047b9844098b13d64e4c29b92e
      Hostname: myhostname
       Storage: /var/lib/systemd/coredump/core.sway.1000.32463672baca4bb78493019f2450008d.281702.1760945062000000.zst (present)
  Size on Disk: 7.3M
       Message: Process 281702 (sway) of user 1000 dumped core.

                Module /nix/store/nba80mg0in0450plpd763i3m743ckd4f-sway-unwrapped-1.11/bin/sway without build-id.
                Module libpciaccess.so.0 without build-id.
                Module liblzma.so.5 without build-id.
                Module libxml2.so.2 without build-id.
                Module libstdc++.so.6 without build-id.
                Module libdrm_intel.so.1 without build-id.
                Module libdrm_amdgpu.so.1 without build-id.
                Module libxshmfence.so.1 without build-id.
                Module libxcb-sync.so.1 without build-id.
                Module libsensors.so.5 without build-id.
                Module libzstd.so.1 without build-id.
                Module libgcc_s.so.1 without build-id.
                Module libxcb-randr.so.0 without build-id.
                Module libX11-xcb.so.1 without build-id.
                Module libbrotlicommon.so.1 without build-id.
                Module libGLdispatch.so.0 without build-id.
                Module libgraphite2.so.3 without build-id.
                Module libdatrie.so.1 without build-id.
                Module libselinux.so.1 without build-id.
                Module libgudev-1.0.so.0 without build-id.
                Module libexpat.so.1 without build-id.
                Module libbrotlidec.so.1 without build-id.
                Module libbz2.so.1 without build-id.
                Module libpangoft2-1.0.so.0 without build-id.
                Module libXdmcp.so.6 without build-id.
                Module libXau.so.6 without build-id.
                Module libxcb-errors.so.0 without build-id.
                Module libxcb-res.so.0 without build-id.
                Module libxcb-ewmh.so.2 without build-id.
                Module libxcb-composite.so.0 without build-id.
                Module libxcb-xinput.so.0 without build-id.
                Module libxcb-xfixes.so.0 without build-id.
                Module libxcb-render-util.so.0 without build-id.
                Module libxcb-present.so.0 without build-id.
                Module libxcb-dri3.so.0 without build-id.
                Module libliftoff.so.0 without build-id.
                Module libdisplay-info.so.2 without build-id.
                Module libseat.so.1 without build-id.
                Module liblcms2.so.2 without build-id.
                Module libvulkan.so.1 without build-id.
                Module libGLESv2.so.2 without build-id.
                Module libgbm.so.1 without build-id.
                Module libEGL.so.1 without build-id.
                Module libffi.so.8 without build-id.
                Module libharfbuzz.so.0 without build-id.
                Module libthai.so.0 without build-id.
                Module libfribidi.so.0 without build-id.
                Module libcap.so.2 without build-id.
                Module libwacom.so.9 without build-id.
                Module libmtdev.so.1 without build-id.
                Module libxcb-shm.so.0 without build-id.
                Module libxcb-render.so.0 without build-id.
                Module libXrender.so.1 without build-id.
                Module libXext.so.6 without build-id.
                Module libX11.so.6 without build-id.
                Module libfreetype.so.6 without build-id.
                Module libfontconfig.so.1 without build-id.
                Module libpng16.so.16 without build-id.
                Module libz.so.1 without build-id.
                Module libpangocairo-1.0.so.0 without build-id.
                Module libxcb-icccm.so.4 without build-id.
                Module libxcb.so.1 without build-id.
                Module libxkbcommon.so.0 without build-id.
                Module libwlroots-0.19.so without build-id.
                Module libpcre2-8.so.0 without build-id.
                Module libpango-1.0.so.0 without build-id.
                Module libinput.so.10 without build-id.
                Module libevdev.so.2 without build-id.
                Module libjson-c.so.5 without build-id.
                Module libdrm.so.2 without build-id.
                Stack trace of thread 281702:
                #0  0x00007f088889caac __pthread_kill_implementation (libc.so.6 + 0x9caac)
                #1  0x00007f088884190e raise (libc.so.6 + 0x4190e)
                #2  0x00007f0888828942 abort (libc.so.6 + 0x28942)
                #3  0x00007f088882885e __assert_fail_base.cold (libc.so.6 + 0x2885e)
                #4  0x00007f08888396f7 __assert_fail (libc.so.6 + 0x396f7)
                #5  0x00007f0888b14db8 wlr_render_pass_add_texture (libwlroots-0.19.so + 0x45db8)
                #6  0x00007f0888b5837f wlr_scene_output_build_state (libwlroots-0.19.so + 0x8937f)
                #7  0x00000000004243d5 output_repaint_timer_handler.part.0 (/nix/store/nba80mg0in0450plpd763i3m743ckd4f-sway-unwrapped-1.11/bin/sway + 0x243d5)
                #8  0x000000000042456a handle_frame (/nix/store/nba80mg0in0450plpd763i3m743ckd4f-sway-unwrapped-1.11/bin/sway + 0x2456a)
                #9  0x00007f0888c28d4c wl_signal_emit_mutable (libwayland-server.so.0 + 0xad4c)
                #10 0x00007f0888b34338 handle_page_flip (libwlroots-0.19.so + 0x65338)
                #11 0x00007f08891c1a10 drmHandleEvent (libdrm.so.2 + 0x10a10)
                #12 0x00007f0888b35257 handle_drm_event (libwlroots-0.19.so + 0x66257)
                #13 0x00007f0888c2b1c2 wl_event_loop_dispatch (libwayland-server.so.0 + 0xd1c2)
                #14 0x00007f0888c286d5 wl_display_run (libwayland-server.so.0 + 0xa6d5)
                #15 0x0000000000413354 main (/nix/store/nba80mg0in0450plpd763i3m743ckd4f-sway-unwrapped-1.11/bin/sway + 0x13354)
                #16 0x00007f088882a4d8 __libc_start_call_main (libc.so.6 + 0x2a4d8)
                #17 0x00007f088882a59b __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a59b)
                #18 0x0000000000413525 _start (/nix/store/nba80mg0in0450plpd763i3m743ckd4f-sway-unwrapped-1.11/bin/sway + 0x13525)

                Stack trace of thread 281710:
                #0  0x00007f0888897389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007f0888899e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                #2  0x00007f08853d31b9 cnd_wait (libgallium-25.0.7.so + 0x5d31b9)
                #3  0x00007f088539d16b util_queue_thread_func (libgallium-25.0.7.so + 0x59d16b)
                #4  0x00007f08853d30e7 impl_thrd_routine (libgallium-25.0.7.so + 0x5d30e7)
                #5  0x00007f088889a97a start_thread (libc.so.6 + 0x9a97a)
                #6  0x00007f0888922d2c __clone3 (libc.so.6 + 0x122d2c)

                Stack trace of thread 281707:
                #0  0x00007f0888897389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007f0888899e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                #2  0x00007f08853d31b9 cnd_wait (libgallium-25.0.7.so + 0x5d31b9)
                #3  0x00007f088539d16b util_queue_thread_func (libgallium-25.0.7.so + 0x59d16b)
                #4  0x00007f08853d30e7 impl_thrd_routine (libgallium-25.0.7.so + 0x5d30e7)
                #5  0x00007f088889a97a start_thread (libc.so.6 + 0x9a97a)
                #6  0x00007f0888922d2c __clone3 (libc.so.6 + 0x122d2c)

                Stack trace of thread 281705:
                #0  0x00007f0888897389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007f0888899e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                #2  0x00007f08853d31b9 cnd_wait (libgallium-25.0.7.so + 0x5d31b9)
                #3  0x00007f088539d16b util_queue_thread_func (libgallium-25.0.7.so + 0x59d16b)
                #4  0x00007f08853d30e7 impl_thrd_routine (libgallium-25.0.7.so + 0x5d30e7)
                #5  0x00007f088889a97a start_thread (libc.so.6 + 0x9a97a)
                #6  0x00007f0888922d2c __clone3 (libc.so.6 + 0x122d2c)

                Stack trace of thread 281709:
                #0  0x00007f0888897389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007f0888899e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                #2  0x00007f08853d31b9 cnd_wait (libgallium-25.0.7.so + 0x5d31b9)
                #3  0x00007f088539d16b util_queue_thread_func (libgallium-25.0.7.so + 0x59d16b)
                #4  0x00007f08853d30e7 impl_thrd_routine (libgallium-25.0.7.so + 0x5d30e7)
                #5  0x00007f088889a97a start_thread (libc.so.6 + 0x9a97a)
                #6  0x00007f0888922d2c __clone3 (libc.so.6 + 0x122d2c)

                Stack trace of thread 281711:
                #0  0x00007f08889208bd syscall (libc.so.6 + 0x1208bd)
                #1  0x00007f0888e2b5b9 g_cond_wait (libglib-2.0.so.0 + 0x985b9)
                #2  0x00007f0888dbcb7b g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x29b7b)
                #3  0x00007f0888dbd058 g_async_queue_pop (libglib-2.0.so.0 + 0x2a058)
                #4  0x00007f0887f41515 fc_thread_func (libpangoft2-1.0.so.0 + 0xe515)
                #5  0x00007f0888e2bd2d g_thread_proxy (libglib-2.0.so.0 + 0x98d2d)
                #6  0x00007f088889a97a start_thread (libc.so.6 + 0x9a97a)
                #7  0x00007f0888922d2c __clone3 (libc.so.6 + 0x122d2c)

                Stack trace of thread 281706:
                #0  0x00007f0888897389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007f0888899e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                #2  0x00007f08853d31b9 cnd_wait (libgallium-25.0.7.so + 0x5d31b9)
                #3  0x00007f088539d16b util_queue_thread_func (libgallium-25.0.7.so + 0x59d16b)
                #4  0x00007f08853d30e7 impl_thrd_routine (libgallium-25.0.7.so + 0x5d30e7)
                #5  0x00007f088889a97a start_thread (libc.so.6 + 0x9a97a)
                #6  0x00007f0888922d2c __clone3 (libc.so.6 + 0x122d2c)

                Stack trace of thread 281708:
                #0  0x00007f0888897389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007f0888899e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                #2  0x00007f08853d31b9 cnd_wait (libgallium-25.0.7.so + 0x5d31b9)
                #3  0x00007f088539d16b util_queue_thread_func (libgallium-25.0.7.so + 0x59d16b)
                #4  0x00007f08853d30e7 impl_thrd_routine (libgallium-25.0.7.so + 0x5d30e7)
                #5  0x00007f088889a97a start_thread (libc.so.6 + 0x9a97a)
                #6  0x00007f0888922d2c __clone3 (libc.so.6 + 0x122d2c)
                ELF object binary architecture: AMD x86-64
```
And this is crash on 1.10.1:
```
           PID: 2429 (sway)
           UID: 1000 (myuser)
           GID: 100 (users)
        Signal: 6 (ABRT)
     Timestamp: Mon 2025-10-20 01:08:38 CEST (8h ago)
  Command Line: /nix/store/aj8j86m472vmsdg80pykc1288s4pa9wk-sway-unwrapped-1.10.1/bin/sway
    Executable: /nix/store/aj8j86m472vmsdg80pykc1288s4pa9wk-sway-unwrapped-1.10.1/bin/sway
 Control Group: /user.slice/user-1000.slice/session-1.scope
          Unit: session-1.scope
         Slice: user-1000.slice
       Session: 1
     Owner UID: 1000 (myuser)
       Boot ID: 32463672baca4bb78493019f2450008d
    Machine ID: 020f32047b9844098b13d64e4c29b92e
      Hostname: myhostname
       Storage: /var/lib/systemd/coredump/core.sway.1000.32463672baca4bb78493019f2450008d.2429.1760915318000000.zst (present)
  Size on Disk: 10.2M
       Message: Process 2429 (sway) of user 1000 dumped core.

                Module /nix/store/aj8j86m472vmsdg80pykc1288s4pa9wk-sway-unwrapped-1.10.1/bin/sway without build-id.
                Module libpciaccess.so.0 without build-id.
                Module liblzma.so.5 without build-id.
                Module libxml2.so.2 without build-id.
                Module libstdc++.so.6 without build-id.
                Module libdrm_intel.so.1 without build-id.
                Module libdrm_amdgpu.so.1 without build-id.
                Module libxshmfence.so.1 without build-id.
                Module libxcb-sync.so.1 without build-id.
                Module libsensors.so.5 without build-id.
                Module libzstd.so.1 without build-id.
                Module libgcc_s.so.1 without build-id.
                Module libxcb-randr.so.0 without build-id.
                Module libX11-xcb.so.1 without build-id.
                Module libbrotlicommon.so.1 without build-id.
                Module libGLdispatch.so.0 without build-id.
                Module libgraphite2.so.3 without build-id.
                Module libdatrie.so.1 without build-id.
                Module libselinux.so.1 without build-id.
                Module libgudev-1.0.so.0 without build-id.
                Module libexpat.so.1 without build-id.
                Module libbrotlidec.so.1 without build-id.
                Module libbz2.so.1 without build-id.
                Module libpangoft2-1.0.so.0 without build-id.
                Module libXdmcp.so.6 without build-id.
                Module libXau.so.6 without build-id.
                Module libxcb-errors.so.0 without build-id.
                Module libxcb-res.so.0 without build-id.
                Module libxcb-ewmh.so.2 without build-id.
                Module libxcb-composite.so.0 without build-id.
                Module libxcb-xinput.so.0 without build-id.
                Module libxcb-xfixes.so.0 without build-id.
                Module libxcb-render-util.so.0 without build-id.
                Module libxcb-present.so.0 without build-id.
                Module libxcb-dri3.so.0 without build-id.
                Module libliftoff.so.0 without build-id.
                Module libdisplay-info.so.2 without build-id.
                Module libseat.so.1 without build-id.
                Module liblcms2.so.2 without build-id.
                Module libvulkan.so.1 without build-id.
                Module libGLESv2.so.2 without build-id.
                Module libgbm.so.1 without build-id.
                Module libEGL.so.1 without build-id.
                Module libffi.so.8 without build-id.
                Module libharfbuzz.so.0 without build-id.
                Module libthai.so.0 without build-id.
                Module libfribidi.so.0 without build-id.
                Module libcap.so.2 without build-id.
                Module libwacom.so.9 without build-id.
                Module libmtdev.so.1 without build-id.
                Module libxcb-shm.so.0 without build-id.
                Module libxcb-render.so.0 without build-id.
                Module libXrender.so.1 without build-id.
                Module libXext.so.6 without build-id.
                Module libX11.so.6 without build-id.
                Module libfreetype.so.6 without build-id.
                Module libfontconfig.so.1 without build-id.
                Module libpng16.so.16 without build-id.
                Module libz.so.1 without build-id.
                Module libpangocairo-1.0.so.0 without build-id.
                Module libxcb-icccm.so.4 without build-id.
                Module libxcb.so.1 without build-id.
                Module libxkbcommon.so.0 without build-id.
                Module libwlroots-0.18.so without build-id.
                Module libpcre2-8.so.0 without build-id.
                Module libpango-1.0.so.0 without build-id.
                Module libinput.so.10 without build-id.
                Module libevdev.so.2 without build-id.
                Module libjson-c.so.5 without build-id.
                Module libdrm.so.2 without build-id.
                Stack trace of thread 2429:
                #0  0x00007fb987c9984c __pthread_kill_implementation (libc.so.6 + 0x9984c)
                #1  0x00007fb987c41406 raise (libc.so.6 + 0x41406)
                #2  0x00007fb987c2893a abort (libc.so.6 + 0x2893a)
                #3  0x00007fb987c2885e __assert_fail_base.cold (libc.so.6 + 0x2885e)
                #4  0x00007fb987c395e6 __assert_fail (libc.so.6 + 0x395e6)
                #5  0x00007fb98809c3f9 wlr_render_pass_add_texture (libwlroots-0.18.so + 0x413f9)
                #6  0x00007fb9880d8d42 wlr_scene_output_build_state (libwlroots-0.18.so + 0x7dd42)
                #7  0x00000000004236f6 output_repaint_timer_handler.part.0 (/nix/store/aj8j86m472vmsdg80pykc1288s4pa9wk-sway-unwrapped-1.10.1/bin/sway + 0x236f6)
                #8  0x0000000000423963 handle_frame (/nix/store/aj8j86m472vmsdg80pykc1288s4pa9wk-sway-unwrapped-1.10.1/bin/sway + 0x23963)
                #9  0x00007fb988198c9c wl_signal_emit_mutable (libwayland-server.so.0 + 0xac9c)
                #10 0x00007fb9880b9658 handle_page_flip (libwlroots-0.18.so + 0x5e658)
                #11 0x00007fb9887205b7 drmHandleEvent (libdrm.so.2 + 0x105b7)
                #12 0x00007fb9880ba787 handle_drm_event (libwlroots-0.18.so + 0x5f787)
                #13 0x00007fb98819af12 wl_event_loop_dispatch (libwayland-server.so.0 + 0xcf12)
                #14 0x00007fb988198635 wl_display_run (libwayland-server.so.0 + 0xa635)
                #15 0x000000000041325a main (/nix/store/aj8j86m472vmsdg80pykc1288s4pa9wk-sway-unwrapped-1.10.1/bin/sway + 0x1325a)
                #16 0x00007fb987c2a47e __libc_start_call_main (libc.so.6 + 0x2a47e)
                #17 0x00007fb987c2a539 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a539)
                #18 0x0000000000413435 _start (/nix/store/aj8j86m472vmsdg80pykc1288s4pa9wk-sway-unwrapped-1.10.1/bin/sway + 0x13435)

                Stack trace of thread 2438:
                #0  0x00007fb987c9450e __futex_abstimed_wait_common (libc.so.6 + 0x9450e)
                #1  0x00007fb987c96e68 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x96e68)
                #2  0x00007fb9849d31b9 cnd_wait (libgallium-25.0.7.so + 0x5d31b9)
                #3  0x00007fb98499d16b util_queue_thread_func (libgallium-25.0.7.so + 0x59d16b)
                #4  0x00007fb9849d30e7 impl_thrd_routine (libgallium-25.0.7.so + 0x5d30e7)
                #5  0x00007fb987c978ee start_thread (libc.so.6 + 0x978ee)
                #6  0x00007fb987d1b9bc __clone3 (libc.so.6 + 0x11b9bc)

                Stack trace of thread 2439:
                #0  0x00007fb987d1961d syscall (libc.so.6 + 0x11961d)
                #1  0x00007fb988394740 g_cond_wait (libglib-2.0.so.0 + 0x95740)
                #2  0x00007fb9883287eb g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x297eb)
                #3  0x00007fb988328ca7 g_async_queue_pop (libglib-2.0.so.0 + 0x29ca7)
                #4  0x00007fb9874d9231 fc_thread_func (libpangoft2-1.0.so.0 + 0xe231)
                #5  0x00007fb988394e59 g_thread_proxy (libglib-2.0.so.0 + 0x95e59)
                #6  0x00007fb987c978ee start_thread (libc.so.6 + 0x978ee)
                #7  0x00007fb987d1b9bc __clone3 (libc.so.6 + 0x11b9bc)

                Stack trace of thread 2435:
                #0  0x00007fb987c9450e __futex_abstimed_wait_common (libc.so.6 + 0x9450e)
                #1  0x00007fb987c96e68 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x96e68)
                #2  0x00007fb9849d31b9 cnd_wait (libgallium-25.0.7.so + 0x5d31b9)
                #3  0x00007fb98499d16b util_queue_thread_func (libgallium-25.0.7.so + 0x59d16b)
                #4  0x00007fb9849d30e7 impl_thrd_routine (libgallium-25.0.7.so + 0x5d30e7)
                #5  0x00007fb987c978ee start_thread (libc.so.6 + 0x978ee)
                #6  0x00007fb987d1b9bc __clone3 (libc.so.6 + 0x11b9bc)

                Stack trace of thread 2433:
                #0  0x00007fb987c9450e __futex_abstimed_wait_common (libc.so.6 + 0x9450e)
                #1  0x00007fb987c96e68 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x96e68)
                #2  0x00007fb9849d31b9 cnd_wait (libgallium-25.0.7.so + 0x5d31b9)
                #3  0x00007fb98499d16b util_queue_thread_func (libgallium-25.0.7.so + 0x59d16b)
                #4  0x00007fb9849d30e7 impl_thrd_routine (libgallium-25.0.7.so + 0x5d30e7)
                #5  0x00007fb987c978ee start_thread (libc.so.6 + 0x978ee)
                #6  0x00007fb987d1b9bc __clone3 (libc.so.6 + 0x11b9bc)

                Stack trace of thread 2434:
                #0  0x00007fb987c9450e __futex_abstimed_wait_common (libc.so.6 + 0x9450e)
                #1  0x00007fb987c96e68 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x96e68)
                #2  0x00007fb9849d31b9 cnd_wait (libgallium-25.0.7.so + 0x5d31b9)
                #3  0x00007fb98499d16b util_queue_thread_func (libgallium-25.0.7.so + 0x59d16b)
                #4  0x00007fb9849d30e7 impl_thrd_routine (libgallium-25.0.7.so + 0x5d30e7)
                #5  0x00007fb987c978ee start_thread (libc.so.6 + 0x978ee)
                #6  0x00007fb987d1b9bc __clone3 (libc.so.6 + 0x11b9bc)

                Stack trace of thread 2437:
                #0  0x00007fb987c9450e __futex_abstimed_wait_common (libc.so.6 + 0x9450e)
                #1  0x00007fb987c96e68 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x96e68)
                #2  0x00007fb9849d31b9 cnd_wait (libgallium-25.0.7.so + 0x5d31b9)
                #3  0x00007fb98499d16b util_queue_thread_func (libgallium-25.0.7.so + 0x59d16b)
                #4  0x00007fb9849d30e7 impl_thrd_routine (libgallium-25.0.7.so + 0x5d30e7)
                #5  0x00007fb987c978ee start_thread (libc.so.6 + 0x978ee)
                #6  0x00007fb987d1b9bc __clone3 (libc.so.6 + 0x11b9bc)

                Stack trace of thread 2436:
                #0  0x00007fb987c9450e __futex_abstimed_wait_common (libc.so.6 + 0x9450e)
                #1  0x00007fb987c96e68 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x96e68)
                #2  0x00007fb9849d31b9 cnd_wait (libgallium-25.0.7.so + 0x5d31b9)
                #3  0x00007fb98499d16b util_queue_thread_func (libgallium-25.0.7.so + 0x59d16b)
                #4  0x00007fb9849d30e7 impl_thrd_routine (libgallium-25.0.7.so + 0x5d30e7)
                #5  0x00007fb987c978ee start_thread (libc.so.6 + 0x978ee)
                #6  0x00007fb987d1b9bc __clone3 (libc.so.6 + 0x11b9bc)
                ELF object binary architecture: AMD x86-64

```
