From: "0x4bs3nt" <0x4bs3nt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] athas: init at 0.7.2
Date: Mon, 01 Jun 2026 21:17:04 +0000
Message-ID: <526872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526872
X-GitHub-Login: 0x4bs3nt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [Athas](https://github.com/athasdev/athas), a fast and extensible code editor.

Athas bundles a CEF/Chromium runtime, which makes building from source in nixpkgs impractical. This packages the upstream prebuilt Linux release tarball (x86_64 and aarch64), `autoPatchelf`'d against the bundled Chromium runtime libraries, with `sourceProvenance = [ binaryNativeCode ]` declared accordingly. `chrome-sandbox` cannot be setuid in the Nix store, so the wrapper launches with `--no-sandbox`.

## Things done

- Built on platform(s):
  - [x] x86_64-linux
  - [ ] aarch64-linux (written symmetrically; not verified on real ARM hardware)
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Ran `nixpkgs-review` on this PR (1 package built).
- [x] Tested basic functionality of the binary (`./result/bin/athas` loads CEF and reaches `ContentMainRun`; opens a window on a desktop).
- [x] `passthru.updateScript` set via `nix-update-script`.
- [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/526872
base-commit: a85f1992d763a9fbcf5bf76582871ed6b34db5e3
