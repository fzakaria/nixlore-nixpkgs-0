From: "ak2k" <ak2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.pydub: ffmpeg-full -> ffmpeg
Date: Mon, 08 Dec 2025 19:43:47 +0000
Message-ID: <469076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469076
X-GitHub-Login: ak2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ffmpeg-full.aarch64-darwin` has a build failure on Hydra ([build 315167080](https://hydra.nixos.org/build/315167080)), so it's not in the binary cache. This forces local builds of pydub and all its reverse dependencies on aarch64-darwin.

Regular `ffmpeg` builds successfully on Hydra and provides all required binaries (`ffmpeg`, `ffplay`, `ffprobe`).

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] NixOS tests
  - [ ] Package tests at `passthru.tests`
  - [ ] Tests in lib/tests or pkgs/test
- [x] Ran `nixpkgs-review` on this PR
- [x] Tested basic functionality of all binary files
  - pydub test suite: 111/113 passed (2 failures are unrelated upstream `assertEquals` deprecation)
- [x] Fits CONTRIBUTING.md and other READMEs

---
GitHub: https://github.com/NixOS/nixpkgs/pull/469076
base-commit: 9486b36bad9b3fe927b58abcec244ae8310729bf
