From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] partydeck: init at 0.8.6
Date: Wed, 20 May 2026 19:46:01 +0000
Message-ID: <522351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522351
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

- Added `gamescope-kbm`, the PartyDeck gamescope fork with keyboard and mouse device filtering support.
- Added `partydeck` 0.8.6 and wrapped its runtime dependencies.
- Wrapped PartyDeck with `gamescope-kbm` in `PATH`; stock `gamescope` is intentionally not included in the wrapper closure.
- Patched the upstream v0.8.6 `Cargo.toml` package version from `0.8.5` to `0.8.6`; `Cargo.lock` is left unchanged so cargo vendor validation matches upstream.

## Testing

- `nixfmt pkgs/by-name/ga/gamescope-kbm/package.nix pkgs/by-name/pa/partydeck/package.nix`
- `deadnix pkgs/by-name/ga/gamescope-kbm/package.nix pkgs/by-name/pa/partydeck/package.nix`
- `statix check pkgs/by-name/ga/gamescope-kbm/package.nix pkgs/by-name/pa/partydeck/package.nix`
- `git diff --check origin/master...HEAD`
- `nix eval --impure --expr 'let pkgs = import ./. {}; in { partydeck = pkgs.partydeck.name; gamescopeKbm = pkgs.gamescope-kbm.name; hasFork = builtins.elem pkgs.gamescope-kbm pkgs.partydeck.runtimePath; hasStockGamescope = builtins.elem pkgs.gamescope pkgs.partydeck.runtimePath; }'`
- `nix-instantiate -A gamescope-kbm`
- `nix-instantiate -A partydeck`
- `nix-build -A partydeck`
- `nixpkgs-review rev HEAD -b master --no-shell --print-result`

`nixpkgs-review` result on `x86_64-linux`: 2 packages built: `gamescope-kbm`, `partydeck`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/522351
base-commit: 9d4ceecc846cc0c2b7a0c169da3bd28eb0ec23c8
