From: "schickling" <schickling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix_2_28: meson unit-tests fail on Darwin (rapidcheck missing)
Date: Wed, 07 Jan 2026 09:58:14 +0000
Message-ID: <477685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477685
X-GitHub-Login: schickling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
On macOS (nix-darwin), building nix_2_28 with tests enabled fails during meson unit-tests because rapidcheck is not found.

### To Reproduce
1. On macOS, run: `nix build nixpkgs#nix_2_28` (or a `darwin-rebuild switch --flake ...` that pulls nix_2_28 with checks enabled).
2. Build fails in meson unit-tests with an error about rapidcheck missing.

### Expected behavior
nix_2_28 should build with tests, or the rapidcheck dependency should be wired in.

### Workaround
We locally override nix_2_28 on Darwin to disable `doCheck`/`doInstallCheck` and set `-Dunit-tests=false` in meson until this is fixed.

_(Filed on behalf of @schickling via Codex)_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/477685
