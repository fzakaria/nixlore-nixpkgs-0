From: "IanHollow" <IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rpi-imager: support aarch64-darwin
Date: Fri, 13 Mar 2026 23:25:21 +0000
Message-ID: <499700.c4058671846@nixpkgs.nixlore.dev>
In-Reply-To: <499700@nixpkgs.nixlore.dev>
References: <499700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499700#issuecomment-4058671846
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow-up fix for the earlier mismatch between the review reply and the branch contents:

- `src/mac/PlatformPackaging.cmake` patching is now scoped behind `stdenv.hostPlatform.isDarwin`, while the `src/CMakeLists.txt` translation patch remains unconditional.
- The Darwin packaging edit is now fail-fast: the `macdeployqt` replacement uses `--replace-fail`, and the `objects-*` replacement is guarded by `grep -Fq` before the targeted `sed`.
- Darwin tool selection now uses `CMAKE_AR` / `CMAKE_RANLIB` with `${lib.getBin stdenv.cc.bintools.bintools}` and `${stdenv.cc.targetPrefix}`.
- Upstream enables IPO globally in release builds; on Darwin that made CMake insist on `CMAKE_*_COMPILER_{AR,RANLIB}` and broke archive creation under Nix, so the derivation now disables IPO in `src/CMakeLists.txt` on Darwin to keep the new `CMAKE_AR` / `CMAKE_RANLIB` path buildable.

Re-tested on `aarch64-darwin` after this follow-up:
- `nix build .#rpi-imager -L --cores 0`
- `result/bin/rpi-imager --version`
- `nix build .#rpi-imager.passthru.tests.version -L --cores 0`
- `nix build .#rpi-imager.passthru.tests.bundle -L --cores 0`
