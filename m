From: "perryh" <perryh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] zcode: init at 3.11.2
Date: Tue, 15 Sep 2026 20:11:24 +0000
Message-ID: <563685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563685
X-GitHub-Login: perryh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ZCode is Z.AI's next-generation "vibe coding" desktop app for complex, multi-agent development goals (the official harness for the GLM coding models). Homepage: https://zcode.z.ai

Adds the Linux AppImage (x86_64 + aarch64) via `appimageTools.wrapAppImage`, installing the desktop entry (Exec rewired to the wrapper, keeping upstream's `--no-sandbox`) and the icon set.

- `license = lib.licenses.unfree` (closed source)
- `sourceProvenance = binaryNativeCode`
- No release manifest exists upstream, so `fetchurl` with SRI hashes: `https://cdn-zcode.z.ai/zcode/electron/releases/<ver>/linux-{x64,arm64}/ZCode-<ver>-linux-{x64,arm64}.AppImage`
- Verified on x86_64-linux: `nix-build . -A zcode` succeeds; store output inspected (wrapper, `.desktop`, icons); the resulting binary was run on a NixOS 26.05 host and launches.

## Things done

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [X] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].

Disclosure per the [automation/AI policy]: the package definition and PR text were drafted with AI assistance (Hermes Agent, model qwen3.8-27b) and the commits carry the corresponding `Assisted-by:` trailers. I have manually reviewed the resulting code, built the package, and verified the binary launches.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/563685
base-commit: 8cf4c8198f593364f24d599cd5991f99d37b19f5
