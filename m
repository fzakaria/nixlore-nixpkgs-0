From: "ridanit-ruma" <ridanit-ruma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] zyris, zyris-lite: init at 0.3.0
Date: Thu, 08 Oct 2026 19:23:46 +0000
Message-ID: <571835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571835
X-GitHub-Login: ridanit-ruma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This updates Zyris to 0.3.0 and adds its Lite build. Zyris is the desktop node for [Attacca](https://attacca.cc): it keeps a computer connected to the user's agent, and the ordinary build adds a voice/typed conversation window. The Lite build is the same program with the speech engine and the window left out, driven from the tray.

Both packages repackage the upstream x86_64 `.deb` (`sourceProvenance = binaryNativeCode`); the upstream build downloads ONNX Runtime at build time. A from-source derivation would need `onnxruntime` from nixpkgs, `pnpm.fetchDeps` for the UI, and a vendored whisper.cpp build, so it is left as a follow-up.

I am the upstream maintainer and added myself to `maintainer-list.nix` in a separate commit.

The Nixpkgs side of this PR — the two `package.nix` files and this description — was written with the **Attacca agent** (Walrus Lab, model `deepseek-flash`). Each commit carries the matching `Assisted-by:` trailer.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/571835
base-commit: c8e6cc1670b7e7d44777acc896f3f7b2dd5795a9
