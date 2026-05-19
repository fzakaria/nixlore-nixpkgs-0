From: "TyceHerrman" <TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openroad: fix build on aarch64-darwin
Date: Tue, 19 May 2026 03:49:05 +0000
Message-ID: <521802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521802
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Fixes #518999.

`openroad` fails on aarch64-darwin during `wrapQtAppsHook` automatic executable discovery, after `installPhase` and before fixup completes. Disable the automatic Qt wrapper scan on Darwin and explicitly wrap the installed executables instead.

This keeps Linux behavior unchanged and preserves Darwin wrapping for both installed binaries:

- `$out/bin/openroad`
- `$out/bin/sta`

Built on platform:

- [x] aarch64-darwin

Tested:

- [x] `nix eval --json --impure --expr 'let darwin = import ./. { system = "aarch64-darwin"; }; linux = import ./. { system = "x86_64-linux"; }; in { darwinDontWrapQtApps = darwin.openroad.dontWrapQtApps; darwinPostFixup = darwin.openroad.postFixup; linuxDontWrapQtApps = linux.openroad.dontWrapQtApps; linuxPostFixupLength = builtins.stringLength linux.openroad.postFixup; mainProgram = darwin.openroad.meta.mainProgram; }'`
- [x] `git diff --check`
- [x] `nix build --file . openroad` on aarch64-darwin, result `/nix/store/kaxdmi1h18ngww8dwapj5jralx82g20s-openroad-26Q2`
- [x] `./result/bin/openroad -version` -> `26Q2`
- [x] `./result/bin/sta -version` -> `3.1.0`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/521802
base-commit: 631ac5861c3fd2d8676ce2e912cb737039d01c82
