From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] podman-desktop: 1.22.1 -> 1.23.1, update fetcherVersion
Date: Wed, 19 Nov 2025 03:43:18 +0000
Message-ID: <463074.c3550573411@nixpkgs.nixlore.dev>
In-Reply-To: <463074@nixpkgs.nixlore.dev>
References: <463074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463074#issuecomment-3550573411
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed. I can reproduce a crash on x86_64-linux after build 😢

nix run .#podman-desktop
```console
> nix run .#podman-desktop
(node:217835) [DEP0040] DeprecationWarning: The `punycode` module is deprecated. Please use a userland alternative instead.
(Use `electron --trace-deprecation ...` to show where the warning was created)
zsh: trace trap (core dumped)  nix run .#podman-desktop

> coredumpctl dump
           PID: 217835 (electron)
           UID: 1001 (kachick)
           GID: 100 (users)
        Signal: 5 (TRAP)
     Timestamp: Wed 2025-11-19 12:41:25 JST (3min 44s ago)
  Command Line: /nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron /nix/store/f9h7zhwdnsaf2x9638slva9l1d6bjfy7-podman-desktop-1.23.1/share/lib/podman-desktop/resources/app.asar --ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true
    Executable: /nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron
 Control Group: /user.slice/user-1001.slice/user@1001.service/app.slice/app-ghostty-transient-3761.scope/surfaces/5640057F4730.scope
          Unit: user@1001.service
     User Unit: app-ghostty-transient-3761.scope
         Slice: user-1001.slice
     Owner UID: 1001 (kachick)
       Boot ID: ae2e9f315c404e5fbe961063a2d9041d
    Machine ID: 2316a97ce95e4c40af6003f05c78de8d
      Hostname: algae
       Storage: /var/lib/systemd/coredump/core.electron.1001.ae2e9f315c404e5fbe961063a2d9041d.217835.1763523685000000.zst (present)
  Size on Disk: 48.7M
       Message: Process 217835 (electron) of user 1001 dumped core.

                Module libxml2.so.2 without build-id.
                Module libstdc++.so.6 without build-id.
                Module libmp3lame.so.0 without build-id.
                Module libmpg123.so.0 without build-id.
                Module libopus.so.0 without build-id.
                Module libvorbisenc.so.2 without build-id.
                Module libvorbis.so.0 without build-id.
                Module libbrotlicommon.so.1 without build-id.
                Module libsndfile.so.1 without build-id.
                Module libdatrie.so.1 without build-id.
                Module libjson-glib-1.0.so.0 without build-id.
                Module libgraphite2.so.3 without build-id.
                Module libXinerama.so.1 without build-id.
                Module libXcursor.so.1 without build-id.
                Module libbrotlidec.so.1 without build-id.
                Module libbz2.so.1 without build-id.
                Module libgmp.so.10 without build-id.
                Module libnettle.so.8 without build-id.
                Module libhogweed.so.6 without build-id.
                Module libtasn1.so.6 without build-id.
                Module libunistring.so.5 without build-id.
                Module libidn2.so.0 without build-id.
                Module libp11-kit.so.0 without build-id.
                Module libssp.so.0 without build-id.
                Module libogg.so.0 without build-id.
                Module libpulsecommon-17.0.so without build-id.
                Module libcap.so.2 without build-id.
                Module libXdmcp.so.6 without build-id.
                Module libXau.so.6 without build-id.
                Module libdrm.so.2 without build-id.
                Module libthai.so.0 without build-id.
                Module libtinysparql-3.0.so.0 without build-id.
                Module libXi.so.6 without build-id.
                Module libepoxy.so.0 without build-id.
                Module libfribidi.so.0 without build-id.
                Module libpangoft2-1.0.so.0 without build-id.
                Module libharfbuzz.so.0 without build-id.
                Module libpangocairo-1.0.so.0 without build-id.
                Module libxcb-shm.so.0 without build-id.
                Module libxcb-render.so.0 without build-id.
                Module libXrender.so.1 without build-id.
                Module libfreetype.so.6 without build-id.
                Module libfontconfig.so.1 without build-id.
                Module libgnutls.so.30 without build-id.
                Module libavahi-client.so.3 without build-id.
                Module libavahi-common.so.3 without build-id.
                Module libplc4.so without build-id.
                Module libplds4.so without build-id.
                Module libselinux.so.1 without build-id.
                Module libz.so.1 without build-id.
                Module libpcre2-8.so.0 without build-id.
                Module libgcc_s.so.1 without build-id.
                Module libxslt.so.1 without build-id.
                Module libFLAC.so.14 without build-id.
                Module libpulse.so.0 without build-id.
                Module libasound.so.2 without build-id.
                Module libffi.so.8 without build-id.
                Module libxkbcommon.so.0 without build-id.
                Module libxcb.so.1 without build-id.
                Module libxml2.so.16 without build-id.
                Module libpng16.so.16 without build-id.
                Module libexpat.so.1 without build-id.
                Module libgbm.so.1 without build-id.
                Module libXrandr.so.2 without build-id.
                Module libXfixes.so.3 without build-id.
                Module libXext.so.6 without build-id.
                Module libXdamage.so.1 without build-id.
                Module libXcomposite.so.1 without build-id.
                Module libX11.so.6 without build-id.
                Module libjpeg.so.62 without build-id.
                Module libpango-1.0.so.0 without build-id.
                Module libcups.so.2 without build-id.
                Module libsmime3.so without build-id.
                Module libnssutil3.so without build-id.
                Module libnss3.so without build-id.
                Module libnspr4.so without build-id.
                Stack trace of thread 217835:
                #0  0x00005561a248a9f6 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x4bb99f6)
                #1  0x00005561a0555979 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x2c84979)
                #2  0x00005561a2f8298b n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x56b198b)
                #3  0x00005561a2f86511 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x56b5511)
                #4  0x00005561a2f82036 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x56b1036)
                #5  0x00005561a0aea271 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x3219271)
                #6  0x00005561a0aeba08 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x321aa08)
                #7  0x00005561a0aeb86d n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x321a86d)
                #8  0x00005561a0ae8dd6 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x3217dd6)
                #9  0x00005561a0ae9267 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x3218267)
                #10 0x00005561a045002e n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x2b7f02e)
                #11 0x00007f444102a4d8 __libc_start_call_main (libc.so.6 + 0x2a4d8)
                #12 0x00007f444102a59b __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a59b)
                #13 0x000055619ff80025 _start (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x26af025)

                Stack trace of thread 221173:
                #0  0x00007f44411231fa epoll_wait (libc.so.6 + 0x1231fa)
                #1  0x00005561a4a54a26 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x7183a26)
                #2  0x00005561a4a546f7 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x71836f7)
                #3  0x00005561a49f6589 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x7125589)
                #4  0x00005561a49c073c n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x70ef73c)
                #5  0x00005561a4a1a038 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x7149038)
                #6  0x00005561a4a0308d n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x713208d)
                #7  0x00005561a4a1a241 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x7149241)
                #8  0x00005561a4a2f4d5 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x715e4d5)
                #9  0x00007f444109a97a start_thread (libc.so.6 + 0x9a97a)
                #10 0x00007f4441122d2c __clone3 (libc.so.6 + 0x122d2c)

                Stack trace of thread 221176:
                #0  0x00007f44411231fa epoll_wait (libc.so.6 + 0x1231fa)
                #1  0x00005561a4a54a26 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x7183a26)
                #2  0x00005561a4a546f7 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x71836f7)
                #3  0x00005561a49f6589 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x7125589)
                #4  0x00005561a49c073c n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x70ef73c)
                #5  0x00005561a4a1a038 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x7149038)
                #6  0x00005561a2f87200 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x56b6200)
                #7  0x00005561a4a1a241 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x7149241)
                #8  0x00005561a4a2f4d5 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x715e4d5)
                #9  0x00007f444109a97a start_thread (libc.so.6 + 0x9a97a)
                #10 0x00007f4441122d2c __clone3 (libc.so.6 + 0x122d2c)

                Stack trace of thread 221177:
                #0  0x00007f4441097389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007f4441099e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                #2  0x00005561a4a2eaea n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x715daea)
                #3  0x00005561a4a5856e n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x718756e)
                #4  0x00005561a49d70d0 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x71060d0)
                #5  0x00005561a49d7013 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x7106013)
                #6  0x00005561a499b9fc n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x70ca9fc)
                #7  0x00005561a49f6589 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x7125589)
                #8  0x00005561a49c073c n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x70ef73c)
                #9  0x00005561a4a1a038 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x7149038)
                #10 0x00005561a4a1a241 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x7149241)
                #11 0x00005561a4a2f4d5 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x715e4d5)
                #12 0x00007f444109a97a start_thread (libc.so.6 + 0x9a97a)
                #13 0x00007f4441122d2c __clone3 (libc.so.6 + 0x122d2c)

                Stack trace of thread 221171:
                #0  0x00007f444110a4fb wait4 (libc.so.6 + 0x10a4fb)
                #1  0x00005561a4a4b39d n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x717a39d)
                #2  0x00005561a4a4b2e3 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x717a2e3)
                #3  0x00005561a4a4ceb0 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x717beb0)
                #4  0x00005561a4a2f4d5 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x715e4d5)
                #5  0x00007f444109a97a start_thread (libc.so.6 + 0x9a97a)
                #6  0x00007f4441122d2c __clone3 (libc.so.6 + 0x122d2c)

                Stack trace of thread 221174:
                #0  0x00007f4441097389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007f444109a031 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9a031)
                #2  0x00005561a4a2ec60 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x715dc60)
                #3  0x00005561a4a5858c n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x718758c)
                #4  0x00005561a49d70d0 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x71060d0)
                #5  0x00005561a4a1206d n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x714106d)
                #6  0x00005561a4a120bb n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x71410bb)
                #7  0x00005561a4a12bd3 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x7141bd3)
                #8  0x00005561a4a129bd n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x71419bd)
                #9  0x00005561a4a128b8 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x71418b8)
                #10 0x00005561a4a2f4d5 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x715e4d5)
                #11 0x00007f444109a97a start_thread (libc.so.6 + 0x9a97a)
                #12 0x00007f4441122d2c __clone3 (libc.so.6 + 0x122d2c)

                Stack trace of thread 221186:
                #0  0x00007f4441097389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007f4441099e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                #2  0x00005561a0447dc9 uv_cond_wait (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x2b76dc9)
                #3  0x00005561a0818926 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x2f47926)
                #4  0x00005561a0815d2a n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x2f44d2a)
                #5  0x00007f444109a97a start_thread (libc.so.6 + 0x9a97a)
                #6  0x00007f4441122d2c __clone3 (libc.so.6 + 0x122d2c)

                Stack trace of thread 221165:
                #0  0x00007f444111443d __poll (libc.so.6 + 0x11443d)
                #1  0x00005561a37f9ea7 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x5f28ea7)
                #2  0x00005561a4a2f4d5 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x715e4d5)
                #3  0x00007f444109a97a start_thread (libc.so.6 + 0x9a97a)
                #4  0x00007f4441122d2c __clone3 (libc.so.6 + 0x122d2c)

                Stack trace of thread 221185:
                #0  0x00007f4441123010 epoll_pwait (libc.so.6 + 0x123010)
                #1  0x00005561a044c786 uv__io_poll (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x2b7b786)
                #2  0x00005561a0439c40 uv_run (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x2b68c40)
                #3  0x00005561a0818741 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x2f47741)
                #4  0x00007f444109a97a start_thread (libc.so.6 + 0x9a97a)
                #5  0x00007f4441122d2c __clone3 (libc.so.6 + 0x122d2c)

                Stack trace of thread 221172:
                #0  0x00007f44411231fa epoll_wait (libc.so.6 + 0x1231fa)
                #1  0x00005561a4a54a26 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x7183a26)
                #2  0x00005561a4a546f7 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x71836f7)
                #3  0x00005561a49f6589 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x7125589)
                #4  0x00005561a49c073c n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x70ef73c)
                #5  0x00005561a4a1a038 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x7149038)
                #6  0x00005561a4a1a241 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x7149241)
                #7  0x00005561a4a2f4d5 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x715e4d5)
                #8  0x00007f444109a97a start_thread (libc.so.6 + 0x9a97a)
                #9  0x00007f4441122d2c __clone3 (libc.so.6 + 0x122d2c)

                Stack trace of thread 221175:
                #0  0x00007f4441097389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007f444109a031 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9a031)
                #2  0x00005561a4a2ec60 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x715dc60)
                #3  0x00005561a4a5858c n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x718758c)
                #4  0x00005561a49d70d0 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x71060d0)
                #5  0x00005561a4a1206d n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x714106d)
                #6  0x00005561a4a120bb n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x71410bb)
                #7  0x00005561a4a12bd3 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x7141bd3)
                #8  0x00005561a4a129ed n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x71419ed)
                #9  0x00005561a4a128e7 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x71418e7)
                #10 0x00005561a4a2f4d5 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x715e4d5)
                #11 0x00007f444109a97a start_thread (libc.so.6 + 0x9a97a)
                #12 0x00007f4441122d2c __clone3 (libc.so.6 + 0x122d2c)

                Stack trace of thread 221187:
                #0  0x00007f4441097389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007f4441099e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                #2  0x00005561a0447dc9 uv_cond_wait (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x2b76dc9)
                #3  0x00005561a0818926 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x2f47926)
                #4  0x00005561a0815d2a n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x2f44d2a)
                #5  0x00007f444109a97a start_thread (libc.so.6 + 0x9a97a)
                #6  0x00007f4441122d2c __clone3 (libc.so.6 + 0x122d2c)

                Stack trace of thread 221188:
                #0  0x00007f4441097389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007f4441099e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                #2  0x00005561a0447dc9 uv_cond_wait (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x2b76dc9)
                #3  0x00005561a0818926 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x2f47926)
                #4  0x00005561a0815d2a n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x2f44d2a)
                #5  0x00007f444109a97a start_thread (libc.so.6 + 0x9a97a)
                #6  0x00007f4441122d2c __clone3 (libc.so.6 + 0x122d2c)

                Stack trace of thread 221189:
                #0  0x00007f4441097389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007f44410a3208 __new_sem_wait_slow64.constprop.0 (libc.so.6 + 0xa3208)
                #2  0x00005561a0447bf2 uv_sem_wait (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x2b76bf2)
                #3  0x00005561a097c330 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x30ab330)
                #4  0x00007f444109a97a start_thread (libc.so.6 + 0x9a97a)
                #5  0x00007f4441122d2c __clone3 (libc.so.6 + 0x122d2c)
                ELF object binary architecture: AMD x86-64
Refusing to dump core to tty (use shell redirection or specify --output).
```
QT_QPA_PLATFORM=xcb nix run .#podman-desktop
```console
> QT_QPA_PLATFORM=xcb nix run .#podman-desktop
(node:223534) [DEP0040] DeprecationWarning: The `punycode` module is deprecated. Please use a userland alternative instead.
(Use `electron --trace-deprecation ...` to show where the warning was created)
zsh: trace trap (core dumped)  QT_QPA_PLATFORM=xcb nix run .#podman-desktop

> coredumpctl dump
           PID: 223534 (electron)
           UID: 1001 (kachick)
           GID: 100 (users)
        Signal: 5 (TRAP)
     Timestamp: Wed 2025-11-19 12:56:48 JST (10s ago)
  Command Line: /nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron /nix/store/f9h7zhwdnsaf2x9638slva9l1d6bjfy7-podman-desktop-1.23.1/share/lib/podman-desktop/resources/app.asar --ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true
    Executable: /nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron
 Control Group: /user.slice/user-1001.slice/user@1001.service/app.slice/app-ghostty-transient-3761.scope/surfaces/5640057F4730.scope
          Unit: user@1001.service
     User Unit: app-ghostty-transient-3761.scope
         Slice: user-1001.slice
     Owner UID: 1001 (kachick)
       Boot ID: ae2e9f315c404e5fbe961063a2d9041d
    Machine ID: 2316a97ce95e4c40af6003f05c78de8d
      Hostname: algae
       Storage: /var/lib/systemd/coredump/core.electron.1001.ae2e9f315c404e5fbe961063a2d9041d.223534.1763524608000000.zst (present)
  Size on Disk: 48.6M
       Message: Process 223534 (electron) of user 1001 dumped core.

                Module libxml2.so.2 without build-id.
                Module libstdc++.so.6 without build-id.
                Module libmp3lame.so.0 without build-id.
                Module libmpg123.so.0 without build-id.
                Module libopus.so.0 without build-id.
                Module libvorbisenc.so.2 without build-id.
                Module libvorbis.so.0 without build-id.
                Module libbrotlicommon.so.1 without build-id.
                Module libsndfile.so.1 without build-id.
                Module libdatrie.so.1 without build-id.
                Module libjson-glib-1.0.so.0 without build-id.
                Module libgraphite2.so.3 without build-id.
                Module libXinerama.so.1 without build-id.
                Module libXcursor.so.1 without build-id.
                Module libbrotlidec.so.1 without build-id.
                Module libbz2.so.1 without build-id.
                Module libgmp.so.10 without build-id.
                Module libnettle.so.8 without build-id.
                Module libhogweed.so.6 without build-id.
                Module libtasn1.so.6 without build-id.
                Module libunistring.so.5 without build-id.
                Module libidn2.so.0 without build-id.
                Module libp11-kit.so.0 without build-id.
                Module libssp.so.0 without build-id.
                Module libogg.so.0 without build-id.
                Module libpulsecommon-17.0.so without build-id.
                Module libcap.so.2 without build-id.
                Module libXdmcp.so.6 without build-id.
                Module libXau.so.6 without build-id.
                Module libdrm.so.2 without build-id.
                Module libthai.so.0 without build-id.
                Module libtinysparql-3.0.so.0 without build-id.
                Module libXi.so.6 without build-id.
                Module libepoxy.so.0 without build-id.
                Module libfribidi.so.0 without build-id.
                Module libpangoft2-1.0.so.0 without build-id.
                Module libharfbuzz.so.0 without build-id.
                Module libpangocairo-1.0.so.0 without build-id.
                Module libxcb-shm.so.0 without build-id.
                Module libxcb-render.so.0 without build-id.
                Module libXrender.so.1 without build-id.
                Module libfreetype.so.6 without build-id.
                Module libfontconfig.so.1 without build-id.
                Module libgnutls.so.30 without build-id.
                Module libavahi-client.so.3 without build-id.
                Module libavahi-common.so.3 without build-id.
                Module libplc4.so without build-id.
                Module libplds4.so without build-id.
                Module libselinux.so.1 without build-id.
                Module libz.so.1 without build-id.
                Module libpcre2-8.so.0 without build-id.
                Module libgcc_s.so.1 without build-id.
                Module libxslt.so.1 without build-id.
                Module libFLAC.so.14 without build-id.
                Module libpulse.so.0 without build-id.
                Module libasound.so.2 without build-id.
                Module libffi.so.8 without build-id.
                Module libxkbcommon.so.0 without build-id.
                Module libxcb.so.1 without build-id.
                Module libxml2.so.16 without build-id.
                Module libpng16.so.16 without build-id.
                Module libexpat.so.1 without build-id.
                Module libgbm.so.1 without build-id.
                Module libXrandr.so.2 without build-id.
                Module libXfixes.so.3 without build-id.
                Module libXext.so.6 without build-id.
                Module libXdamage.so.1 without build-id.
                Module libXcomposite.so.1 without build-id.
                Module libX11.so.6 without build-id.
                Module libjpeg.so.62 without build-id.
                Module libpango-1.0.so.0 without build-id.
                Module libcups.so.2 without build-id.
                Module libsmime3.so without build-id.
                Module libnssutil3.so without build-id.
                Module libnss3.so without build-id.
                Module libnspr4.so without build-id.
                Stack trace of thread 223534:
                #0  0x000055bb46d319f6 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x4bb99f6)
                #1  0x000055bb44dfc979 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x2c84979)
                #2  0x000055bb4782998b n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x56b198b)
                #3  0x000055bb4782d511 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x56b5511)
                #4  0x000055bb47829036 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x56b1036)
                #5  0x000055bb45391271 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x3219271)
                #6  0x000055bb45392a08 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x321aa08)
                #7  0x000055bb4539286d n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x321a86d)
                #8  0x000055bb4538fdd6 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x3217dd6)
                #9  0x000055bb45390267 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x3218267)
                #10 0x000055bb44cf702e n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x2b7f02e)
                #11 0x00007fbc40c2a4d8 __libc_start_call_main (libc.so.6 + 0x2a4d8)
                #12 0x00007fbc40c2a59b __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a59b)
                #13 0x000055bb44827025 _start (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x26af025)

                Stack trace of thread 223542:
                #0  0x00007fbc40d1443d __poll (libc.so.6 + 0x11443d)
                #1  0x000055bb480a0ea7 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x5f28ea7)
                #2  0x000055bb492d64d5 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x715e4d5)
                #3  0x00007fbc40c9a97a start_thread (libc.so.6 + 0x9a97a)
                #4  0x00007fbc40d22d2c __clone3 (libc.so.6 + 0x122d2c)

                Stack trace of thread 223550:
                #0  0x00007fbc40d231fa epoll_wait (libc.so.6 + 0x1231fa)
                #1  0x000055bb492fba26 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x7183a26)
                #2  0x000055bb492fb6f7 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x71836f7)
                #3  0x000055bb4929d589 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x7125589)
                #4  0x000055bb4926773c n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x70ef73c)
                #5  0x000055bb492c1038 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x7149038)
                #6  0x000055bb492aa08d n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x713208d)
                #7  0x000055bb492c1241 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x7149241)
                #8  0x000055bb492d64d5 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x715e4d5)
                #9  0x00007fbc40c9a97a start_thread (libc.so.6 + 0x9a97a)
                #10 0x00007fbc40d22d2c __clone3 (libc.so.6 + 0x122d2c)

                Stack trace of thread 223551:
                #0  0x00007fbc40c97389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007fbc40c9a031 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9a031)
                #2  0x000055bb492d5c60 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x715dc60)
                #3  0x000055bb492ff58c n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x718758c)
                #4  0x000055bb4927e0d0 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x71060d0)
                #5  0x000055bb492b906d n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x714106d)
                #6  0x000055bb492b90bb n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x71410bb)
                #7  0x000055bb492b9bd3 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x7141bd3)
                #8  0x000055bb492b99bd n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x71419bd)
                #9  0x000055bb492b98b8 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x71418b8)
                #10 0x000055bb492d64d5 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x715e4d5)
                #11 0x00007fbc40c9a97a start_thread (libc.so.6 + 0x9a97a)
                #12 0x00007fbc40d22d2c __clone3 (libc.so.6 + 0x122d2c)

                Stack trace of thread 223548:
                #0  0x00007fbc40d0a4fb wait4 (libc.so.6 + 0x10a4fb)
                #1  0x000055bb492f239d n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x717a39d)
                #2  0x000055bb492f22e3 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x717a2e3)
                #3  0x000055bb492f3eb0 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x717beb0)
                #4  0x000055bb492d64d5 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x715e4d5)
                #5  0x00007fbc40c9a97a start_thread (libc.so.6 + 0x9a97a)
                #6  0x00007fbc40d22d2c __clone3 (libc.so.6 + 0x122d2c)

                Stack trace of thread 223552:
                #0  0x00007fbc40c97389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007fbc40c9a031 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9a031)
                #2  0x000055bb492d5c60 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x715dc60)
                #3  0x000055bb492ff58c n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x718758c)
                #4  0x000055bb4927e0d0 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x71060d0)
                #5  0x000055bb492b906d n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x714106d)
                #6  0x000055bb492b90bb n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x71410bb)
                #7  0x000055bb492b9bd3 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x7141bd3)
                #8  0x000055bb492b99ed n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x71419ed)
                #9  0x000055bb492b98e7 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x71418e7)
                #10 0x000055bb492d64d5 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x715e4d5)
                #11 0x00007fbc40c9a97a start_thread (libc.so.6 + 0x9a97a)
                #12 0x00007fbc40d22d2c __clone3 (libc.so.6 + 0x122d2c)

                Stack trace of thread 223554:
                #0  0x00007fbc40c97389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007fbc40c99e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                #2  0x000055bb492d5aea n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x715daea)
                #3  0x000055bb492ff56e n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x718756e)
                #4  0x000055bb4927e0d0 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x71060d0)
                #5  0x000055bb4927e013 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x7106013)
                #6  0x000055bb492429fc n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x70ca9fc)
                #7  0x000055bb4929d589 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x7125589)
                #8  0x000055bb4926773c n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x70ef73c)
                #9  0x000055bb492c1038 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x7149038)
                #10 0x000055bb492c1241 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x7149241)
                #11 0x000055bb492d64d5 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x715e4d5)
                #12 0x00007fbc40c9a97a start_thread (libc.so.6 + 0x9a97a)
                #13 0x00007fbc40d22d2c __clone3 (libc.so.6 + 0x122d2c)

                Stack trace of thread 223553:
                #0  0x00007fbc40d231fa epoll_wait (libc.so.6 + 0x1231fa)
                #1  0x000055bb492fba26 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x7183a26)
                #2  0x000055bb492fb6f7 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x71836f7)
                #3  0x000055bb4929d589 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x7125589)
                #4  0x000055bb4926773c n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x70ef73c)
                #5  0x000055bb492c1038 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x7149038)
                #6  0x000055bb4782e200 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x56b6200)
                #7  0x000055bb492c1241 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x7149241)
                #8  0x000055bb492d64d5 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x715e4d5)
                #9  0x00007fbc40c9a97a start_thread (libc.so.6 + 0x9a97a)
                #10 0x00007fbc40d22d2c __clone3 (libc.so.6 + 0x122d2c)

                Stack trace of thread 223549:
                #0  0x00007fbc40d231fa epoll_wait (libc.so.6 + 0x1231fa)
                #1  0x000055bb492fba26 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x7183a26)
                #2  0x000055bb492fb6f7 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x71836f7)
                #3  0x000055bb4929d589 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x7125589)
                #4  0x000055bb4926773c n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x70ef73c)
                #5  0x000055bb492c1038 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x7149038)
                #6  0x000055bb492c1241 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x7149241)
                #7  0x000055bb492d64d5 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x715e4d5)
                #8  0x00007fbc40c9a97a start_thread (libc.so.6 + 0x9a97a)
                #9  0x00007fbc40d22d2c __clone3 (libc.so.6 + 0x122d2c)

                Stack trace of thread 223563:
                #0  0x00007fbc40c97389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007fbc40c99e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                #2  0x000055bb44ceedc9 uv_cond_wait (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x2b76dc9)
                #3  0x000055bb450bf926 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x2f47926)
                #4  0x000055bb450bcd2a n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x2f44d2a)
                #5  0x00007fbc40c9a97a start_thread (libc.so.6 + 0x9a97a)
                #6  0x00007fbc40d22d2c __clone3 (libc.so.6 + 0x122d2c)

                Stack trace of thread 223562:
                #0  0x00007fbc40d23010 epoll_pwait (libc.so.6 + 0x123010)
                #1  0x000055bb44cf3786 uv__io_poll (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x2b7b786)
                #2  0x000055bb44ce0c40 uv_run (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x2b68c40)
                #3  0x000055bb450bf741 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x2f47741)
                #4  0x00007fbc40c9a97a start_thread (libc.so.6 + 0x9a97a)
                #5  0x00007fbc40d22d2c __clone3 (libc.so.6 + 0x122d2c)

                Stack trace of thread 223565:
                #0  0x00007fbc40c97389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007fbc40c99e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                #2  0x000055bb44ceedc9 uv_cond_wait (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x2b76dc9)
                #3  0x000055bb450bf926 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x2f47926)
                #4  0x000055bb450bcd2a n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x2f44d2a)
                #5  0x00007fbc40c9a97a start_thread (libc.so.6 + 0x9a97a)
                #6  0x00007fbc40d22d2c __clone3 (libc.so.6 + 0x122d2c)

                Stack trace of thread 223564:
                #0  0x00007fbc40c97389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007fbc40c99e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                #2  0x000055bb44ceedc9 uv_cond_wait (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x2b76dc9)
                #3  0x000055bb450bf926 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x2f47926)
                #4  0x000055bb450bcd2a n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x2f44d2a)
                #5  0x00007fbc40c9a97a start_thread (libc.so.6 + 0x9a97a)
                #6  0x00007fbc40d22d2c __clone3 (libc.so.6 + 0x122d2c)

                Stack trace of thread 223566:
                #0  0x00007fbc40c97389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007fbc40ca3208 __new_sem_wait_slow64.constprop.0 (libc.so.6 + 0xa3208)
                #2  0x000055bb44ceebf2 uv_sem_wait (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x2b76bf2)
                #3  0x000055bb45223330 n/a (/nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron + 0x30ab330)
                #4  0x00007fbc40c9a97a start_thread (libc.so.6 + 0x9a97a)
                #5  0x00007fbc40d22d2c __clone3 (libc.so.6 + 0x122d2c)
                ELF object binary architecture: AMD x86-64
Refusing to dump core to tty (use shell redirection or specify --output).
```
