From: "Jademalo" <Jademalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pay-respects: fix modules not building and strip api keys
Date: Tue, 31 Mar 2026 01:27:26 +0000
Message-ID: <505155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505155
X-GitHub-Login: Jademalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At present, the package for https://codeberg.org/iff/pay-respects only builds the core `pay-respects` binary, but the project is composed of the core binary and two separate module binaries.

There is already support in the [`pay-respects` NixOS module](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/pay-respects.nix) for functionality that requires both of the module binaries including `pay-respects.runtimeRules` and `pay-respects.aiIntegration`, and as far as I can tell this functionality has been broken since the package was initialised.

I have also set specific compile time variables to strip out [the baked in API key](https://codeberg.org/iff/pay-respects/src/commit/8180e35c3f09c6638b07fc05ec30c4b4069ba1ab/module-request-ai/src/requests.rs#L208) from the binary itself. This seems sensible for security and reproducibility, and if wanted the keys can be set manually with the NixOS module or directly with envars.

This is my first PR, so I'm not entirely sure if everything has been done correctly. As far as I can tell the variables should be fine in lieu of directly patching the source code, and while `cargoBuildFlags = [ "--workspace" ];` works the same and would be shorter, specifically setting the members felt like a better way of writing it. Please let me know if this is not the case.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/505155
base-commit: 14d3d82dd64fc63a0894c4b4827f3e47a2c19ea7
