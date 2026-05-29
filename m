From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-workspaces: 2025.0.5296 -> 2025.1.5524-1
Date: Fri, 29 May 2026 09:15:22 +0000
Message-ID: <525435.c4573052492@nixpkgs.nixlore.dev>
In-Reply-To: <525435@nixpkgs.nixlore.dev>
References: <525435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525435#issuecomment-4573052492
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your help !

I added the missing libs and tweaked a bit, without luck so far. I hope we'll find a way to get it working at some point though.

Here's the issue I have when trying to connect:

```
PID: 4017623 (.dcvviewer-wrap)
           UID: 1000 (pol)
           GID: 100 (users)
        Signal: 6 (ABRT)
     Timestamp: Fri 2026-05-29 11:12:32 CEST (3s ago)
  Command Line: /usr/lib/x86_64-linux-gnu/workspacesclient/dcvviewer --log-level info --disable-prompt-reconnect --disable-quic-probe --connection-block-retry-attempts 30 --standalone
    Executable: /nix/store/9pyzam89nykr45x82n2dkp5x5b84qssy-workspacesclient-2025.1.5526-1/lib/x86_64-linux-gnu/workspacesclient/.dcvviewer-wrapped
 Control Group: /user.slice/user-1000.slice/user@1000.service/app.slice/app-org.kde.yakuake-436179.scope/tab(3980029).scope
          Unit: user@1000.service
     User Unit: app-org.kde.yakuake-436179.scope
         Slice: user-1000.slice
     Owner UID: 1000 (pol)
       Boot ID: a3bb66910e3a46f09c22de49b90aca75
    Machine ID: 3d9c5bce03c84ec78394ca851a5601eb
      Hostname: x1c
       Storage: /var/lib/systemd/coredump/core.\x2edcvviewer-wrap.1000.a3bb66910e3a46f09c22de49b90aca75.4017623.1780045952000000.zst (present)
  Size on Disk: 1.3M
       Message: Process 4017623 (.dcvviewer-wrap) of user 1000 dumped core.
                
                Module /nix/store/7gwd2kvkx1s369cwiv5z4x2xjxbppav6-libx11-1.8.13/lib/libX11.so.6.4.0 without build-id.
                Module /nix/store/n590v1dy33pmrqx9f9wdiq3bfmdyva7x-libepoxy-1.5.10/lib/libepoxy.so.0.0.0 without build-id.
                Module /nix/store/4781wd1wxa94p7xgxm06pzbdfz3i1x6i-ffmpeg-7.1.3-lib/lib/libavutil.so.59.39.100 without build-id.
                Module /nix/store/ax8m0gcfw5izxf8nx2qy4nj6vin1qfkj-cups-2.4.19-lib/lib/libcups.so.2 without build-id.
                Module /nix/store/4781wd1wxa94p7xgxm06pzbdfz3i1x6i-ffmpeg-7.1.3-lib/lib/libavcodec.so.61.19.101 without build-id.
                Module /nix/store/m5ippjl54sgjxg4zy1dq2vs2w3yqxy7s-libxi-1.8.2/lib/libXi.so.6.1.0 without build-id.
                Module /nix/store/jj27mc075js673vkgd8fy6xxr34n8n9i-libxcb-1.17.0/lib/libxcb.so.1.1.0 without build-id.
                Module /nix/store/h6brx9sabimc3q32imqa9i6nir2hml0l-libva-minimal-2.23.0/lib/libva.so.2.2300.0 without build-id.
                Module /nix/store/j5pf7byjv0ahvxcnkd5jsw481i82d7ng-libjpeg-turbo-3.1.4/lib/libturbojpeg.so.0.4.0 without build-id.
                Module /nix/store/bna7nscp43rhgs0bagykx272s2qphg6i-libfido2-1.17.0/lib/libfido2.so.1.17.0 without build-id.
                Module /nix/store/jj27mc075js673vkgd8fy6xxr34n8n9i-libxcb-1.17.0/lib/libxcb-dri3.so.0.1.0 without build-id.
                Module /nix/store/h6brx9sabimc3q32imqa9i6nir2hml0l-libva-minimal-2.23.0/lib/libva-drm.so.2.2300.0 without build-id.
                Module /nix/store/qshffsmymp4gvgjx6g9kblcr5k4ly95r-lz4-1.10.0-lib/lib/liblz4.so.1.10.0 without build-id.
                Module /nix/store/lzihymajr0ckwkvsqryqqyb9j9mw50zk-cyrus-sasl-2.1.28/lib/libsasl2.so.3.0.0 without build-id.
                Module /nix/store/6xlha31ld9ihzybvq3wqpjdkpcc7wc84-protobuf-c-1.5.2-lib/lib/libprotobuf-c.so.1.0.0 without build-id.
                Module /nix/store/wx85isidqdhvccbvdlsfq5aj5ff5k9n1-pcsclite-2.4.1-lib/lib/libpcsclite.so.1 without build-id.
                Module /nix/store/xyikkpwkyxx6syba3kfrr0h67ig5hwmn-gcc-15.2.0-libgcc/lib/libgcc_s.so.1 without build-id.
                Module /nix/store/2bnyj2q5if7xpbhsmw0ylxj9bwj98daf-pango-1.57.1/lib/libpango-1.0.so.0.5701.0 without build-id.
                Module /nix/store/2bnyj2q5if7xpbhsmw0ylxj9bwj98daf-pango-1.57.1/lib/libpangocairo-1.0.so.0.5701.0 without build-id.
                Module libatomic.so.1 without build-id.
                Module libgomp.so.1 without build-id.
                Module libGLdispatch.so.0 without build-id.
                Module libgmp.so.10 without build-id.
                Module libnettle.so.8 without build-id.
                Module libhogweed.so.6 without build-id.
                Module libtasn1.so.6 without build-id.
                Module libp11-kit.so.0 without build-id.
                Module libssp.so.0 without build-id.
                Module libnuma.so.1 without build-id.
                Module libogg.so.0 without build-id.
                Module libvmaf.so.3 without build-id.
                Module libstdc++.so.6 without build-id.
                Module libsoxr.so.0 without build-id.
                Module liblzo2.so.2 without build-id.
                Module libsharpyuv.so.0 without build-id.
                Module libzstd.so.1 without build-id.
                Module libLerc.so.4 without build-id.
                Module libdeflate.so.0 without build-id.
                Module libxml2.so.16 without build-id.
                Module libjson-glib-1.0.so.0 without build-id.
                Module libX11-xcb.so.1 without build-id.
                Module libGLX.so.0 without build-id.
                Module libEGL.so.1 without build-id.
                Module libdatrie.so.1 without build-id.
                Module libexpat.so.1 without build-id.
                Module libbz2.so.1 without build-id.
                Module libgraphite2.so.3 without build-id.
                Module libgnutls.so.30 without build-id.
                Module libavahi-client.so.3 without build-id.
                Module libavahi-common.so.3 without build-id.
                Module libXdmcp.so.6 without build-id.
                Module libXau.so.6 without build-id.
                Module libOpenCL.so.1 without build-id.
                Module libdrm.so.2 without build-id.
                Module libvdpau.so.1 without build-id.
                Module libxvidcore.so.4 without build-id.
                Module libx265.so.215 without build-id.
                Module libx264.so.164 without build-id.
                Module libwebp.so.7 without build-id.
                Module libvorbisenc.so.2 without build-id.
                Module libvorbis.so.0 without build-id.
                Module libtheoradec.so.2 without build-id.
                Module libtheoraenc.so.2 without build-id.
                Module libSvtAv1Enc.so.3 without build-id.
                Module libspeex.so.1 without build-id.
                Module libopus.so.0 without build-id.
                Module libopenjp2.so.7 without build-id.
                Module libmp3lame.so.0 without build-id.
                Module libaom.so.3 without build-id.
                Module libzvbi.so.0 without build-id.
                Module libdav1d.so.7 without build-id.
                Module liblzma.so.5 without build-id.
                Module libwebpmux.so.3 without build-id.
                Module libvpx.so.12 without build-id.
                Module libswresample.so.5 without build-id.
                Module libvulkan.so without build-id.
                Module libcbor.so.0.13 without build-id.
                Module liborc-0.4.so.0 without build-id.
                Module libunwind.so.8 without build-id.
                Module libbrotlicommon.so.1 without build-id.
                Module libidn2.so.0 without build-id.
                Module libunistring.so.5 without build-id.
                Module libz.so.1 without build-id.
                Module libXinerama.so.1 without build-id.
                Module libXrandr.so.2 without build-id.
                Module libXfixes.so.3 without build-id.
                Module libXdamage.so.1 without build-id.
                Module libXcursor.so.1 without build-id.
                Module libxkbcommon.so.0 without build-id.
                Module libjpeg.so.62 without build-id.
                Module libtiff.so.6 without build-id.
                Module libtinysparql-3.0.so.0 without build-id.
                Module libgraphene-1.0.so.0 without build-id.
                Module libgstplay-1.0.so.0 without build-id.
                Module libharfbuzz-subset.so.0 without build-id.
                Module libxcb-shm.so.0 without build-id.
                Module libxcb-render.so.0 without build-id.
                Module libXrender.so.1 without build-id.
                Module libXext.so.6 without build-id.
                Module libfreetype.so.6 without build-id.
                Module libpng16.so.16 without build-id.
                Module libthai.so.0 without build-id.
                Module libfribidi.so.0 without build-id.
                Module libfontconfig.so.1 without build-id.
                Module libharfbuzz.so.0 without build-id.
                Module libpangoft2-1.0.so.0 without build-id.
                Module libpcre2-8.so.0 without build-id.
                Module libffi.so.8 without build-id.
                Module libselinux.so.1 without build-id.
                Module libnghttp2.so.14 without build-id.
                Module libbrotlidec.so.1 without build-id.
                Module libpsl.so.5 without build-id.
                Stack trace of thread 4017623:
                #0  0x000079aeba89fdcc __pthread_kill_implementation (/nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/libc.so.6 + 0x9fdcc)
                #1  0x000079aeba84265e raise (/nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/libc.so.6 + 0x4265e)
                #2  0x000079aeba829350 abort (/nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/libc.so.6 + 0x29350)
                #3  0x000079aebbcc20ee _g_log_abort.cold (/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libglib-2.0.so.0.8800.1 + 0x240ee)
                #4  0x000079aebbd0dd7a g_log_default_handler (/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libglib-2.0.so.0.8800.1 + 0x6fd7a)
                #5  0x000079aebbd0e026 g_logv (/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libglib-2.0.so.0.8800.1 + 0x70026)
                #6  0x000079aebbd0e3bf g_log (/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libglib-2.0.so.0.8800.1 + 0x703bf)
                #7  0x000079aebbb1a095 g_settings_set_property (/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgio-2.0.so.0.8800.1 + 0x11a095)
                #8  0x000079aebd8a7568 object_set_property (/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0.8800.1 + 0x1d568)
                #9  0x000079aebd8aa0e8 g_object_new_internal.part.0 (/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0.8800.1 + 0x200e8)
                #10 0x000079aebd8ac2bb g_object_new_valist (/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0.8800.1 + 0x222bb)
                #11 0x000079aebd8ac66b g_object_new (/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0.8800.1 + 0x2266b)
                #12 0x00005cb209262a93 _ZN3gio4auto8settings8Settings3new17h44a21120f6a1b4cfE (/nix/store/9pyzam89nykr45x82n2dkp5x5b84qssy-workspacesclient-2025.1.5526-1/lib/x86_64-linux-gnu/workspacesclient/.dcvviewer-wrapped + 0x990a93)
                #13 0x00005cb208ed4fe4 n/a (/nix/store/9pyzam89nykr45x82n2dkp5x5b84qssy-workspacesclient-2025.1.5526-1/lib/x86_64-linux-gnu/workspacesclient/.dcvviewer-wrapped + 0x602fe4)
                #14 0x00005cb208e58317 n/a (/nix/store/9pyzam89nykr45x82n2dkp5x5b84qssy-workspacesclient-2025.1.5526-1/lib/x86_64-linux-gnu/workspacesclient/.dcvviewer-wrapped + 0x586317)
                #15 0x000079aebd8aa10a g_object_new_internal.part.0 (/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0.8800.1 + 0x2010a)
                #16 0x000079aebd8ab67c g_object_new_with_properties (/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0.8800.1 + 0x2167c)
                #17 0x00005cb2092bf5f6 _ZN4glib6object6Object12new_internal17hcae4e35e2092c96bE (/nix/store/9pyzam89nykr45x82n2dkp5x5b84qssy-workspacesclient-2025.1.5526-1/lib/x86_64-linux-gnu/workspacesclient/.dcvviewer-wrapped + 0x9ed5f6)
                #18 0x00005cb208e4de6f n/a (/nix/store/9pyzam89nykr45x82n2dkp5x5b84qssy-workspacesclient-2025.1.5526-1/lib/x86_64-linux-gnu/workspacesclient/.dcvviewer-wrapped + 0x57be6f)
                #19 0x00005cb208eed18b n/a (/nix/store/9pyzam89nykr45x82n2dkp5x5b84qssy-workspacesclient-2025.1.5526-1/lib/x86_64-linux-gnu/workspacesclient/.dcvviewer-wrapped + 0x61b18b)
                #20 0x00005cb208f52146 n/a (/nix/store/9pyzam89nykr45x82n2dkp5x5b84qssy-workspacesclient-2025.1.5526-1/lib/x86_64-linux-gnu/workspacesclient/.dcvviewer-wrapped + 0x680146)
                #21 0x00005cb208f41dac n/a (/nix/store/9pyzam89nykr45x82n2dkp5x5b84qssy-workspacesclient-2025.1.5526-1/lib/x86_64-linux-gnu/workspacesclient/.dcvviewer-wrapped + 0x66fdac)
                #22 0x00005cb209306994 _ZN3std2rt19lang_start_internal17ha8ef919ae4984948E (/nix/store/9pyzam89nykr45x82n2dkp5x5b84qssy-workspacesclient-2025.1.5526-1/lib/x86_64-linux-gnu/workspacesclient/.dcvviewer-wrapped + 0xa34994)
                #23 0x00005cb208eef7f4 main (/nix/store/9pyzam89nykr45x82n2dkp5x5b84qssy-workspacesclient-2025.1.5526-1/lib/x86_64-linux-gnu/workspacesclient/.dcvviewer-wrapped + 0x61d7f4)
                #24 0x000079aeba82b285 __libc_start_call_main (/nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/libc.so.6 + 0x2b285)
                #25 0x000079aeba82b338 __libc_start_main@@GLIBC_2.34 (/nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/libc.so.6 + 0x2b338)
                #26 0x00005cb208e336a5 _start (/nix/store/9pyzam89nykr45x82n2dkp5x5b84qssy-workspacesclient-2025.1.5526-1/lib/x86_64-linux-gnu/workspacesclient/.dcvviewer-wrapped + 0x5616a5)
                ELF object binary architecture: AMD x86-64
```
