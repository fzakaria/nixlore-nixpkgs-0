From: "frederictobiasc" <frederictobiasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] frigate: patch more hardcoded ffmpeg
Date: Thu, 22 Oct 2026 16:23:35 +0000
Message-ID: <577439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577439
X-GitHub-Login: frederictobiasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An export currently fails with
`frigate.jobs.export            ERROR   : Export job garage_z41svs failed: [Errno 2] No such file or directory: '/usr/lib/ffmpeg/8.0/bin/ffmpeg'`

The culprit is
https://github.com/blakeblackshear/frigate/commit/8a9ebe92921d5a06a3b5228a526c6961c29acd03#diff-be44d52732cc701c1ca320c7fe764b0016ba8620bb9709fdd591921c9544f31aR129 that replaced the configured path with a hardcoded one.

This adds a patch replacing the hardcoded path with the configured ffmpeg.

## Things done

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [X] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/577439
base-commit: ccbb8fba1fe8cfca726d4fdac11c5771ac1fbd9d
