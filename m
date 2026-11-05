From: "EvilBoi123" <EvilBoi123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ffmpeg-full
Date: Thu, 05 Nov 2026 02:34:32 +0000
Message-ID: <583434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583434
X-GitHub-Login: EvilBoi123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

nix build --impure --expr '((builtins.getFlake (toString /etc/nixos)).inputs.nixpkgs.legacyPackages.${builtins.currentSystem}).ffmpeg-full

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
cancel@nixos ~ [1]> NIXPKGS_ALLOW_UNFREE=1 nix build --impure --expr '((builtins.getFlake (toString /etc/nixos)).inputs.nixpkgs.legacyPackages.${builtins.currentSystem}).ffmpeg-full'
error: Cannot build '/nix/store/w7612im8an7rnps7237mdcnnc21i8lxq-ffmpeg-full-9.0.2.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/f0pxiqfdd8sfikbmi447344z3fin3lm9-ffmpeg-full-9.0.2-man
         /nix/store/gwm7pv76pl4cvhvdsr2k66d9iqd585rn-ffmpeg-full-9.0.2
         /nix/store/iz0j15bg3pa1illrhnp6zah3nmmcksci-ffmpeg-full-9.0.2-doc
         /nix/store/ppiny36mr4s7xmfihyqvp79l9lfrkka2-ffmpeg-full-9.0.2-dev
         /nix/store/s9ii923f4ck0d33avdrj4c22i7hypp67-ffmpeg-full-9.0.2-bin
         /nix/store/vp90mdavfrmcqsccbz5j4cj33vysccyv-ffmpeg-full-9.0.2-data
         /nix/store/w7pkbkpbxi3prfl63k0x9ynr9vgfkwi1-ffmpeg-full-9.0.2-lib
       Last 25 log lines:
       > ./tools/compare-cvelists.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/nnm9gdr70ihc6zc9298mzz8jpcgaciql-bash-5.3p20/bin/bash"
       > ./tools/murge: interpreter directive changed from "#!/bin/sh" to "/nix/store/nnm9gdr70ihc6zc9298mzz8jpcgaciql-bash-5.3p20/bin/sh"
       > ./tools/check_arm_indent.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/nnm9gdr70ihc6zc9298mzz8jpcgaciql-bash-5.3p20/bin/sh"
       > ./tools/target_dec_fate.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/nnm9gdr70ihc6zc9298mzz8jpcgaciql-bash-5.3p20/bin/sh"
       > ./tools/source2c: interpreter directive changed from "#!/bin/sh" to "/nix/store/nnm9gdr70ihc6zc9298mzz8jpcgaciql-bash-5.3p20/bin/sh"
       > ./tools/gen-rc: interpreter directive changed from "#!/bin/sh" to "/nix/store/nnm9gdr70ihc6zc9298mzz8jpcgaciql-bash-5.3p20/bin/sh"
       > ./tools/update-checkasm.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/nnm9gdr70ihc6zc9298mzz8jpcgaciql-bash-5.3p20/bin/sh"
       > ./tools/patcheck: interpreter directive changed from "#!/bin/sh" to "/nix/store/nnm9gdr70ihc6zc9298mzz8jpcgaciql-bash-5.3p20/bin/sh"
       > ./configure: interpreter directive changed from "#!/bin/sh" to "/nix/store/nnm9gdr70ihc6zc9298mzz8jpcgaciql-bash-5.3p20/bin/sh"
       > ./compat/windows/makedef: interpreter directive changed from "#!/bin/sh" to "/nix/store/nnm9gdr70ihc6zc9298mzz8jpcgaciql-bash-5.3p20/bin/sh"
       > ./compat/windows/mswindres: interpreter directive changed from "#!/bin/sh" to "/nix/store/nnm9gdr70ihc6zc9298mzz8jpcgaciql-bash-5.3p20/bin/sh"
       > ./compat/windows/mslink: interpreter directive changed from "#!/bin/sh" to "/nix/store/nnm9gdr70ihc6zc9298mzz8jpcgaciql-bash-5.3p20/bin/sh"
       > ./compat/solaris/make_sunver.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/y1gmkixqpkfwayj9iqxn3c8brm6zkn1m-perl-5.42.3/bin/perl"
       > substituteStream() in derivation ffmpeg-full-9.0.2: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'libavfilter/vf_frei0r.c')
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > patching script interpreter paths in ./configure
       > configure flags: --disable-static --prefix=/nix/store/gwm7pv76pl4cvhvdsr2k66d9iqd585rn-ffmpeg-full-9.0.2 --target_os=linux --arch=x86_64 --pkg-config=pkg-config --enable-gpl --enable-version3 --disable-nonfree --disable-static --enable-shared --enable-pic --disable-thumb --disable-small --enable-runtime-cpudetect --enable-gray --enable-swscale-alpha --enable-hardcoded-tables --enable-safe-bitstream-reader --enable-pthreads --disable-w32threads --disable-os2threads --enable-network --enable-pixelutils --datadir=/nix/store/vp90mdavfrmcqsccbz5j4cj33vysccyv-ffmpeg-full-9.0.2-data/share/ffmpeg --enable-ffmpeg --enable-ffplay --enable-ffprobe --bindir=/nix/store/s9ii923f4ck0d33avdrj4c22i7hypp67-ffmpeg-full-9.0.2-bin/bin --enable-avcodec --enable-avdevice --enable-avfilter --enable-avformat --enable-avutil --enable-swresample --enable-swscale --libdir=/nix/store/w7pkbkpbxi3prfl63k0x9ynr9vgfkwi1-ffmpeg-full-9.0.2-lib/lib --incdir=/nix/store/ppiny36mr4s7xmfihyqvp79l9lfrkka2-ffmpeg-full-9.0.2-dev/include --enable-doc --enable-htmlpages --enable-manpages --mandir=/nix/store/f0pxiqfdd8sfikbmi447344z3fin3lm9-ffmpeg-full-9.0.2-man/share/man --enable-podpages --enable-txtpages --docdir=/nix/store/iz0j15bg3pa1illrhnp6zah3nmmcksci-ffmpeg-full-9.0.2-doc/share/doc/ffmpeg --enable-alsa --enable-amf --enable-libaom --enable-libaribb24 --enable-libaribcaption --enable-libass --enable-avisynth --enable-libbluray --enable-libbs2b --enable-bzlib --enable-libcaca --enable-cairo --enable-libcdio --enable-chromaprint --enable-libcodec2 --enable-cuda --enable-cuda-llvm --disable-cuda-nvcc --enable-cuvid --enable-libdav1d --enable-libdavs2 --enable-libdc1394 --enable-libdrm --enable-libdvdnav --enable-libdvdread --disable-libfdk-aac --enable-ffnvcodec --enable-libflite --enable-fontconfig --enable-libfontconfig --enable-libfreetype --enable-frei0r --enable-libfribidi --enable-libgme --enable-gmp --enable-gnutls --enable-libgsm --enable-libharfbuzz --enable-iconv --enable-libilbc --enable-libjack --enable-libjxl --enable-libkvazaar --enable-ladspa --enable-liblc3 --enable-liblcevc-dec --enable-lcms2 --enable-lzma --disable-metal --disable-libmfx --enable-libmodplug --enable-libmp3lame --disable-libmpeghdec --enable-libmysofa --disable-libnpp --enable-nvdec --enable-nvenc --enable-openal --enable-liboapv --enable-opencl --enable-libopencolorio --enable-libopencore-amrnb --enable-libopencore-amrwb --enable-opengl --enable-libopenh264 --enable-libopenjpeg --enable-libopenmpt --enable-libopus --enable-libplacebo --enable-libpulse --enable-libqrencode --enable-libquirc --enable-librav1e --enable-librist --disable-librtmp --enable-librubberband --enable-libsmbclient --enable-sdl2 --enable-libshine --enable-libsnappy --enable-libsoxr --enable-libspeex --enable-libsrt --enable-libssh --enable-librsvg --enable-libsvtav1 --disable-libtensorflow --enable-libtheora --enable-libtwolame --enable-libuavs3d --enable-libv4l2 --enable-v4l2-m2m --enable-vaapi --enable-vdpau --enable-libvpl --enable-libvidstab --enable-libvmaf --enable-libvo-amrwbenc --enable-libvorbis --enable-libvpx --enable-vulkan --enable-libvvenc --enable-libwebp --enable-whisper --enable-libx264 --enable-libx265 --enable-libxavs --enable-libxavs2 --enable-libxcb --enable-libxcb-shape --enable-libxcb-shm --enable-libxcb-xfixes --enable-libxevd --enable-libxeve --enable-xlib --enable-libxml2 --enable-libxvid --enable-libzimg --enable-zlib --enable-libzmq --enable-libzvbi --disable-debug --enable-optimizations --disable-extra-warnings --disable-stripping --nvcc=/nix/store/wra7pnc8v3vk7xl597kq79bbmvncxz8j-clang-21.1.8/bin/clang
       > ERROR: rubberband >= 1.8.1 not found using pkg-config
       >
       > If you think configure made a mistake, make sure you are using the latest
       > version from Git.  If the latest version fails, report the problem to the
       > ffmpeg-user@ffmpeg.org mailing list or IRC #ffmpeg on irc.libera.chat.
       > Include the log file "ffbuild/config.log" produced by configure as this will help
       > solve the problem.
       For full logs, run:
         nix log /nix/store/w7612im8an7rnps7237mdcnnc21i8lxq-ffmpeg-full-9.0.2.drv
```

### Additional context

rubberband fails? 

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.1, NixOS, 26.11 (Zokor), 26.11.20261103.510ce50`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/n2a2k6jwphws0h5p9ci6slm854ci0hgm-source`

### Notify maintainers

@Atemu @jopejoe1 @emilazy 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/583434
