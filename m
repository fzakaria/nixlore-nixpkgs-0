From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: wivrn
Date: Fri, 14 Nov 2025 21:23:41 +0000
Message-ID: <461681.c3534613747@nixpkgs.nixlore.dev>
In-Reply-To: <461681@nixpkgs.nixlore.dev>
References: <461681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461681#issuecomment-3534613747
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah actually, tried it cuda disabled and the same error occurred
```
 ⋮
┃        > [100%] Building CXX object server/CMakeFiles/wivrn-server.dir/audio/audio_pipewire.cpp.o
┃        > /build/source/server/encoder/ffmpeg/video_encoder_va.cpp: In constructor 'wivrn::video_encoder_va::video_encoder_va(wivrn::wivrn_vk_bundle&, wivrn::encoder_settings&, float, uint8_t)':
┃        > /build/source/server/encoder/ffmpeg/video_encoder_va.cpp:231:48: error: 'FF_PROFILE_H264_CONSTRAINED_BASELINE' was not declared in this scope; did you mean 'AV_PROFILE_H264_CONSTRAINED_BASELINE'?
┃        >   231 |                         encoder_ctx->profile = FF_PROFILE_H264_CONSTRAINED_BASELINE;
┃        >       |                                                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
┃        >       |                                                AV_PROFILE_H264_CONSTRAINED_BASELINE
┃        > /build/source/server/encoder/ffmpeg/video_encoder_va.cpp:237:75: error: 'FF_PROFILE_HEVC_MAIN_10' was not declared in this scope; did you mean 'AV_PROFILE_HEVC_MAIN_10'?
┃        >   237 |                         encoder_ctx->profile = settings.bit_depth == 10 ? FF_PROFILE_HEVC_MAIN_10 : FF_PROFILE_HEVC_MAIN;
┃        >       |                                                                           ^~~~~~~~~~~~~~~~~~~~~~~
┃        >       |                                                                           AV_PROFILE_HEVC_MAIN_10
┃        > /build/source/server/encoder/ffmpeg/video_encoder_va.cpp:237:101: error: 'FF_PROFILE_HEVC_MAIN' was not declared in this scope; did you mean 'AV_PROFILE_HEVC_MAIN'?
┃        >   237 |                         encoder_ctx->profile = settings.bit_depth == 10 ? FF_PROFILE_HEVC_MAIN_10 : FF_PROFILE_HEVC_MAIN;
┃        >       |                                                                                                     ^~~~~~~~~~~~~~~~~~~~
┃        >       |                                                                                                     AV_PROFILE_HEVC_MAIN
┃        > /build/source/server/encoder/ffmpeg/video_encoder_va.cpp:240:48: error: 'FF_PROFILE_AV1_MAIN' was not declared in this scope; did you mean 'AV_PROFILE_AV1_MAIN'?
┃        >   240 |                         encoder_ctx->profile = FF_PROFILE_AV1_MAIN;
┃        >       |                                                ^~~~~~~~~~~~~~~~~~~
┃        >       |                                                AV_PROFILE_AV1_MAIN
┃        > [100%] Building CXX object server/CMakeFiles/wivrn-server.dir/audio/audio_pulse.cpp.o
┃        > [100%] Building CXX object server/CMakeFiles/wivrn-server.dir/start_systemd_unit.cpp.o
┃        > make[2]: *** [server/CMakeFiles/wivrn-server.dir/build.make:555: server/CMakeFiles/wivrn-server.dir/encoder/ffmpeg/video_encoder_va.cpp.o] Error 1
┃        > make[2]: *** Waiting for unfinished jobs....
┃        > make[1]: *** [CMakeFiles/Makefile2:1675: server/CMakeFiles/wivrn-server.dir/all] Error 2
┃        > make: *** [Makefile:136: all] Error 2
┃        For full logs, run:
┃          nix log /nix/store/hjvrx4h9k2h15fsj13ylw5gh9h726nd4-wivrn-25.9.drv
```
