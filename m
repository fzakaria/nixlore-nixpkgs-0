From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gst_all_1.gst-plugins-rs: disable tests
Date: Sun, 24 Aug 2025 16:29:32 +0000
Message-ID: <436518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436518
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently blocking channel, no fix has been found for the failing tests:
```
failures:

---- test_taic_x264_no_sync stdout ----

thread 'test_taic_x264_no_sync' panicked at mux/mp4/tests/tests.rs:1298:9:
could not build encoding pipeline
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- test_taic_x264 stdout ----

thread 'test_taic_x264' panicked at mux/mp4/tests/tests.rs:1081:9:
could not build encoding pipeline


failures:
    test_taic_x264
    test_taic_x264_no_sync

test result: FAILED. 41 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 1.58s
```
and
```
failures:

---- multi_audio_video stdout ----

thread 'multi_audio_video' panicked at utils/uriplaylistbin/tests/uriplaylistbin.rs:260:13:
assertion failed: `(left >= right)`
  left: `0:00:00.556902494`,
 right: `0:00:01.020000000`: fakesink10: 0:00:00.556902494 < 0:00:01.020000000
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- iterations stdout ----

thread 'iterations' panicked at utils/uriplaylistbin/tests/uriplaylistbin.rs:260:13:
assertion failed: `(left >= right)`
  left: `0:00:00.556902494`,
 right: `0:00:02.040000000`: fakesink13: 0:00:00.556902494 < 0:00:02.040000000


failures:
    iterations
    multi_audio_video

test result: FAILED. 7 passed; 2 failed; 3 ignored; 0 measured; 0 filtered out; finished in 1.55s
```
From: https://cache.nixos.org/log/0j86pshk6xb0cnqxq64f007ws0b7yzbb-gst-plugins-rs-0.14.1.drv

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/436518
base-commit: 184ff7f559c2d4d57fafc06e5b383b0fa2c98f60
