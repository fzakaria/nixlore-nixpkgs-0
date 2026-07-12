From: "rokokol" <rokokol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qtdeclarative: QML disk cache still serves stale bytecode for content loaded via /run/current-system (sddm greeter)
Date: Sun, 12 Jul 2026 20:16:17 +0000
Message-ID: <541178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541178
X-GitHub-Login: rokokol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`dont-cache-nix-store-paths.patch` (qtdeclarative) suppresses the QML disk
cache only for source paths starting with `/nix/store`:
```cpp
if (unitUrl.path().startsWith(QStringLiteral("/nix/store"))) {
    // Refusing to save bytecode for bare @nixStore@ path.
    return false;
}
```
But the NixOS sddm module loads greeter themes via a *stable symlink* path,
not a store path — `nixos/modules/services/display-managers/sddm.nix`:
```nix
Theme.ThemeDir = "/run/current-system/sw/share/sddm/themes";
```
So a theme's `Main.qml` is loaded as
`/run/current-system/sw/share/sddm/themes/<name>/Main.qml`. That does not
start with `/nix/store`, so the guard never fires and Qt writes/reads the
disk cache in `/var/lib/sddm/.cache/qmlcache/`. Since every file in the store
has `mtime = 1` (1970) and this path never changes across rebuilds, Qt's
timestamp-based cache validation concludes the theme is unchanged and serves
stale compiled bytecode forever. Theme edits are invisible on the real login
screen until `/var/lib/sddm/.cache` is deleted by hand.

This is a gap in the mitigation from #197010 / #177720: it reappears for any
Qt/QML content loaded through the `/run/current-system`, `/run/booted-system`,
`~/.nix-profile`, or `/nix/var/nix/profiles/...` symlinks rather than a bare
`/nix/store` path.

### Steps to reproduce

1. Ship a custom SDDM QML theme as a NixOS package (`services.displayManager.sddm.theme`).
2. `nixos-rebuild switch`, log in once (populates `/var/lib/sddm/.cache`).
3. Edit a visible string in the theme's QML, `nixos-rebuild switch`, restart
   `display-manager` (or reboot).
4. Real login screen still shows the old string.
5. `sddm-greeter-qt6 --test-mode --theme /nix/store/<hash>-...theme/...` shows
   the *new* string (store path -> caught by the guard + unique per rebuild).
6. `rm -rf /var/lib/sddm/.cache` -> next login shows the new string.

Workaround: `services.displayManager.sddm.settings.General.GreeterEnvironment`
with `QML_DISABLE_DISK_CACHE=1`.

### Expected behaviour

QML content that resolves into the nix store should not be disk-cached
(or should be correctly invalidated) regardless of whether it is loaded via
`/nix/store` directly or via a `/run/current-system` / profile symlink.

### Possible fixes

- Canonicalize (`realpath`) `unitUrl` before the `startsWith("/nix/store")`
  check in `dont-cache-nix-store-paths.patch`, so symlinked-into-store paths
  are also excluded.
- And/or set `QML_DISABLE_DISK_CACHE=1` in the sddm module's default
  `GreeterEnvironment` (the greeter is short-lived; disk cache buys nothing).

### Additional context

Related: #197010, #177720.

Disclosure: this report was drafted with the assistance of an LLM
(Claude, Opus 4.8) and reviewed and verified by me before submission.

cc @NixOS/qt-kde @K900 @tpwrules

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.35, NixOS, 26.11 (Zokor), 26.11.20260616.567a49d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/pfwrb65dsv8phlsf1m98bvz11cvgb290-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/541178
