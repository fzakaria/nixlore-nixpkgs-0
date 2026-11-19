From: "rawquartz" <rawquartz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libvmaf: 3.0.0 -> 3.2.1
Date: Thu, 19 Nov 2026 23:47:08 +0000
Message-ID: <590669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590669
X-GitHub-Login: rawquartz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supersedes (closed already, replacement) https://github.com/NixOS/nixpkgs/pull/581021

Changelogs:
- https://github.com/Netflix/vmaf/releases/tag/v3.1.0
- https://github.com/Netflix/vmaf/releases/tag/v3.2.0
- https://github.com/Netflix/vmaf/releases/tag/v3.2.1

This brand new PR was made to comply with the new rules on [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#use-of-llm-output-in-prose), and to apply the changes merged on https://github.com/NixOS/nixpkgs/pull/581394. Replacing the one that was superseded (mine too).

The change on `xxd.nix`  now accepts both `xxd --include` and `xxd -i` (new). This fixes `xxd.nix`, since upstream changed their invocation from `xxd --include` to `xxd -i`.

The patch for `meson.build` changes its project version (now `3.2.1`). This is needed since upstream didn't bump it when tagging `v3.2.1`. Replacing the old FreeBSD `_XOPEN_SOURCE=600` substitution (removed upstream).

`package.nix` now uses the modern `tag` and `hash`  for `fetchFromGitHub`, instead of `rev` and `sha256`.

`vmaf`, `ffmpeg`  (using `vmaf_v1.0.16_3d0h`) and `libaom` (on ffmpeg, specifying `vmaf_v1.0.16_3d0h` on `-aom-params`)  tested on `x86_64-linux` against `nixos-unstable`.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/590669
base-commit: a4c33aecbfb30bfc032970b21a6e2b4e9f167a02
