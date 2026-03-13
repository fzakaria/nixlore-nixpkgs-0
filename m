From: "IanHollow" <IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rpi-imager: support aarch64-darwin
Date: Fri, 13 Mar 2026 23:15:52 +0000
Message-ID: <499700.c4058632775@nixpkgs.nixlore.dev>
In-Reply-To: <499700@nixpkgs.nixlore.dev>
References: <499700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499700#issuecomment-4058632775
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addressed the Copilot review points in `a3cf0fb494f9`:

- Scoped the `src/mac/PlatformPackaging.cmake` patching to Darwin only, and kept the patch step fail-fast with an explicit assertion before the targeted replacement.
- Switched the Darwin tool selection to `CMAKE_AR` / `CMAKE_RANLIB` using `${stdenv.cc.targetPrefix}` and `lib.getBin stdenv.cc.bintools.bintools`, which matches nixpkgs' cross-friendly CMake pattern.
- Added a Darwin-only `passthru.tests.bundle` check that asserts both the app bundle and exposed launcher exist.

Re-tested with:
- `nix build .#rpi-imager -L --cores 0`
- `result/bin/rpi-imager --version`
- `nix build .#rpi-imager.passthru.tests.version -L --cores 0`
- `nix build .#rpi-imager.passthru.tests.bundle -L --cores 0`
- `nix build .#legacyPackages.x86_64-linux.rpi-imager -L --cores 0`
