From: "0x4bs3nt" <0x4bs3nt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mrstreamer: init at 0.0.20
Date: Mon, 26 Oct 2026 18:53:39 +0000
Message-ID: <579347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579347
X-GitHub-Login: 0x4bs3nt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [MrStreamer](https://github.com/Mr-Streamer-OSS/MrStreamer) 0.0.20, an IPTV player supporting M3U playlists and Xtream Codes subscriptions.

- Builds from source using pnpm and Nixpkgs’ Electron and FFmpeg.
- Includes a desktop entry, application icon, and update script.
- Applies a Nix-specific patch that disables application-managed updates and identifies Nix as the update manager.

Validated on x86_64-linux with a sandboxed build, desktop TypeScript checks, and 45 tests covering the updater and Nix installation mode. Application startup, M3U import, and FFmpeg conversion from MPEG-2/MP2 to H.264/AAC were checked using temporary automated test scripts. Public-playlist playback was also tested manually.

`nixpkgs-review wip --staged --no-shell --print-result` passed against upstream master: `mrstreamer` built successfully, with no failed or broken packages.

This description, and automated validation were assisted by OpenAI Codex GPT-6-Astra. I reviewed the changes and manually tested the application.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/579347
base-commit: 4b1067567dd27129a9cb5ea881650b16010a4108
