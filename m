From: "DmitrySkibitsky" <DmitrySkibitsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] spotifast: 0.13.3 -> 0.14.1
Date: Wed, 21 Oct 2026 07:43:42 +0000
Message-ID: <576725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576725
X-GitHub-Login: DmitrySkibitsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update spotifast from 0.13.3 to 0.14.1.

Release notes: https://github.com/crmne/spotifast/releases/tag/v0.14.1 (0.14.0 notes: https://github.com/crmne/spotifast/releases/tag/v0.14.0). 0.14.0 is a feature release (start with the computer, local files in playlists, listening activity, Home mixes and new releases, audio output picker, equalizer presets) and 0.14.1 fixes music dropouts on Linux with PipeWire.

Diff: https://github.com/crmne/spotifast/compare/v0.13.3...v0.14.1

On Linux the audio output now goes through cpal's default host (PipeWire, then PulseAudio, then ALSA), so `libspa-sys` needs `libpipewire-0.3` at build time. `pipewire` is added to `buildInputs` on Linux; the resulting binary links against `libpipewire-0.3.so.0`.

This PR was prepared with the assistance of Claude Code (Claude Sonnet 5.5). All changes were reviewed and are understood by me before submission.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/576725
base-commit: b86926a566e00e76cad1b4a0bb8417bfba11a1f4
