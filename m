From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] whisper-cpp: add optional FFmpeg support
Date: Fri, 21 Nov 2025 08:18:40 +0000
Message-ID: <463682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463682
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whisper-cpp has an FFmpeg build flag to support additional file formats, as detailed at https://github.com/ggml-org/whisper.cpp#ffmpeg-support-linux-only.

This change exposes the build flag in the nix pkg.

note: for whisper-server to work after FFmpeg support is enabled, it must always be started with the `--convert` flag. For this reason and to prevent breaking people's configurations, we made the FFmpg build flag opt-in.

To enable it:
```nix
environment.systemPackages = [ pkgs.whisper-cpp.override {
    withFFmpegSupport = true;
} ];
```
`whisper-cli` and `whisper-server` were successfully tested (in my case, with a llama-swap front-end), albeit on my own derivation of llama-swap (which I made before it become available in nixpkgs):
```
 curl --location "https://llama.server.home.arpa/upstream/large-v1/v1/audio/transcriptions" --form 'file=@"output.opus"' --form 'language=ja' --form 'response_format=srt'
1
00:00:00,000 --> 00:00:03,000
鶏の足は、滑らかな床について、

2
00:00:03,000 --> 00:00:07,000
黒い布団に貼り付けた。
```
In ~~my version of~~ llama-swap systemd settings, I needed to add `WorkingDirectory = "/tmp";` for the conversion, so I added it to the official derivation ~~, but I could not test it myself~~.

Edit: as discussed in this pr, modifications to llama-swap have been removed from this changeset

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
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/463682
base-commit: e367025529beacefa04df207d26cd54e69cb4c2b
