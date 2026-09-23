From: "v3rm1n0" <v3rm1n0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stoat-desktop: 1.5.3 -> 1.5.4, fix darwin build
Date: Wed, 23 Sep 2026 17:04:32 +0000
Message-ID: <566249.c5799197587@nixpkgs.nixlore.dev>
In-Reply-To: <566249@nixpkgs.nixlore.dev>
References: <566249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566249#issuecomment-5799197587
X-GitHub-Login: v3rm1n0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built and ran this on an aarch64-darwin runner (GitHub `macos-15`, Apple Silicon), since CI only evaluates darwin and Hydra builds it after merge: [run log](https://github.com/v3rm1n0/nixpkgs/actions/runs/35891648955).

`nix-build -A stoat-desktop` succeeds, and the app starts and stays up, running `main.js` out of `app.asar` with `ElectronAsarIntegrity` set in `Info.plist`. Asar integrity validation survives the fuse flip and the ad-hoc re-signing.

`codesign --verify` does report `code has no resources but signature indicates they must be present`. That one is expected: `autoSignDarwinBinariesHook` signs Mach-O binaries, not app bundles, so `Sealed Resources=none` and there is no `_CodeSignature`. macOS checks the executable's embedded ad-hoc signature, which is intact.

The icns change is here for a reason no darwin log shows. Fuses runs from packager's `afterCopy` hook, ahead of `updatePlistFiles`, so every darwin build so far died at the `codesign` crash and never reached the icon step. 1.5.3 in master already ships `assets/desktop/icon.icon` with the same `process.platform === "darwin"` config, so fixing fuses alone would move the failure to `actool .icon support is currently limited to macOS 26 and higher`.
