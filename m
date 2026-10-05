From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] openvino-genai: fix build with GCC 16
Date: Mon, 05 Oct 2026 05:46:44 +0000
Message-ID: <570391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570391
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`openvino-genai` does not build on current `master`. Its CMake declares `cxx_std_17` only as a *minimum*, so GCC 16 (which defaults to C++20) compiles it as C++20 and breaks in C++20-only ways:

- `BorrowedLinearAttentionRowsGuard` in `src/cpp/src/continuous_batching/pipeline_impl.cpp` declares deleted copy operations, so it is no longer an aggregate and its brace initialisation fails.
- `const std::string replacement_char = u8"\uFFFD";` in `src/cpp/src/whisper/word_level_timestamps.cpp` fails because `u8"..."` is now `const char8_t[]`.

Build failure on `master` (without this change)
```console
$ nix-build -A openvino-genai
[..]
src/cpp/src/continuous_batching/pipeline_impl.cpp:540:81: error: no matching function for call to
'ov::genai::ContinuousBatchingPipeline::ContinuousBatchingImpl::step()::BorrowedLinearAttentionRowsGuard::BorrowedLinearAttentionRowsGuard(<brace-enclosed initializer list>)'
  540 |     BorrowedLinearAttentionRowsGuard borrowed_rows_guard{*this, scheduler_output};
      |                                                                                 ^
  • there is 1 candidate
    • candidate 1: 'ov::genai::ContinuousBatchingPipeline::ContinuousBatchingImpl::step()::BorrowedLinearAttentionRowsGuard::BorrowedLinearAttentionRowsGuard(const ov::genai::ContinuousBatchingPipeline::ContinuousBatchingImpl::step()::BorrowedLinearAttentionRowsGuard&)' (deleted)
[..]
error: Cannot build '/nix/store/kx52ibjcg3w8blbkh64ghdss4x7xkmic-openvino-genai-2026.4.0.0.drv'.
       Reason: builder failed with exit code 2.
```
Once this first error is out of the way, the `char8_t` error above is next. Upstream's #4531 only removes this first one, which is why pinning the standard is used instead.

Pinning `CMAKE_CXX_STANDARD=17` fixes the whole class at once and matches OpenVINO, which sets the same default in `cmake/developer_package/compile_flags/os_flags.cmake`. Since it is a build flag rather than a source patch, it keeps working for later versions.

I did not carry the upstream partial fix ([openvinotoolkit/openvino.genai#4531](https://github.com/openvinotoolkit/openvino.genai/pull/4531), which only addresses the first error) or pin `gcc15Stdenv`: the standard pin is smaller and matches how upstream itself builds this.

Part of the GCC 16 fallout; working towards #537781.

## Verification

- Built on x86_64-linux: the full C++ test suite runs and passes (674 tests) with this change.
- The affected files are identical in `2026.4.1.0`, so the fix carries over to the next update.

AI assistance: OpenCode, using DeepSeek V4.1 Flash.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/570391
base-commit: 5a868f18cddaa95054f30836966bee1152d1c6e5
