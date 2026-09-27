From: "ridanit-ruma" <ridanit-ruma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] zyris: init at 0.2.1
Date: Sun, 27 Sep 2026 16:35:50 +0000
Message-ID: <567553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567553
X-GitHub-Login: ridanit-ruma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Zyris is the desktop node for [Attacca](https://attacca.cc): it keeps a computer connected to the user's agent and adds a voice/typed conversation window. Homepage: https://github.com/attacca-cc/zyris

This repackages the upstream x86_64 `.deb` (`sourceProvenance = binaryNativeCode`). The upstream build downloads ONNX Runtime at build time. A from-source derivation would need `onnxruntime` from nixpkgs, `pnpm.fetchDeps` for the UI, and a vendored whisper.cpp build, so it is left as a follow-up.

I am the upstream maintainer and have added myself to `maintainer-list.nix`.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] `auto-patchelf` reports 0 unsatisfied dependencies
  - [x] Tested basic functionality of all binary files (`zyris --help`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)
- [x] Formatted with `nixfmt`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/567553
base-commit: aaa6377143632b2c9ed7b8f91958144106f2d5c4
