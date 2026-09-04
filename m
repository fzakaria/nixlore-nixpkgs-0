From: "knightfemale" <knightfemale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/comfyui: add declarative model management
Date: Fri, 04 Sep 2026 04:14:40 +0000
Message-ID: <559742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559742
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

This is the first step of splitting the original single-commit #550095 into a set of incrementally mergeable commits, one feature per commit.

It introduces `services.comfyui.models`, a declarative interface for the model files that every ComfyUI setup currently downloads by hand.
```nix
services.comfyui.models = [{
  name = "RealESRGAN_x4plus_anime_6B.pth";
  url = "https://github.com/xinntao/Real-ESRGAN/releases/download/v0.2.2.4/RealESRGAN_x4plus_anime_6B.pth";
  hash = "sha256-…"; # nix-prefetch-url
  installPaths = [ "upscale_models" ];
}];
```
Models are fetched at build time with pkgs.fetchurl and symlinked into <dataDir>/models/<installPath>/<name> at service start. Each entry is hash-verified and reproducible. They are deliberately not members of the nixpkgs package set, so multi-GB model downloads never enter the official binary cache and stay local to the user's store.

Regular files placed manually under <dataDir>/models/<type>/ are left untouched. At service start, only the managed symlinks (those pointing into the store) are removed and rebuilt, so a removed declaration no longer leaves a stale entry. A manually-placed regular file with the same name as a declared model prevents the service from starting, because the symlink cannot be created over it.

> This PR uses AI(DeepSeek V4)-translated PR description.
> I have reviewed the translated text to ensure its accuracy and correctness.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/559742
base-commit: b79ca1666dea3e3bc3a1e98c88b2ec6edebf647e
