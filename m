From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] v4l related changes
Date: Sun, 11 Jan 2026 19:09:53 +0000
Message-ID: <452012.c3735472740@nixpkgs.nixlore.dev>
In-Reply-To: <452012@nixpkgs.nixlore.dev>
References: <452012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452012#issuecomment-3735472740
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If the purpose is to reduce runtime closure size due to unecessary deps between two use-cases of a package, the idiomatic solution is to stuff them in separate outputs like `bin` and `lib`.

I attempted doing that on this branch: https://github.com/imnotpoz/nixpkgs/tree/v4l-utils-outputs-test
(this commit specifically: https://github.com/imnotpoz/nixpkgs/commit/f8565fdcb2a1dfd60a87b0cca5663db5dc817536)

I'm getting the following error with e.g. `linphonePackages.mediastreamer2`:

`nix-build -A linphonePackages.mediastreamer2` log
```
~/Forks/nixpkgs on  v4l-utils-outputs-test ❯ nix-build -A linphonePackages.mediastreamer2
these 13 derivations will be built:
  /nix/store/bh2b5i0nkicqmvd6yhgca7pvafri7p9r-ffmpeg-headless-8.0.drv
  /nix/store/01qm140bm5x4cmcjbi1v5cpsgly8jz9h-chromaprint-1.6.0.drv
  /nix/store/gba46gi9c1ynf6sb958fp9jvq3bxkwb7-pipewire-1.4.9.drv
  /nix/store/vg6nk5nlqkfssfnmq7krslba0f2977b0-openal-soft-1.24.3.drv
  /nix/store/3p1ad7y5ngwhba0dh2dj0kcaa477klxr-gst-plugins-bad-1.26.5.drv
  /nix/store/3pw6x5spfb5pmyqgrzzbrgk9kzravm6i-gtk4-4.20.3.drv
  /nix/store/p6ilb4pcf1pkvchw4inmbd19q9dlz14y-libadwaita-1.8.2.drv
  /nix/store/v48fqniaw5skrqf7dg8qccd8d1mk5p5m-wrap-gapps-hook.drv
  /nix/store/nhcnx0ak4aiw02ifahhz90yfbm86li7z-zenity-4.2.1.drv
  /nix/store/lmd1y05q4c3mqdzi29w5jxk00xrbyk3a-sdl3-3.2.28.drv
  /nix/store/cq8svryjn008jh2xmyzgxs3kxj8j6aa1-sdl2-compat-2.32.60.drv
  /nix/store/27amzaf6jimwmvv4macyw403hhid5xib-ffmpeg-4.4.6.drv
  /nix/store/vh8kvsqrbhm563haycfbq2v49b3j13a9-mediastreamer2-5.4.48.drv
building '/nix/store/bh2b5i0nkicqmvd6yhgca7pvafri7p9r-ffmpeg-headless-8.0.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/bdg4l222bdlpi380waffxyiwrjlf25s1-ffmpeg
source root is ffmpeg
Running phase: patchPhase
applying patch /nix/store/8ysv026pzkq2rab89wfvz4sf91ddqdv3-nvccflags-cpp14.patch
patching file configure
Hunk #1 succeeded at 6892 (offset 150 lines).
applying patch /nix/store/6v7njhg0nxy4lhs892fmg94rmygvdk0h-add-av_stream_get_first_dts-for-chromium.patch
patching file libavformat/avformat.h
Hunk #1 succeeded at 1179 with fuzz 2 (offset 51 lines).
patching file libavformat/mux_utils.c
Hunk #1 succeeded at 29 with fuzz 2 (offset -8 lines).
applying patch /nix/store/hbns6pivllaq58f4i4n5m5nbffsjcaxd-lcevcdec-4.0.0-compat.patch
patching file configure
Hunk #1 succeeded at 7067 (offset 2 lines).
patching file libavcodec/lcevcdec.c
patching file libavfilter/vf_lcevc.c
patching script interpreter paths in .
./compat/solaris/make_sunver.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/0gfsfmgbyy35akc4waha0cq3gf6xan1r-perl-5.42.0/bin/perl"
./compat/windows/makedef: interpreter directive changed from "#!/bin/sh" to "/nix/store/q1lr86rzsxxbbqdz8m6bcv94saaz8wlv-bash-5.3p3/bin/sh"
./compat/windows/mslink: interpreter directive changed from "#!/bin/sh" to "/nix/store/q1lr86rzsxxbbqdz8m6bcv94saaz8wlv-bash-5.3p3/bin/sh"
./compat/windows/mswindres: interpreter directive changed from "#!/bin/sh" to "/nix/store/q1lr86rzsxxbbqdz8m6bcv94saaz8wlv-bash-5.3p3/bin/sh"
./doc/doxy-wrapper.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/q1lr86rzsxxbbqdz8m6bcv94saaz8wlv-bash-5.3p3/bin/sh"
./doc/texi2pod.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/0gfsfmgbyy35akc4waha0cq3gf6xan1r-perl-5.42.0/bin/perl"
./doc/texidep.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/0gfsfmgbyy35akc4waha0cq3gf6xan1r-perl-5.42.0/bin/perl"
./ffbuild/version.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/q1lr86rzsxxbbqdz8m6bcv94saaz8wlv-bash-5.3p3/bin/sh"
./ffbuild/libversion.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/q1lr86rzsxxbbqdz8m6bcv94saaz8wlv-bash-5.3p3/bin/sh"
./ffbuild/pkgconfig_generate.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/q1lr86rzsxxbbqdz8m6bcv94saaz8wlv-bash-5.3p3/bin/sh"
./tests/fate/source-check.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/q1lr86rzsxxbbqdz8m6bcv94saaz8wlv-bash-5.3p3/bin/sh"
./tests/fate-run.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/q1lr86rzsxxbbqdz8m6bcv94saaz8wlv-bash-5.3p3/bin/sh"
./tests/fate.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/q1lr86rzsxxbbqdz8m6bcv94saaz8wlv-bash-5.3p3/bin/sh"
./tests/copycooker.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/q1lr86rzsxxbbqdz8m6bcv94saaz8wlv-bash-5.3p3/bin/sh"
./tools/compare-cvelists.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/q1lr86rzsxxbbqdz8m6bcv94saaz8wlv-bash-5.3p3/bin/bash"
./tools/dvd2concat: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/0gfsfmgbyy35akc4waha0cq3gf6xan1r-perl-5.42.0/bin/perl"
./tools/gen-rc: interpreter directive changed from "#!/bin/sh" to "/nix/store/q1lr86rzsxxbbqdz8m6bcv94saaz8wlv-bash-5.3p3/bin/sh"
./tools/general_assembly.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/0gfsfmgbyy35akc4waha0cq3gf6xan1r-perl-5.42.0/bin/perl"
./tools/merge-all-source-plugins: interpreter directive changed from "#!/bin/sh" to "/nix/store/q1lr86rzsxxbbqdz8m6bcv94saaz8wlv-bash-5.3p3/bin/sh"
./tools/patcheck: interpreter directive changed from "#!/bin/sh" to "/nix/store/q1lr86rzsxxbbqdz8m6bcv94saaz8wlv-bash-5.3p3/bin/sh"
./tools/source2c: interpreter directive changed from "#!/bin/sh" to "/nix/store/q1lr86rzsxxbbqdz8m6bcv94saaz8wlv-bash-5.3p3/bin/sh"
./tools/target_dec_fate.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/q1lr86rzsxxbbqdz8m6bcv94saaz8wlv-bash-5.3p3/bin/sh"
./tools/bisect-create: interpreter directive changed from "#!/bin/sh" to "/nix/store/q1lr86rzsxxbbqdz8m6bcv94saaz8wlv-bash-5.3p3/bin/sh"
./tools/clean-diff: interpreter directive changed from "#!/bin/sh" to "/nix/store/q1lr86rzsxxbbqdz8m6bcv94saaz8wlv-bash-5.3p3/bin/sh"
./tools/make_chlayout_test: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/0gfsfmgbyy35akc4waha0cq3gf6xan1r-perl-5.42.0/bin/perl"
./tools/missing_codec_desc: interpreter directive changed from "#!/bin/sh" to "/nix/store/q1lr86rzsxxbbqdz8m6bcv94saaz8wlv-bash-5.3p3/bin/sh"
./tools/murge: interpreter directive changed from "#!/bin/sh" to "/nix/store/q1lr86rzsxxbbqdz8m6bcv94saaz8wlv-bash-5.3p3/bin/sh"
./tools/plotframes: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/0gfsfmgbyy35akc4waha0cq3gf6xan1r-perl-5.42.0/bin/perl"
./tools/unwrap-diff: interpreter directive changed from "#!/bin/sh" to "/nix/store/q1lr86rzsxxbbqdz8m6bcv94saaz8wlv-bash-5.3p3/bin/sh"
./configure.orig: interpreter directive changed from "#!/bin/sh" to "/nix/store/q1lr86rzsxxbbqdz8m6bcv94saaz8wlv-bash-5.3p3/bin/sh"
./configure: interpreter directive changed from "#!/bin/sh" to "/nix/store/q1lr86rzsxxbbqdz8m6bcv94saaz8wlv-bash-5.3p3/bin/sh"
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
patching script interpreter paths in ./configure
configure flags: --disable-static --prefix=/nix/store/q4945s1zvp06v09p5cw2xml2npycfy8g-ffmpeg-headless-8.0 --target_os=linux --arch=aarch64 --pkg-config=pkg-config --enable-gpl --enable-version3 --disable-nonfree --disable-static --enable-shared --enable-pic --disable-thumb --disable-small --enable-runtime-cpudetect --disable-gray --enable-swscale-alpha --enable-hardcoded-tables --enable-safe-bitstream-reader --enable-pthreads --disable-w32threads --disable-os2threads --enable-network --enable-pixelutils --datadir=/nix/store/g7vcl4l8hp6jigxw06b13n9pzh0kd35b-ffmpeg-headless-8.0-data/share/ffmpeg --enable-ffmpeg --disable-ffplay --enable-ffprobe --bindir=/nix/store/gkz6sdrhzk2kf8sxfn8gpw2536jhr940-ffmpeg-headless-8.0-bin/bin --enable-avcodec --enable-avdevice --enable-avfilter --enable-avformat --enable-avutil --enable-swresample --enable-swscale --libdir=/nix/store/gly4sfmdp8iv7nyh60qbw4j572785wd6-ffmpeg-headless-8.0-lib/lib --incdir=/nix/store/zrqhkm3nhn8n65q5v71pckkik0qk7397-ffmpeg-headless-8.0-dev/include --enable-doc --enable-htmlpages --enable-manpages --mandir=/nix/store/d40zyj14apswby8hhmrichj8gcpn3z5d-ffmpeg-headless-8.0-man/share/man --enable-podpages --enable-txtpages --docdir=/nix/store/8lxd4sxi2jf7gahyw4yczfgg1yq83ynp-ffmpeg-headless-8.0-doc/share/doc/ffmpeg --enable-alsa --disable-amf --enable-libaom --disable-libaribb24 --disable-libaribcaption --enable-libass --disable-avisynth --enable-libbluray --disable-libbs2b --enable-bzlib --disable-libcaca --disable-libcdio --disable-libcelt --disable-chromaprint --disable-libcodec2 --disable-cuda --enable-cuda-llvm --disable-cuda-nvcc --enable-cuvid --enable-libdav1d --disable-libdavs2 --disable-libdc1394 --enable-libdrm --disable-libdvdnav --disable-libdvdread --disable-libfdk-aac --enable-ffnvcodec --disable-libflite --enable-fontconfig --enable-libfontconfig --enable-libfreetype --disable-frei0r --enable-libfribidi --disable-libgme --enable-gmp --enable-gnutls --disable-libgsm --enable-libharfbuzz --enable-iconv --disable-libilbc --disable-libjack --disable-libjxl --disable-libkvazaar --disable-ladspa --disable-liblc3 --disable-liblcevc-dec --disable-lcms2 --enable-lzma --disable-metal --disable-libmfx --disable-libmodplug --enable-libmp3lame --disable-libmysofa --disable-libnpp --enable-nvdec --enable-nvenc --disable-openal --enable-liboapv --enable-opencl --disable-libopencore-amrnb --disable-libopencore-amrwb --disable-opengl --disable-libopenh264 --enable-libopenjpeg --enable-libopenmpt --enable-libopus --disable-libplacebo --disable-libpulse --disable-libqrencode --disable-libquirc --disable-librav1e --enable-librist --disable-librtmp --disable-librubberband --disable-libsmbclient --disable-sdl2 --disable-libshaderc --disable-libshine --disable-libsnappy --enable-libsoxr --enable-libspeex --enable-libsrt --enable-libssh --disable-librsvg --enable-libsvtav1 --disable-libtensorflow --enable-libtheora --disable-libtwolame --disable-libuavs3d --enable-libv4l2 --enable-v4l2-m2m --enable-vaapi --disable-vdpau --disable-libvpl --enable-libvidstab --disable-libvmaf --disable-libvo-amrwbenc --enable-libvorbis --enable-libvpx --enable-vulkan --disable-libvvenc --enable-libwebp --disable-whisper --enable-libx264 --enable-libx265 --disable-libxavs --disable-libxavs2 --disable-libxcb --disable-libxcb-shape --disable-libxcb-shm --disable-libxcb-xfixes --disable-libxevd --disable-libxeve --disable-xlib --enable-libxml2 --enable-libxvid --enable-libzimg --enable-zlib --disable-libzmq --enable-libzvbi --disable-debug --enable-optimizations --disable-extra-warnings --disable-stripping
ERROR: libv4l2 not found using pkg-config

If you think configure made a mistake, make sure you are using the latest
version from Git.  If the latest version fails, report the problem to the
ffmpeg-user@ffmpeg.org mailing list or IRC #ffmpeg on irc.libera.chat.
Include the log file "ffbuild/config.log" produced by configure as this will help
solve the problem.
error: Cannot build '/nix/store/bh2b5i0nkicqmvd6yhgca7pvafri7p9r-ffmpeg-headless-8.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/8lxd4sxi2jf7gahyw4yczfgg1yq83ynp-ffmpeg-headless-8.0-doc
         /nix/store/d40zyj14apswby8hhmrichj8gcpn3z5d-ffmpeg-headless-8.0-man
         /nix/store/g7vcl4l8hp6jigxw06b13n9pzh0kd35b-ffmpeg-headless-8.0-data
         /nix/store/gkz6sdrhzk2kf8sxfn8gpw2536jhr940-ffmpeg-headless-8.0-bin
         /nix/store/gly4sfmdp8iv7nyh60qbw4j572785wd6-ffmpeg-headless-8.0-lib
         /nix/store/q4945s1zvp06v09p5cw2xml2npycfy8g-ffmpeg-headless-8.0
         /nix/store/zrqhkm3nhn8n65q5v71pckkik0qk7397-ffmpeg-headless-8.0-dev
       Last 25 log lines:
       > ./tools/general_assembly.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/0gfsfmgbyy35akc4waha0cq3gf6xan1r-perl-5.42.0/bin/perl"
       > ./tools/merge-all-source-plugins: interpreter directive changed from "#!/bin/sh" to "/nix/store/q1lr86rzsxxbbqdz8m6bcv94saaz8wlv-bash-5.3p3/bin/sh"
       > ./tools/patcheck: interpreter directive changed from "#!/bin/sh" to "/nix/store/q1lr86rzsxxbbqdz8m6bcv94saaz8wlv-bash-5.3p3/bin/sh"
       > ./tools/source2c: interpreter directive changed from "#!/bin/sh" to "/nix/store/q1lr86rzsxxbbqdz8m6bcv94saaz8wlv-bash-5.3p3/bin/sh"
       > ./tools/target_dec_fate.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/q1lr86rzsxxbbqdz8m6bcv94saaz8wlv-bash-5.3p3/bin/sh"
       > ./tools/bisect-create: interpreter directive changed from "#!/bin/sh" to "/nix/store/q1lr86rzsxxbbqdz8m6bcv94saaz8wlv-bash-5.3p3/bin/sh"
       > ./tools/clean-diff: interpreter directive changed from "#!/bin/sh" to "/nix/store/q1lr86rzsxxbbqdz8m6bcv94saaz8wlv-bash-5.3p3/bin/sh"
       > ./tools/make_chlayout_test: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/0gfsfmgbyy35akc4waha0cq3gf6xan1r-perl-5.42.0/bin/perl"
       > ./tools/missing_codec_desc: interpreter directive changed from "#!/bin/sh" to "/nix/store/q1lr86rzsxxbbqdz8m6bcv94saaz8wlv-bash-5.3p3/bin/sh"
       > ./tools/murge: interpreter directive changed from "#!/bin/sh" to "/nix/store/q1lr86rzsxxbbqdz8m6bcv94saaz8wlv-bash-5.3p3/bin/sh"
       > ./tools/plotframes: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/0gfsfmgbyy35akc4waha0cq3gf6xan1r-perl-5.42.0/bin/perl"
       > ./tools/unwrap-diff: interpreter directive changed from "#!/bin/sh" to "/nix/store/q1lr86rzsxxbbqdz8m6bcv94saaz8wlv-bash-5.3p3/bin/sh"
       > ./configure.orig: interpreter directive changed from "#!/bin/sh" to "/nix/store/q1lr86rzsxxbbqdz8m6bcv94saaz8wlv-bash-5.3p3/bin/sh"
       > ./configure: interpreter directive changed from "#!/bin/sh" to "/nix/store/q1lr86rzsxxbbqdz8m6bcv94saaz8wlv-bash-5.3p3/bin/sh"
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > patching script interpreter paths in ./configure
       > configure flags: --disable-static --prefix=/nix/store/q4945s1zvp06v09p5cw2xml2npycfy8g-ffmpeg-headless-8.0 --target_os=linux --arch=aarch64 --pkg-config=pkg-config --enable-gpl --enable-version3 --disable-nonfree --disable-static --enable-shared --enable-pic --disable-thumb --disable-small --enable-runtime-cpudetect --disable-gray --enable-swscale-alpha --enable-hardcoded-tables --enable-safe-bitstream-reader --enable-pthreads --disable-w32threads --disable-os2threads --enable-network --enable-pixelutils --datadir=/nix/store/g7vcl4l8hp6jigxw06b13n9pzh0kd35b-ffmpeg-headless-8.0-data/share/ffmpeg --enable-ffmpeg --disable-ffplay --enable-ffprobe --bindir=/nix/store/gkz6sdrhzk2kf8sxfn8gpw2536jhr940-ffmpeg-headless-8.0-bin/bin --enable-avcodec --enable-avdevice --enable-avfilter --enable-avformat --enable-avutil --enable-swresample --enable-swscale --libdir=/nix/store/gly4sfmdp8iv7nyh60qbw4j572785wd6-ffmpeg-headless-8.0-lib/lib --incdir=/nix/store/zrqhkm3nhn8n65q5v71pckkik0qk7397-ffmpeg-headless-8.0-dev/include --enable-doc --enable-htmlpages --enable-manpages --mandir=/nix/store/d40zyj14apswby8hhmrichj8gcpn3z5d-ffmpeg-headless-8.0-man/share/man --enable-podpages --enable-txtpages --docdir=/nix/store/8lxd4sxi2jf7gahyw4yczfgg1yq83ynp-ffmpeg-headless-8.0-doc/share/doc/ffmpeg --enable-alsa --disable-amf --enable-libaom --disable-libaribb24 --disable-libaribcaption --enable-libass --disable-avisynth --enable-libbluray --disable-libbs2b --enable-bzlib --disable-libcaca --disable-libcdio --disable-libcelt --disable-chromaprint --disable-libcodec2 --disable-cuda --enable-cuda-llvm --disable-cuda-nvcc --enable-cuvid --enable-libdav1d --disable-libdavs2 --disable-libdc1394 --enable-libdrm --disable-libdvdnav --disable-libdvdread --disable-libfdk-aac --enable-ffnvcodec --disable-libflite --enable-fontconfig --enable-libfontconfig --enable-libfreetype --disable-frei0r --enable-libfribidi --disable-libgme --enable-gmp --enable-gnutls --disable-libgsm --enable-libharfbuzz --enable-iconv --disable-libilbc --disable-libjack --disable-libjxl --disable-libkvazaar --disable-ladspa --disable-liblc3 --disable-liblcevc-dec --disable-lcms2 --enable-lzma --disable-metal --disable-libmfx --disable-libmodplug --enable-libmp3lame --disable-libmysofa --disable-libnpp --enable-nvdec --enable-nvenc --disable-openal --enable-liboapv --enable-opencl --disable-libopencore-amrnb --disable-libopencore-amrwb --disable-opengl --disable-libopenh264 --enable-libopenjpeg --enable-libopenmpt --enable-libopus --disable-libplacebo --disable-libpulse --disable-libqrencode --disable-libquirc --disable-librav1e --enable-librist --disable-librtmp --disable-librubberband --disable-libsmbclient --disable-sdl2 --disable-libshaderc --disable-libshine --disable-libsnappy --enable-libsoxr --enable-libspeex --enable-libsrt --enable-libssh --disable-librsvg --enable-libsvtav1 --disable-libtensorflow --enable-libtheora --disable-libtwolame --disable-libuavs3d --enable-libv4l2 --enable-v4l2-m2m --enable-vaapi --disable-vdpau --disable-libvpl --enable-libvidstab --disable-libvmaf --disable-libvo-amrwbenc --enable-libvorbis --enable-libvpx --enable-vulkan --disable-libvvenc --enable-libwebp --disable-whisper --enable-libx264 --enable-libx265 --disable-libxavs --disable-libxavs2 --disable-libxcb --disable-libxcb-shape --disable-libxcb-shm --disable-libxcb-xfixes --disable-libxevd --disable-libxeve --disable-xlib --enable-libxml2 --enable-libxvid --enable-libzimg --enable-zlib --disable-libzmq --enable-libzvbi --disable-debug --enable-optimizations --disable-extra-warnings --disable-stripping
       > ERROR: libv4l2 not found using pkg-config
       >
       > If you think configure made a mistake, make sure you are using the latest
       > version from Git.  If the latest version fails, report the problem to the
       > ffmpeg-user@ffmpeg.org mailing list or IRC #ffmpeg on irc.libera.chat.
       > Include the log file "ffbuild/config.log" produced by configure as this will help
       > solve the problem.
       For full logs, run:
         nix log /nix/store/bh2b5i0nkicqmvd6yhgca7pvafri7p9r-ffmpeg-headless-8.0.drv
error: Cannot build '/nix/store/01qm140bm5x4cmcjbi1v5cpsgly8jz9h-chromaprint-1.6.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/0wads2zyyfi06blp203l0bcmf77vpmm8-chromaprint-1.6.0
error: Cannot build '/nix/store/gba46gi9c1ynf6sb958fp9jvq3bxkwb7-pipewire-1.4.9.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/1197ysimiz041wzxdb3sxcqr335zb910-pipewire-1.4.9-dev
         /nix/store/53f2ch9frzhxswx3h08w141czw5hgspr-pipewire-1.4.9-man
         /nix/store/66xwk5blyfplwpax6zll1k1ly46asibg-pipewire-1.4.9-doc
         /nix/store/apax5azgw4rc7pjlb0i9dhb57aw92l9h-pipewire-1.4.9
         /nix/store/b02h1vv9diy28iqc0aa2pbv94gakghs3-pipewire-1.4.9-installedTests
         /nix/store/jl1pb3llqcl8yswyss064xn17qvdmmlg-pipewire-1.4.9-jack
error: Cannot build '/nix/store/lmd1y05q4c3mqdzi29w5jxk00xrbyk3a-sdl3-3.2.28.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/7lmsnzbsxs95fmmjid3d9vyfbkfjyw63-sdl3-3.2.28-dev
         /nix/store/88sp349aw96ws2ysq6i8fh4vx8p06r34-sdl3-3.2.28-lib
         /nix/store/j38slqnj19k04qbw1rkk6ysym411xjyx-sdl3-3.2.28-installedTests
         /nix/store/j7skfxnbb54kxd6arfyw2dzxmzk8nwyx-sdl3-3.2.28
error: Cannot build '/nix/store/cq8svryjn008jh2xmyzgxs3kxj8j6aa1-sdl2-compat-2.32.60.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/3yrzl9qwz078qvcr9g1qg7g5md0ndrqp-sdl2-compat-2.32.60
         /nix/store/xw45qyr38iq69kffhm0bg2f24qvmkqjl-sdl2-compat-2.32.60-dev
error: Cannot build '/nix/store/27amzaf6jimwmvv4macyw403hhid5xib-ffmpeg-4.4.6.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/iz82la7mgx84m9j3c8q68cdb9lysjx35-ffmpeg-4.4.6-bin
         /nix/store/rsmfdi4jlnh6vxzkr35pd335rwifgszx-ffmpeg-4.4.6
         /nix/store/sck7mk9al4czcfjmc80f6rnfibhkx5pv-ffmpeg-4.4.6-data
         /nix/store/v0wipf0dyc7i8b4377famq8lfz7d9jsi-ffmpeg-4.4.6-dev
         /nix/store/xgy5i4p1d4xw7is5i45k71vkirasr5fp-ffmpeg-4.4.6-lib
error: Cannot build '/nix/store/vh8kvsqrbhm563haycfbq2v49b3j13a9-mediastreamer2-5.4.48.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/l7410srhcddhy557vjqw6nvg3by3qyci-mediastreamer2-5.4.48
```
this issue can be replicated with `nix-shell`:
```
~/Forks/nixpkgs on  v4l-utils-outputs-test ❯ nix-build -A v4l-utils
/nix/store/r67iykkk6bsbjs1lmjnvq5nijdxk0m8p-v4l-utils-1.32.0
~/Forks/nixpkgs on  v4l-utils-outputs-test ❯ nix-build -A v4l-utils.lib
/nix/store/bsdamgfavphahm5m9h6gk1pxbgsymw4g-v4l-utils-1.32.0-lib
~/Forks/nixpkgs on  v4l-utils-outputs-test ❯ tree result*
result
├── bin
│   ├── cec-compliance
│   ├── cec-ctl
│   ├── cec-follower
│   ├── cx18-ctl
│   ├── decode_tm6000
│   ├── dvb-fe-tool
│   ├── dvb-format-convert
│   ├── dvbv5-daemon
│   ├── dvbv5-scan
│   ├── dvbv5-zap
│   ├── edid-decode
│   ├── ir-ctl
│   ├── ir-keytable
│   ├── ivtv-ctl
│   ├── media-ctl
│   ├── qv4l2
│   ├── qvidcap
│   ├── rds-ctl
│   ├── v4l2-compliance
│   ├── v4l2-ctl
│   ├── v4l2-dbg
│   ├── v4l2-sysfs-path
│   └── v4l2-tracer
├── etc
│   ├── rc_keymaps
│   │   └── protocols
│   └── rc_maps.cfg
├── lib
│   └── udev
│       ├── rc_keymaps
│       │   ├── adstech_dvb_t_pci.toml
│       │   ├── af9005.toml
│       │   ├── alink_dtu_m.toml
│       │   ├── allwinner_ba10_tv_box.toml
│       │   ├── allwinner_i12_a20_tv_box.toml
│       │   ├── anysee.toml
│       │   ├── apac_viewcomp.toml
│       │   ├── astrometa_t2hybrid.toml
│       │   ├── asus_pc39.toml
│       │   ├── asus_ps3_100.toml
│       │   ├── ati_tv_wonder_hd_600.toml
│       │   ├── ati_x10.toml
│       │   ├── avermedia_a16d.toml
│       │   ├── avermedia_cardbus.toml
│       │   ├── avermedia_dvbt.toml
│       │   ├── avermedia_m135a.toml
│       │   ├── avermedia_m733a_rm_k6.toml
│       │   ├── avermedia_rm_ks.toml
│       │   ├── avermedia.toml
│       │   ├── avertv_303.toml
│       │   ├── az6027.toml
│       │   ├── azurewave_ad_tu700.toml
│       │   ├── beelink_gs1.toml
│       │   ├── beelink_mxiii.toml
│       │   ├── behold_columbus.toml
│       │   ├── behold.toml
│       │   ├── budget_ci_old.toml
│       │   ├── cec.toml
│       │   ├── cinergy_1400.toml
│       │   ├── cinergyt2.toml
│       │   ├── cinergy.toml
│       │   ├── ct_90405.toml
│       │   ├── d680_dmb.toml
│       │   ├── delock_61959.toml
│       │   ├── dib0700_nec.toml
│       │   ├── dib0700_rc5.toml
│       │   ├── dibusb.toml
│       │   ├── digitalnow_tinytwin.toml
│       │   ├── digittrade.toml
│       │   ├── digitv.toml
│       │   ├── dish_network.toml
│       │   ├── dm1105_nec.toml
│       │   ├── dntv_live_dvbt_pro.toml
│       │   ├── dntv_live_dvb_t.toml
│       │   ├── dreambox.toml
│       │   ├── dtt200u.toml
│       │   ├── dvbsky.toml
│       │   ├── dvico_mce.toml
│       │   ├── dvico_portable.toml
│       │   ├── empty.toml
│       │   ├── em_terratec.toml
│       │   ├── encore_enltv2.toml
│       │   ├── encore_enltv_fm53.toml
│       │   ├── encore_enltv.toml
│       │   ├── evga_indtube.toml
│       │   ├── eztv.toml
│       │   ├── flydvb.toml
│       │   ├── flyvideo.toml
│       │   ├── fusionhdtv_mce.toml
│       │   ├── gadmei_rm008z.toml
│       │   ├── geekbox.toml
│       │   ├── genius_tvgo_a11mce.toml
│       │   ├── gotview7135.toml
│       │   ├── hauppauge.toml
│       │   ├── haupp.toml
│       │   ├── hisi_poplar.toml
│       │   ├── hisi_tv_demo.toml
│       │   ├── imon_mce.toml
│       │   ├── imon_pad.toml
│       │   ├── imon_rsc.toml
│       │   ├── iodata_bctv7e.toml
│       │   ├── it913x_v1.toml
│       │   ├── it913x_v2.toml
│       │   ├── kaiomy.toml
│       │   ├── khadas.toml
│       │   ├── khamsin.toml
│       │   ├── kii_pro.toml
│       │   ├── kworld_315u.toml
│       │   ├── kworld_pc150u.toml
│       │   ├── kworld_plus_tv_analog.toml
│       │   ├── leadtek_y04g0051.toml
│       │   ├── lme2510.toml
│       │   ├── manli.toml
│       │   ├── mce_keyboard.toml
│       │   ├── mecool_kiii_pro.toml
│       │   ├── mecool_kii_pro.toml
│       │   ├── medion_x10_digitainer.toml
│       │   ├── medion_x10_or2x.toml
│       │   ├── medion_x10.toml
│       │   ├── megasky.toml
│       │   ├── minix_neo.toml
│       │   ├── msi_digivox_iii.toml
│       │   ├── msi_digivox_ii.toml
│       │   ├── msi_tvanywhere_plus.toml
│       │   ├── msi_tvanywhere.toml
│       │   ├── mygica_utv3.toml
│       │   ├── nebula.toml
│       │   ├── nec_terratec_cinergy_xs.toml
│       │   ├── norwood.toml
│       │   ├── npgtech.toml
│       │   ├── odroid.toml
│       │   ├── opera1.toml
│       │   ├── pctv_sedna.toml
│       │   ├── pine64.toml
│       │   ├── pinnacle310e.toml
│       │   ├── pinnacle_color.toml
│       │   ├── pinnacle_grey.toml
│       │   ├── pinnacle_pctv_hd.toml
│       │   ├── pixelview_002t.toml
│       │   ├── pixelview_mk12.toml
│       │   ├── pixelview_new.toml
│       │   ├── pixelview.toml
│       │   ├── powercolor_real_angel.toml
│       │   ├── proteus_2309.toml
│       │   ├── protocols
│       │   │   ├── grundig.o
│       │   │   ├── imon_rsc.o
│       │   │   ├── manchester.o
│       │   │   ├── pulse_distance.o
│       │   │   ├── pulse_length.o
│       │   │   ├── raw.o
│       │   │   ├── rc_mm.o
│       │   │   ├── samsung36.o
│       │   │   └── xbox-dvd.o
│       │   ├── purpletv.toml
│       │   ├── pv951.toml
│       │   ├── rc6_mce.toml
│       │   ├── real_audio_220_32_keys.toml
│       │   ├── reddo.toml
│       │   ├── samsung_ak59_00125a.toml
│       │   ├── siemens_gigaset_rc20.toml
│       │   ├── snapstream_firefly.toml
│       │   ├── streamzap.toml
│       │   ├── su3000.toml
│       │   ├── tanix_tx3mini.toml
│       │   ├── tanix_tx5max.toml
│       │   ├── tbs_nec.toml
│       │   ├── technisat_ts35.toml
│       │   ├── technisat_usb2.toml
│       │   ├── terratec_cinergy_c_pci.toml
│       │   ├── terratec_cinergy_s2_hd.toml
│       │   ├── terratec_cinergy_xs.toml
│       │   ├── terratec_slim_2.toml
│       │   ├── terratec_slim.toml
│       │   ├── tevii_nec.toml
│       │   ├── tivo.toml
│       │   ├── total_media_in_hand_02.toml
│       │   ├── total_media_in_hand.toml
│       │   ├── trekstor.toml
│       │   ├── tt_1500.toml
│       │   ├── tvwalkertwin.toml
│       │   ├── twinhan_dtv_cab_ci.toml
│       │   ├── twinhan_vp1027_dvbs.toml
│       │   ├── vega_s9x.toml
│       │   ├── videomate_k100.toml
│       │   ├── videomate_s350.toml
│       │   ├── videomate_tv_pvr.toml
│       │   ├── vp702x.toml
│       │   ├── wetek_hub.toml
│       │   ├── wetek_play2.toml
│       │   ├── winfast.toml
│       │   ├── winfast_usbii_deluxe.toml
│       │   ├── wobo_i5.toml
│       │   ├── x96max.toml
│       │   ├── xbox_dvd.toml
│       │   └── zx_irdec.toml
│       └── rules.d
│           └── 70-infrared.rules
├── sbin -> bin
└── share
    ├── applications
    │   ├── qv4l2.desktop
    │   └── qvidcap.desktop
    ├── icons
    │   └── hicolor
    │       ├── 16x16
    │       │   └── apps
    │       │       ├── qv4l2.png
    │       │       └── qvidcap.png
    │       ├── 24x24
    │       │   └── apps
    │       │       ├── qv4l2.png
    │       │       └── qvidcap.png
    │       ├── 32x32
    │       │   └── apps
    │       │       ├── qv4l2.png
    │       │       └── qvidcap.png
    │       ├── 64x64
    │       │   └── apps
    │       │       ├── qv4l2.png
    │       │       └── qvidcap.png
    │       └── scalable
    │           └── apps
    │               ├── qv4l2.svg
    │               └── qvidcap.svg
    └── man
        ├── man1
        │   ├── cec-compliance.1.gz
        │   ├── cec-ctl.1.gz
        │   ├── cec-follower.1.gz
        │   ├── dvb-fe-tool.1.gz
        │   ├── dvb-format-convert.1.gz
        │   ├── dvbv5-scan.1.gz
        │   ├── dvbv5-zap.1.gz
        │   ├── edid-decode.1.gz
        │   ├── ir-ctl.1.gz
        │   ├── ir-keytable.1.gz
        │   ├── qv4l2.1.gz
        │   ├── qvidcap.1.gz
        │   ├── v4l2-compliance.1.gz
        │   ├── v4l2-ctl.1.gz
        │   └── v4l2-tracer.1.gz
        └── man5
            └── rc_keymap.5.gz
result-lib
├── lib
│   ├── gconv
│   │   ├── ARIB-STD-B24.so
│   │   ├── EN300-468-TAB00.so
│   │   └── gconv-modules
│   ├── libdvbv5.so -> libdvbv5.so.0
│   ├── libdvbv5.so.0 -> libdvbv5.so.0.0.0
│   ├── libdvbv5.so.0.0.0
│   ├── libv4l
│   │   ├── libv4l2tracer.so
│   │   ├── ov511-decomp
│   │   ├── ov518-decomp
│   │   ├── plugins
│   │   │   └── libv4l-mplane.so
│   │   ├── v4l1compat.so
│   │   └── v4l2convert.so
│   ├── libv4l1.so -> libv4l1.so.0
│   ├── libv4l1.so.0 -> libv4l1.so.0.0.0
│   ├── libv4l1.so.0.0.0
│   ├── libv4l2rds.so -> libv4l2rds.so.0
│   ├── libv4l2rds.so.0 -> libv4l2rds.so.0.0.0
│   ├── libv4l2rds.so.0.0.0
│   ├── libv4l2.so -> libv4l2.so.0
│   ├── libv4l2.so.0 -> libv4l2.so.0.0.0
│   ├── libv4l2.so.0.0.0
│   ├── libv4lconvert.so -> libv4lconvert.so.0
│   ├── libv4lconvert.so.0 -> libv4lconvert.so.0.0.0
│   └── libv4lconvert.so.0.0.0
└── share
    └── locale
        ├── ca
        │   └── LC_MESSAGES
        │       ├── libdvbv5.mo
        │       └── v4l-utils.mo
        ├── de
        │   └── LC_MESSAGES
        │       ├── libdvbv5.mo
        │       └── v4l-utils.mo
        ├── fr
        │   └── LC_MESSAGES
        │       └── v4l-utils.mo
        ├── pt_BR
        │   └── LC_MESSAGES
        │       ├── libdvbv5.mo
        │       └── v4l-utils.mo
        └── uk
            └── LC_MESSAGES
                ├── libdvbv5.mo
                └── v4l-utils.mo

45 directories, 251 files

~/Forks/nixpkgs on  v4l-utils-outputs-test ❯ nix-shell -E 'with import ./. { }; mkShell { packages = [ v4l-utils pkg-config ]; }'
~/Forks/nixpkgs on  v4l-utils-outputs-test via  impure (nix-shell) ❯ pkg-config --libs libv4l2
-L/nix/store/bsdamgfavphahm5m9h6gk1pxbgsymw4g-v4l-utils-1.32.0-lib/lib -lv4l2
~/Forks/nixpkgs on  v4l-utils-outputs-test via  impure (nix-shell) ❯ exit
~/Forks/nixpkgs on  v4l-utils-outputs-test ❯ nix-shell -E 'with import ./. { }; mkShell { packages = [ v4l-utils.lib pkg-config ]; }'
~/Forks/nixpkgs on  v4l-utils-outputs-test via  impure (nix-shell) ❯ pkg-config --libs libv4l2
Package libv4l2 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libv4l2.pc'
to the PKG_CONFIG_PATH environment variable
No package 'libv4l2' found
~/Forks/nixpkgs on  v4l-utils-outputs-test via  impure (nix-shell) ❯ exit
```
both `v4l-utils` and `v4l-utils.lib` don't seem to have any `.pc` file (see tree output above) so I'm not sure exactly what broke it in `v4l-utils.lib` - this isn't an issue with the current `libv4l` setup
