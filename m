From: "anka-213" <anka-213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] musescore: enable PipeWire audio driver on Linux
Date: Sat, 17 Oct 2026 17:49:26 +0000
Message-ID: <575336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575336
X-GitHub-Login: anka-213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enables MuseScore's native PipeWire audio driver on Linux.

Upstream only builds it with `MUSE_MODULE_AUDIO_PIPEWIRE`, which defaults to `OFF` ("Turns ON on CI", [MuseDeclareOptions.cmake](https://github.com/musescore/MuseScore/blob/v4.7.5/src/framework/cmake/MuseDeclareOptions.cmake#L28)). Their official Linux builds pass `--build-pipewire` ([build_linux.yml](https://github.com/musescore/MuseScore/blob/v4.7.5/.github/workflows/build_linux.yml#L211)), so the Nixpkgs build currently offers only ALSA as audio API, where upstream's offers both ALSA and PipeWire.

Upstream's `pkg_check_modules(PipeWire libpipewire-0.3)` is not `REQUIRED`, so a missing dependency would silently drop the driver; the build log shows `Found Pipewire`.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage]. (Only against nixpkgs-unstable, because musescore on master is currently [broken](https://hydra.nixos.org/build/349492077))
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`. (Verified that pipewire is selectable and can play audio)
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

Prepared with Claude Code (Claude Opus 5.5): it wrote the change, commit message and this description from my earlier local override, and checked the upstream build files cited above. I have reviewed the change and tested it as ticked above.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/575336
base-commit: 7a80ed07d3f0a83fd6280f2366e10a6990c04b98
