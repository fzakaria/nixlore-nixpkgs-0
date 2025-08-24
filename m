From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gst_all_1.gst-plugins-rs
Date: Sun, 24 Aug 2025 09:36:17 +0000
Message-ID: <436413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436413
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Build `gst_all_1.gst-plugins-rs` on Nixpkgs commit 73e96df7cff5783f45e21342a75a1540c4eddce4
for example with flakes:
```
nix build 'github:NixOS/nixpkgs/73e96df7cff5783f45e21342a75a1540c4eddce4#gst_all_1.gst-plugins-rs'
```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/305578654

### Relevant log output
```console
[...]
     Running tests/tests.rs (build/target/x86_64-unknown-linux-gnu/debug/deps/tests-8ff0ab933cbb0b8e)

running 43 tests
test encode_uncompressed_image_sequence_nv12 ... ok
test encode_uncompressed_image_sequence_rgb ... ok
test encode_uncompressed_gray8 ... ok
test encode_uncompressed_i420 ... ok
test encode_uncompressed_gray8_row_align_0 ... ok
test encode_uncompressed_gray16_be ... ok
test encode_uncompressed_nv12 ... ok
test encode_uncompressed_nv21 ... ok
test encode_uncompressed_bgrp ... ok
test encode_uncompressed_nv16 ... ok
test encode_uncompressed_bgr_row_align_0 ... ok
test encode_uncompressed_bgr ... ok
test encode_uncompressed_gbr ... ok
test encode_uncompressed_uyvy ... ok
test encode_uncompressed_nv61 ... ok
test encode_uncompressed_vyuy ... ok
test encode_uncompressed_iyu2 ... ok
test encode_uncompressed_argb ... ok
test encode_uncompressed_ayuv ... ok
test encode_uncompressed_yuy2 ... ok
test encode_uncompressed_bgrx ... ok
test encode_uncompressed_bgra ... ok
test encode_uncompressed_abgr ... ok
test test_basic_x264_aac ... ok
test test_roundtrip_av1_aac ... ok
test encode_uncompressed_yvyu ... ok
test test_taic_x264 ... FAILED
test test_taic_x264_no_sync ... FAILED
test test_encode_audio_trak ... ok
test encode_uncompressed_abgr_row_align_0 ... ok
test encode_uncompressed_rgb ... ok
test test_roundtrip_vp9_flac ... ok
test encode_uncompressed_r210 ... ok
test encode_uncompressed_rgbp ... ok
test encode_uncompressed_y41b ... ok
test encode_uncompressed_yv12 ... ok
test encode_uncompressed_rgb_row_align_0 ... ok
test encode_uncompressed_y42b ... ok
test encode_uncompressed_v308 ... ok
test encode_uncompressed_rgbx ... ok
test encode_uncompressed_rgba_row_align_0 ... ok
test encode_uncompressed_rgba ... ok
test encode_uncompressed_y444 ... ok

failures:

---- test_taic_x264 stdout ----

thread 'test_taic_x264' panicked at mux/mp4/tests/tests.rs:1081:9:
could not build encoding pipeline
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- test_taic_x264_no_sync stdout ----

thread 'test_taic_x264_no_sync' panicked at mux/mp4/tests/tests.rs:1298:9:
could not build encoding pipeline


failures:
    test_taic_x264
    test_taic_x264_no_sync

test result: FAILED. 41 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 3.00s

error: test failed, to rerun pass `-p gst-plugin-mp4 --test tests`
[...]
     Running tests/uriplaylistbin.rs (build/target/x86_64-unknown-linux-gnu/debug/deps/uriplaylistbin-79e998af677249b2)

running 12 tests
test cache ... ignored, Requires network access
test decrease_iterations ... ignored
test nb_streams_increasing ... ignored
test missing_file ... ok
test missing_http ... ok
test single_audio ... ok
test single_video ... ok
test multi_audio_video ... FAILED
test iterations ... FAILED
test infinite_to_finite ... ok
test increase_iterations ... ok
test multi_audio ... ok

failures:

---- multi_audio_video stdout ----

thread 'multi_audio_video' panicked at utils/uriplaylistbin/tests/uriplaylistbin.rs:260:13:
assertion failed: `(left >= right)`
  left: `0:00:00.533333333`,
 right: `0:00:01.020000000`: fakesink12: 0:00:00.533333333 < 0:00:01.020000000
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- iterations stdout ----

thread 'iterations' panicked at utils/uriplaylistbin/tests/uriplaylistbin.rs:260:13:
assertion failed: `(left >= right)`
  left: `0:00:00.533333333`,
 right: `0:00:02.040000000`: fakesink9: 0:00:00.533333333 < 0:00:02.040000000


failures:
    iterations
    multi_audio_video

test result: FAILED. 7 passed; 2 failed; 3 ignored; 0 measured; 0 filtered out; finished in 1.55s

error: test failed, to rerun pass `-p gst-plugin-uriplaylistbin --test uriplaylistbin`
[...]
Error: CliError { error: Some(2 targets failed:
    `-p gst-plugin-mp4 --test tests`
    `-p gst-plugin-uriplaylistbin --test uriplaylistbin`), exit_code: 101 }

1/1 tests FAIL           635.84s   exit status 1


Summary of Failures:

1/1 tests FAIL           635.84s   exit status 1

Ok:                0   
Fail:              1   

Full log written to /build/source/build/meson-logs/testlog.txt
```
### Additional context

Note: Log outputs above had been trimmed to include only failed tests in `checkPhase`.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.10-xanmod1, NixOS, 25.11 (Xantusia), 25.11.20250822.f68e7e7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/v8sfpzz4m4giwjbbgcq0x633yk72sdyj-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/436413
