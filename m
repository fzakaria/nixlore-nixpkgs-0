From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.226.5 -> 0.228.0
Date: Wed, 11 Mar 2026 18:31:07 +0000
Message-ID: <498940.c4041267935@nixpkgs.nixlore.dev>
In-Reply-To: <498940@nixpkgs.nixlore.dev>
References: <498940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498940#issuecomment-4041267935
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added `glib`, but there still seems to be an issue with `livekit-libwebrtc`, maybe we need the new update?

https://github.com/NixOS/nixpkgs/pull/478907

```nix
   Compiling tokio-rustls v0.24.1
   Compiling alsa v0.10.0
error: failed to run custom build command for `webrtc-sys v0.3.23 (https://github.com/zed-industries/livekit-rust-sdks?rev=37835f840d0070d45ac8b31cce6a6ae7aca3f459#37835f84)`

Caused by:
  process didn't exit successfully: `/build/source/target/release/build/webrtc-sys-2cc371b59827e868/build-script-build` (exit status: 101)
  --- stdout
  cargo:rerun-if-env-changed=LK_DEBUG_WEBRTC
  cargo:rerun-if-env-changed=LK_CUSTOM_WEBRTC
  cargo:rerun-if-changed=src/peer_connection.rs
  cargo:rerun-if-changed=src/peer_connection_factory.rs
  cargo:rerun-if-changed=src/media_stream.rs
  cargo:rerun-if-changed=src/media_stream_track.rs
  cargo:rerun-if-changed=src/audio_track.rs
  cargo:rerun-if-changed=src/video_track.rs
  cargo:rerun-if-changed=src/data_channel.rs
  cargo:rerun-if-changed=src/frame_cryptor.rs
  cargo:rerun-if-changed=src/jsep.rs
  cargo:rerun-if-changed=src/candidate.rs
  cargo:rerun-if-changed=src/rtp_parameters.rs
  cargo:rerun-if-changed=src/rtp_sender.rs
  cargo:rerun-if-changed=src/rtp_receiver.rs
  cargo:rerun-if-changed=src/rtp_transceiver.rs
  cargo:rerun-if-changed=src/rtc_error.rs
  cargo:rerun-if-changed=src/webrtc.rs
  cargo:rerun-if-changed=src/video_frame.rs
  cargo:rerun-if-changed=src/video_frame_buffer.rs
  cargo:rerun-if-changed=src/helper.rs
  cargo:rerun-if-changed=src/yuv_helper.rs
  cargo:rerun-if-changed=src/audio_resampler.rs
  cargo:rerun-if-changed=src/android.rs
  cargo:rerun-if-changed=src/prohibit_libsrtp_initialization.rs
  cargo:rerun-if-changed=src/apm.rs
  cargo:rerun-if-changed=src/audio_mixer.rs
  cargo:rerun-if-changed=src/desktop_capturer.rs
  cargo:CXXBRIDGE_PREFIX=webrtc-sys
  cargo:CXXBRIDGE_DIR0=/build/source/target/x86_64-unknown-linux-gnu/release/build/webrtc-sys-4d69d08ae9573845/out/cxxbridge/include
  cargo:CXXBRIDGE_DIR1=/build/source/target/x86_64-unknown-linux-gnu/release/build/webrtc-sys-4d69d08ae9573845/out/cxxbridge/crate
  cargo:rustc-link-search=native=/nix/store/c0jfmjrif5833jl8v181a4ijk4c2dxpl-livekit-libwebrtc-125-unstable-2025-07-25-dev/lib

  --- stderr

  CXX include path:
    /build/source/target/x86_64-unknown-linux-gnu/release/build/webrtc-sys-4d69d08ae9573845/out/cxxbridge/include
    /build/source/target/x86_64-unknown-linux-gnu/release/build/webrtc-sys-4d69d08ae9573845/out/cxxbridge/crate

  thread 'main' (22445) panicked at /build/zed-editor-0.227.1-vendor/webrtc-sys-build-0.3.13/src/lib.rs:128:33:
  Could not open ninja file: "/nix/store/c0jfmjrif5833jl8v181a4ijk4c2dxpl-livekit-libwebrtc-125-unstable-2025-07-25-dev/desktop_capture.ninja"
  Os { code: 2, kind: NotFound, message: "No such file or directory" }
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
```
