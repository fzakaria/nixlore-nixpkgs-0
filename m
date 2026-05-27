From: "alain-san" <alain-san@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: immich: plugin wasmPath persists a Nix store path in the DB, breaking immich-core after upgrade
Date: Wed, 27 May 2026 15:02:27 +0000
Message-ID: <524881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524881
X-GitHub-Login: alain-san
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The Immich plugin subsystem (introduced around Immich 2.5/2.7) stores the **absolute path** to a plugin's WebAssembly file in the database, in the `plugin.wasmPath` column. On NixOS this path points into the Nix store of the Immich package that was running *at install time* (e.g. `/nix/store/<hash>-immich-2.5.6/...`).

After upgrading the `services.immich.package` (or after the store path otherwise changes), Immich keeps reading the **stale** `wasmPath` from the DB instead of the current package's path. Once the old store path is garbage-collected, the core plugin fails to load on every startup:
```
ERROR [Api:PluginService] Failed to load plugin immich-core:
ERROR [Api:PluginService] Error: ENOENT: no such file or directory, open
'/nix/store/8scas56xy9wfxlw55lq3g1kzdlpjayqn-immich-2.5.6/lib/node_modules/immich/build/corePlugin/dist/plugin.wasm'
```
The server still starts and core functionality (upload, gallery, search, faces) works, but the `immich-core` plugin — which provides workflow **filters** (by filename, file type, person) and **actions** (archive, favorite, add to album) — is unavailable.

### Steps to reproduce

1. Deploy `services.immich.enable = true` on a given nixpkgs revision (Immich populates the `plugin` table with `wasmPath` = the current store path).
2. Bump nixpkgs so `pkgs.immich` resolves to a newer version (here `immich-2.5.6` → `immich-2.7.5`).
3. `nixos-rebuild switch` (or `boot` + reboot) and run `nix-collect-garbage` so the old store path is removed.
4. Restart `immich-server` and inspect the logs.

The plugin's `.wasm` file **does exist** in the new package — the manifest even references it relatively:
```
/nix/store/<new-hash>-immich-2.7.5/lib/node_modules/immich/build/corePlugin/dist/plugin.wasm
```
```json
// .../corePlugin/manifest.json
{ "name": "immich-core", "version": "2.0.1", "wasm": { "path": "dist/plugin.wasm" }, ... }
```
But the DB still holds the old absolute path:
```sql
SELECT name, version, "wasmPath", "updatedAt" FROM plugin;
-- name      | immich-core
-- version   | 2.0.1
-- wasmPath  | /nix/store/8scas56xy9wfxlw55lq3g1kzdlpjayqn-immich-2.5.6/.../dist/plugin.wasm
-- updatedAt | 2026-02-20   (install time, never refreshed on upgrade)
```
### Expected behavior

The bundled `immich-core` plugin should load regardless of how many times the package's store path changes. Either:
- the NixOS module / Immich should refresh `plugin.wasmPath` to the running package's path on startup, or
- the path stored should be stable across rebuilds (not a raw, GC-able store path).

### Workaround

There is **no UI/API way** to refresh it — the plugin API in 2.7.5 exposes only read routes (`GET /api/plugins`, `/api/plugins/:id`, `/api/plugins/triggers`). The only manual fix is an `UPDATE plugin SET "wasmPath" = ...` to the current store path, which must be redone on every upgrade and is fragile — so it's not a real fix.

### Notes

- No environment variable controls the plugin path; `immich-server` resolves and persists it internally.
- Impact is silent: the server starts fine, so users may not notice the core plugin is disabled until they try to use workflow filters/actions.

### Metadata

- nixpkgs revision: `64c08a7ca051951c8eae34e3e3cb1e202fe36786`
- NixOS: `26.05.20260523.64c08a7 (Yarara)`
- Immich: `2.5.6` → `2.7.5`, plugin `immich-core` `2.0.1`
- Module: `nixos/modules/services/web-apps/immich.nix`

cc @dotlambda @jvanbruegge @Scrumplex @titaniumtown @diogotcorreia

---
GitHub: https://github.com/NixOS/nixpkgs/issues/524881
