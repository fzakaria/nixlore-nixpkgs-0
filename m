From: "rottencandy" <rottencandy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: wf-recorder
Date: Sat, 15 Aug 2026 05:35:08 +0000
Message-ID: <552891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/552891
X-GitHub-Login: rottencandy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Try to build wf-recorder from nixos-unstable

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/341701672

### Relevant log output

```console
FAILED: [code=1] wf-recorder.p/src_frame-writer.cpp.o 
g++ -Iwf-recorder.p -I. -I.. -I/nix/store/99ijl832yfqmx798hnpkcwnqk8np7lxd-wayland-1.26.0-dev/include -I/nix/store/11rhyii7fmbclmwzvzn9ifm6i5dr0hmi-ffmpeg-9.0-dev/include -I/nix/store/7qmyfy8fd09plcv85j1bcwhv3gaxjagr-mesa-libgbm-26.1.3/include -I/nix/store/1s5wcl7fqh2cybx19s3l9k1sfycrqlh1-libdrm-2.4.134-dev/include -I/nix/store/1s5wcl7fqh2cybx19s3l9k1sfycrqlh1-libdrm-2.4.134-dev/include/libdrm -I/nix/store/0a3fryrqd36g9fnwnz64jknaqk1knkwx-libpulseaudio-17.0-dev/include -I/nix/store/2x5hcp7g6rfgzbd849315y75y5h5arw1-pipewire-1.6.8-dev/include/pipewire-0.3 -I/nix/store/2x5hcp7g6rfgzbd849315y75y5h5arw1-pipewire-1.6.8-dev/include/spa-0.2 -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wextra -std=c++17 '-DWFRECORDER_VERSION="0.6.0"' -Wno-deprecated-declarations -fno-strict-aliasing -fno-strict-overflow -D_REENTRANT -pthread -MD -MQ wf-recorder.p/src_frame-writer.cpp.o -MF wf-recorder.p/src_frame-writer.cpp.o.d -o wf-recorder.p/src_frame-writer.cpp.o -c ../src/frame-writer.cpp
../src/frame-writer.cpp: In member function 'AVPixelFormat FrameWriter::handle_buffersink_pix_fmt(const AVCodec*)':
../src/frame-writer.cpp:195:17: error: 'const AVCodec' {aka 'const struct AVCodec'} has no member named 'pix_fmts'
  195 |     if (!codec->pix_fmts)
      |                 ^~~~~~~~
../src/frame-writer.cpp:200:41: error: 'const AVCodec' {aka 'const struct AVCodec'} has no member named 'pix_fmts'
  200 |     if (is_fmt_supported(in_fmt, codec->pix_fmts))
      |                                         ^~~~~~~~
../src/frame-writer.cpp:206:28: error: 'const AVCodec' {aka 'const struct AVCodec'} has no member named 'pix_fmts'
  206 |     for (int i = 0; codec->pix_fmts[i] != AV_PIX_FMT_NONE; i++) {
      |                            ^~~~~~~~
../src/frame-writer.cpp:209:20: error: 'const AVCodec' {aka 'const struct AVCodec'} has no member named 'pix_fmts'
  209 |             codec->pix_fmts[i], in_fmt, false, &loss);
      |                    ^~~~~~~~
../src/frame-writer.cpp: In function 'uint64_t get_codec_channel_layout(const AVCodec*)':
../src/frame-writer.cpp:521:17: error: 'const AVCodec' {aka 'const struct AVCodec'} has no member named 'ch_layouts'
  521 |     if (!codec->ch_layouts)
      |                 ^~~~~~~~~~
../src/frame-writer.cpp:524:46: error: 'const AVCodec' {aka 'const struct AVCodec'} has no member named 'ch_layouts'
  524 |         if (!av_channel_layout_check(&codec->ch_layouts[i]))
      |                                              ^~~~~~~~~~
../src/frame-writer.cpp:526:20: error: 'const AVCodec' {aka 'const struct AVCodec'} has no member named 'ch_layouts'
  526 |         if (codec->ch_layouts[i].u.mask == AV_CH_LAYOUT_STEREO)
      |                    ^~~~~~~~~~
../src/frame-writer.cpp:527:27: error: 'const AVCodec' {aka 'const struct AVCodec'} has no member named 'ch_layouts'
  527 |             return codec->ch_layouts[i].u.mask;
      |                           ^~~~~~~~~~
../src/frame-writer.cpp:530:19: error: 'const AVCodec' {aka 'const struct AVCodec'} has no member named 'ch_layouts'
  530 |     return codec->ch_layouts[0].u.mask;
      |                   ^~~~~~~~~~
../src/frame-writer.cpp: In function 'AVSampleFormat get_codec_auto_sample_fmt(const AVCodec*)':
../src/frame-writer.cpp:552:17: error: 'const AVCodec' {aka 'const struct AVCodec'} has no member named 'sample_fmts'
  552 |     if (!codec->sample_fmts)
      |                 ^~~~~~~~~~~
../src/frame-writer.cpp:555:20: error: 'const AVCodec' {aka 'const struct AVCodec'} has no member named 'sample_fmts'
  555 |         if (codec->sample_fmts[i] == -1)
      |                    ^~~~~~~~~~~
../src/frame-writer.cpp:557:44: error: 'const AVCodec' {aka 'const struct AVCodec'} has no member named 'sample_fmts'
  557 |         if (av_get_bytes_per_sample(codec->sample_fmts[i]) >= 2)
      |                                            ^~~~~~~~~~~
../src/frame-writer.cpp:558:27: error: 'const AVCodec' {aka 'const struct AVCodec'} has no member named 'sample_fmts'
  558 |             return codec->sample_fmts[i];
      |                           ^~~~~~~~~~~
../src/frame-writer.cpp:561:19: error: 'const AVCodec' {aka 'const struct AVCodec'} has no member named 'sample_fmts'
  561 |     return codec->sample_fmts[0];
      |                   ^~~~~~~~~~~
../src/frame-writer.cpp: In function 'bool check_fmt_available(const AVCodec*, AVSampleFormat)':
../src/frame-writer.cpp:565:59: error: 'const AVCodec' {aka 'const struct AVCodec'} has no member named 'sample_fmts'
  565 |     for (const enum AVSampleFormat *sample_ptr = codec -> sample_fmts; *sample_ptr != -1; sample_ptr++)
      |                                                           ^~~~~~~~~~~
../src/frame-writer.cpp: In function 'AVSampleFormat convert_codec_sample_fmt(const AVCodec*, std::string)':
../src/frame-writer.cpp:582:24: error: 'const AVCodec' {aka 'const struct AVCodec'} has no member named 'sample_fmts'
  582 |     } else if (!codec->sample_fmts || check_fmt_available(codec, converted_fmt))
      |                        ^~~~~~~~~~~
../src/frame-writer.cpp:591:1: warning: control reaches end of non-void function [-Wreturn-type]
  591 | }
      | ^
[15/20] Compiling C++ object wf-recorder.p/src_main.cpp.o
ninja: build stopped: subcommand failed.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.6, NixOS, 26.11 (Zokor), 26.11.20260805.b7c2ada`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/1dffznc7fgw6xnzssy1h4waxz63i11qa-source`

### Notify maintainers

@dywedir 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/552891
