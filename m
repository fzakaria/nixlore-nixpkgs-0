From: "jappeace-sloth" <jappeace-sloth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] androidenv.ndk-bundle: use jdk_headless instead of jdk
Date: Wed, 08 Apr 2026 14:03:08 +0000
Message-ID: <507955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507955
X-GitHub-Login: jappeace-sloth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Switch the Android NDK bundle's runtime JDK dependency from `jdk` (full OpenJDK, ~864 MB closure) to `jdk_headless` (~607 MB closure).

`ndk-build` only invokes `java`/`javac` — it never uses AWT, Swing, or any GUI capability. The full JDK pulls in GTK+3, icu4c, harfbuzz, cups, and systemd (~257 MB of desktop libraries) that are completely unused.

## Change

One-line change in `pkgs/development/mobile/androidenv/ndk-bundle/default.nix`: `jdk` → `jdk_headless` in the `runtime_paths` list.

## Impact

- Saves ~257 MB of closure size for any derivation depending on the NDK bundle
- No functional change — `java` and `javac` remain available in PATH
- Particularly beneficial for CI and cross-compilation environments (e.g., Android cross-GHC builds)

## Things done

- [x] Built on platform(s)
  - [x] x86_64-linux

---
GitHub: https://github.com/NixOS/nixpkgs/pull/507955
base-commit: 77bbd72922d6b9f52151cea2d0dcbbf9f2581b69
