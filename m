From: "IanHollow" <IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rpi-imager: support aarch64-darwin
Date: Fri, 13 Mar 2026 23:39:09 +0000
Message-ID: <499700.c4058725330@nixpkgs.nixlore.dev>
In-Reply-To: <499700@nixpkgs.nixlore.dev>
References: <499700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499700#issuecomment-4058725330
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addressed the two remaining Copilot threads in `49ed40ab0ed6`:

- Replaced the Darwin `objects-*` cleanup no-op with `COMMAND ${CMAKE_COMMAND} -E true`, so the patched `PlatformPackaging.cmake` path no longer relies on `/bin/sh`.
- Dropped the wrapper-on-wrapper launcher setup. The app bundle executable is still wrapped in place with `wrapQtApp`, and `$out/bin/rpi-imager` is now a symlink to that already wrapped in-bundle launcher.

Re-tested on `aarch64-darwin` after this follow-up:
- `nix build .#rpi-imager -L --cores 0`
- `result/bin/rpi-imager --version`
- `nix build .#rpi-imager.passthru.tests.version -L --cores 0`
- `nix build .#rpi-imager.passthru.tests.bundle -L --cores 0`
