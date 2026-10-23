From: "bet4it" <bet4it@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] athas: 0.7.2 -> 0.17.0
Date: Fri, 23 Oct 2026 16:58:22 +0000
Message-ID: <577692.rc4362127476@nixpkgs.nixlore.dev>
In-Reply-To: <577692.rc4359313117@nixpkgs.nixlore.dev>
References: <577692@nixpkgs.nixlore.dev> <577692.rc4359313117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577692#discussion_r4362127476
X-GitHub-Login: bet4it
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/athas/package.nix b/pkgs/by-name/at/athas/package.nix

Thanks for the pointers!

### 1. aarch64-linux Verification
I tested and verified the build of this revision natively on an `aarch64-linux` NixOS machine (`nix run github:bet4it/nixpkgs/update-athas#athas`):
- The platform-independent `node_modules` FOD hash matched cleanly on ARM64.
- Athas built from source and the GUI launched and operated normally.

### 2. Cargo Tests (`doCheck`) Investigation
I ran the test suite (`cargo test`) in the Nix build sandbox with `doCheck = true` to investigate the actual failure reasons:
- **104 out of 107 tests passed** (taking ~0.12s) with `tauri::test::mock_app()` running headlessly without needing any display server.
- The 3 failures are due to sandbox isolation and release-profile assumptions:
  1. `commands::development::cli::tests::keeps_current_foreign_and_other_channel_launchers`: checks `binary.exists()` for `/bin/bash`, which does not exist in the isolated Nix build sandbox (only `/bin/sh` is provided).
  2. `commands::development::cli::tests::launcher_preserves_arguments_and_the_callers_directory`: writes and executes a mock script with `#!/bin/bash` shebang, failing with exit status 127 in the sandbox.
  3. `commands::extensions::tests::test_get_bundled_extensions_path_contains_expected_structure`: `get_bundled_extensions_path` branches on `if cfg!(debug_assertions)`. Since `cargoCheckHook` defaults to `--profile release`, `debug_assertions` is disabled and Tauri returns `/usr/lib/test/bundled`, but the upstream test hardcodes an assertion expecting development tree layout `.../src/extensions/bundled`.

None of the tests actually require a display server, so I have removed the inaccurate comment.
