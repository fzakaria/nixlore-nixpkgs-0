From: "alsaghir" <alsaghir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] github-copilot-app: fix libssl/onnxruntime loading
Date: Sun, 01 Nov 2026 11:50:50 +0000
Message-ID: <581720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581720
X-GitHub-Login: alsaghir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On x86_64-linux the app aborts right after launch:
```
No usable version of libssl was found
[1] 10856 abort (core dumped) github-copilot-app
```
`lib/GitHub Copilot/Microsoft.AI.Foundry.Local.Core.so` `dlopen()`s `libssl.so.3`. Its RUNPATH is only `$ORIGIN`, and `openssl_3_5` (already in `buildInputs`) is only added to the main executable's RUNPATH, so the lookup fails (confirmed with `LD_DEBUG=libs`).

This adds openssl via `appendRunpaths`, which `autoPatchelfHook` applies to shared libraries as well. Because autoPatchelf replaces the existing RUNPATH, `$ORIGIN` is re-added too and without it the sibling `libonnxruntime.so` is no longer found (`DllNotFoundException: Unable to load shared library 'onnxruntime'`).

Verified the patched RUNPATH with `patchelf --print-rpath` and that the app starts and works without any `LD_LIBRARY_PATH` workaround.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant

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

cc @rachalaraj

---
GitHub: https://github.com/NixOS/nixpkgs/pull/581720
base-commit: b3d617ca42a18a84ad4e2fc4c67d1019adf8db0b
