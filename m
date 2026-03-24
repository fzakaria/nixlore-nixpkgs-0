From: "lostmsu" <lostmsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] `codexia`, `codexia-web`: init at 0.26.0
Date: Tue, 24 Mar 2026 11:02:15 +0000
Message-ID: <502999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502999
X-GitHub-Login: lostmsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This packages [codexia](https://github.com/milisp/codexia) in nixpkgs at `0.26.0`.

- `codexia` packages the desktop Tauri application and also installs the built web assets.
- `codexia-web` packages the headless web server separately.
- The packaging disables updater artifacts.
- The package interface is overridable so downstream users can point either package at a fork or local checkout by overriding `source`, `cargoHash`, and `nodeModulesHash`.

I split `codexia-web` out because the project supports a headless server mode that is useful independently of the desktop application.

## Implementation notes

- Upstream ships `bun.lock` but not `pnpm-lock.yaml` in the release tarball, so frontend dependencies are vendored via a fixed-output Bun `node_modules` derivation.
- Updater endpoints and updater artifact generation are disabled in `tauri.conf.json` during the build.

## Override examples

Package-level overrides work directly:
```nix
pkgs.codexia.override {
  source = /path/to/codexia;
  cargoHash = "sha256-...";
  nodeModulesHash = "sha256-...";
}
```
```nix
pkgs.codexia-web.override {
  source = /path/to/codexia;
  cargoHash = "sha256-...";
  nodeModulesHash = "sha256-...";
}
```
## Testing

Built successfully:
```bash
nix-build -A codexia
nix-build -A codexia-web
```
Both desktop and and web server appear functional.

https://github.com/user-attachments/assets/868395d7-fa58-43ee-a7ea-0ac979823ea3

---
GitHub: https://github.com/NixOS/nixpkgs/pull/502999
base-commit: b7805ca5205c7c8bbb7555713130d25f1422661f
