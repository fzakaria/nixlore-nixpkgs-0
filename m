From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] zoom-us: 7.1.5.4332 -> 7.2.1.5760, fix missing libuuid and trim the FHS environment
Date: Thu, 01 Oct 2026 04:43:48 +0000
Message-ID: <568883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568883
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update Zoom to 7.2 (aarch64-darwin `7.2.2.88465`, x86_64-linux `7.2.1.5760`). Supersedes #564915.

Zoom 7.2 links `zoom`, `ZoomClips` and `ZoomWebviewHost` against `libuuid.so.1`, which is missing from the FHS environment, so the launcher exited with status 127 and never opened its window. This adds `util-linux.lib`, whose `lib` output provides `libuuid.so.1` without pulling the unrelated util-linux binaries into the environment.

`nixosTests.zoom-us` now waits for the main window with a bounded timeout and fails as soon as the launcher process exits, so a startup failure like this one is reported immediately instead of after the 15 minute window timeout. The window title is matched as a substring, like the previous `wait_for_window` call, so titles such as `Zoom Workplace - <account>` still count.

This also replaces `stdenv.cc.cc` with `stdenv.cc.cc.lib`: Zoom only needs `libstdc++`, `libatomic` and `libgomp` at runtime, which live in gcc's `lib` output. Dropping the compiler toolchain and its man pages shrinks the FHS environment closure from 3051.6 MiB to 2756.5 MiB (~295 MiB).

Changelog: https://support.zoom.com/hc/en/article?id=zm_kb&sysparm_article=KB0061222

AI disclosure: this change was prepared with AI assistance (OpenCode / DeepSeek V4.1 Flash) and reviewed by the submitter.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [x] Ran a full Zoom meeting on a NixOS Wayland desktop (x86_64-linux); it worked normally.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/568883
base-commit: 88eef7451209acd2f70756a3caa57b08bc474098
