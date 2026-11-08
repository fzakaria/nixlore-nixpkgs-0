From: "arturaz" <arturaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: moonlight-qt: stale QML disk cache after update makes 6.2.0 hang at "Starting Desktop" (qrc:/ QML isn't covered by dont-cache-nix-store-paths.patch)
Date: Sun, 08 Nov 2026 20:20:40 +0000
Message-ID: <585085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/585085
X-GitHub-Login: arturaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

After upgrading `moonlight-qt` from 6.1.0 to 6.2.0 (nixos-26.05, Qt 6.11.2), Moonlight hangs forever at "Starting Desktop..." and never sends the host a launch request. Its log shows:

```
Qt Warning: qrc:/gui/StreamSegue.qml:135: TypeError: Cannot call method 'connect' of undefined
```

Line 135 of 6.2.0's `StreamSegue.qml` is not a `connect` call: 6.2.0 is running 6.1.0's compiled QML from the disk cache in `~/.cache/Moonlight Game Streaming Project/Moonlight/qmlcache/` (all its files were dated from the last time 6.1.0 ran). Deleting that directory fixes it, and so does starting Moonlight with `QML_DISABLE_DISK_CACHE=1`.

This is upstream's moonlight-stream/moonlight-qt#2029 (and #2028). The maintainer fixed it in the Flatpak by turning the QML disk cache off there, so the nixpkgs package is still affected.

### Why nixpkgs' mitigation doesn't catch it

`qtdeclarative`'s `dont-cache-nix-store-paths.patch` only refuses to cache units whose URL path starts with the Nix store. Moonlight compiles its QML into the binary as Qt resources, so the units are `qrc:/gui/*.qml`. They still get cached, and as far as I can tell they're validated by the resources' timestamps, which are the same from one Nix build to the next. So after an update, the previous version's bytecode is reused. The same thing happened before as #174019 ("moonlight-qt tends to crash on startup after updates") and is in the family of #177720 and #541178.

### Steps to reproduce

1. Run `moonlight-qt` 6.1.0 (e.g. nixpkgs `7993f34ee47e28a3d607a525aadc6c94b73be728`) and open a host's app list, so `qmlcache` is filled.
2. Upgrade to 6.2.0 (e.g. nixpkgs `c56a87d8e41ce69bd2af57eb35dcc117a9dfca33`).
3. Start a stream: it hangs at "Starting Desktop...", with the warning above, and the host sees no `/launch` request.

### Expected behavior

Each Moonlight version uses its own QML, so the stream starts.

### Possible fixes

- In `pkgs/by-name/mo/moonlight-qt/package.nix`, set `qtWrapperArgs = [ "--set" "QML_DISABLE_DISK_CACHE" "1" ];`, like upstream's Flatpak. I've been running this as a wrapper and it fixes the problem.
- More generally, extend the qtdeclarative patch to `qrc:` units of applications in the Nix store, or make their cache key depend on the application binary.

### Metadata

- nixpkgs: nixos-26.05 at `c56a87d8e41ce69bd2af57eb35dcc117a9dfca33`
- moonlight-qt 6.2.0 (Qt 6.11.2, SDL 2.32.68 / SDL3 3.4.10), KDE Plasma 6 on Wayland, Intel graphics
- Host: Sunshine 2026.914

---
GitHub: https://github.com/NixOS/nixpkgs/issues/585085
