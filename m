From: "ByteMe6" <ByteMe6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] trackfetch: init at 2.0.0
Date: Thu, 08 Oct 2026 10:25:59 +0000
Message-ID: <571675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571675
X-GitHub-Login: ByteMe6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [trackfetch](https://github.com/ByteMe6/trackfetch), a CLI that downloads the songs listed in a text file as MP3s tagged with Spotify metadata and cover art, using YouTube audio via yt-dlp. I'm the upstream author and will maintain the package; the first commit adds me to the maintainer list.

The package expression and this description were prepared with AI assistance (Claude Code, Claude Opus 5.5); the trackfetch source itself is my own work.

Testing:
- Built with the upstream test suite in `checkPhase` (81 passed) on x86_64-linux, aarch64-linux and aarch64-darwin: https://github.com/ByteMe6/trackfetch/actions/runs/37761958997
- `passthru.tests.help` and `passthru.tests.missing-credentials` pass on all three platforms.
- End-to-end on x86_64-linux with real Spotify API credentials: downloaded a Creative Commons track and checked the ID3 tags and embedded cover; yt-dlp, ffmpeg and deno are picked up from the wrapper's `PATH`.
- `passthru.updateScript` (`nix-update-script`) runs and finds 2.0.0 is the latest release.
- `nixfmt`, `nix-build ci -A fmt.check`, `nixpkgs-vet` against master and `lib/tests/maintainers.nix` pass.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/571675
base-commit: e6158fe6b74b9514440b980140c9f9292f10abaf
