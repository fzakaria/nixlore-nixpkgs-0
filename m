From: "wongcallum" <wongcallum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildFHSEnv, appimageTools silently ignores desktopItems and copyDesktopItems
Date: Sun, 21 Jun 2026 15:37:33 +0000
Message-ID: <533948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533948
X-GitHub-Login: wongcallum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[`appimageTools.wrapAppImage`](https://github.com/NixOS/nixpkgs/blob/595a6e31b3b7c020ac17cd9263a3d49076eefae9/pkgs/build-support/appimage/default.nix#L60-L80) and [`appimageTools.wrapType2`](https://github.com/NixOS/nixpkgs/blob/595a6e31b3b7c020ac17cd9263a3d49076eefae9/pkgs/build-support/appimage/default.nix#L82-L113) accept `desktopItems` and `copyDesktopItems` in `nativeBuildInputs`, but they are ignored because `buildFHSEnv` calls [`runCommandLocal`](https://github.com/NixOS/nixpkgs/blob/595a6e31b3b7c020ac17cd9263a3d49076eefae9/pkgs/build-support/build-fhsenv-bubblewrap/default.nix#L345) which sets a [`buildCommand`](https://github.com/NixOS/nixpkgs/blob/595a6e31b3b7c020ac17cd9263a3d49076eefae9/pkgs/build-support/trivial-builders/default.nix#L78-L82). This causes [`genericBuild`](https://github.com/NixOS/nixpkgs/blob/595a6e31b3b7c020ac17cd9263a3d49076eefae9/pkgs/stdenv/generic/setup.sh#L1792-L1804) to return early and therefore skip all phases, including [`installPhase`](https://github.com/NixOS/nixpkgs/blob/595a6e31b3b7c020ac17cd9263a3d49076eefae9/pkgs/stdenv/generic/setup.sh#L1570) and [`postInstall`](https://github.com/NixOS/nixpkgs/blob/595a6e31b3b7c020ac17cd9263a3d49076eefae9/pkgs/stdenv/generic/setup.sh#L1598). As a result, `copyDesktopItems` will never run and `desktopItems` is never used. The only way of copying desktop items I'm aware of is using [`extraInstallCommands`](https://github.com/NixOS/nixpkgs/blob/595a6e31b3b7c020ac17cd9263a3d49076eefae9/pkgs/build-support/build-fhsenv-bubblewrap/default.nix#L376).

I discovered this while figuring out why `xnviewmp` didn't have a desktop entry. Inspection showed that `apidog` also doesn't have a desktop entry due to this issue, but other packages have different approaches to include them:
- using `extraInstallCommands` to consume `desktopItems` on an inner derivation
- using an outer derivation that wraps the `buildFHSEnv` which has `desktopItems`
- AppImage wrapped in an outer `stdenvNoCC.mkDerivation`
- using directly in `extraInstallCommands`

I propose that we emit a warning if `desktopItems` are set in a `buildFHSEnv` to use `extraInstallCommands` instead to install .desktop files, to prevent new packages from accidentally using `desktopItems`/`copyDesktopItems`. Maybe we could even let either `buildFHSEnv` or `wrapAppImage` use `desktopItems` to automatically expand them into `extraInstallCommands`.

Any input is appreciated. Thanks!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/533948
