From: "loeffner" <loeffner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] discord: stage discord_voice as a writable copy so background blur works
Date: Thu, 25 Jun 2026 22:57:53 +0000
Message-ID: <535418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535418
X-GitHub-Login: loeffner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that enabling a virtual background (e.g blur) rendered my own video black. Disabling this feature resolved the problem.

Discord's background blur / virtual backgrounds run MediaPipe's selfie-segmentation model from the discord_voice module. The native voice engine opens the bundled .tflite model read-write (O_RDWR), which fails with EACCES because the module is symlinked into the read-only Nix store; the segmentation graph then errors on every frame and the camera renders fully black.

My proposed solution is to stage discord_voice as a writable copy (cached per version) instead of a store symlink so the model can be opened read-write. I tried partial symlinking but  MediaPipe resolves the model relative to libmediapipe.so, so it re-resolves into the store. So I decided to copy the whole module.

The copy is ~130MB. It is copied once per Discord version, not each launch.

AI Disclaimer: I used AI to find the source of the problem and used it to review my changes. (It also grammar checked this PR text).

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
GitHub: https://github.com/NixOS/nixpkgs/pull/535418
base-commit: 300835db843408cefefc80846d8bbfe234ef1479
