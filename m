From: "tchellomello" <tchellomello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hyprland: fails to build after glaze 7.9.1 -> 8.0.0 (#548864): CMake find_package(glaze) fails, falls back to a network FetchContent that can't work in the sandbox
Date: Tue, 04 Aug 2026 18:43:29 +0000
Message-ID: <549246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549246
X-GitHub-Login: tchellomello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`hyprland` fails to build after `glaze` 7.9.1 → 8.0.0 (#548864): CMake `find_package(glaze)` fails, falls back to a network `FetchContent` that can't work in the sandbox

### Describe the bug

After #548864 bumped `glaze` from `7.9.1` to `8.0.0`, `hyprland` (0.56.1) fails to build. Hyprland's `CMakeLists.txt` calls `find_package(glaze ...)`, which apparently can no longer resolve against the now-installed `glaze` 8.0.0 (major version bump — CMake config-mode version compatibility likely fails). CMake then falls back to its `FetchContent_MakeAvailable(glaze)` path to fetch `glaze` v7.2.0 directly via `git clone`, which is not possible inside the Nix build sandbox (no network, no `git`), so the build fails outright.

`hyprland` was already listed as one of the 26 rebuilds in #548864's own rebuild report, so this regression should be reproducible from that PR alone.

### Steps To Reproduce

1. On `nixos-unstable` at or after #548864 (glaze 8.0.0), build `hyprland`:
   ```
   nix build nixpkgs#hyprland
   ```

### Build log

```
-- Found Threads: TRUE
-- Found OpenGL: /nix/store/bcm3mwyfja8rd2y995vcnzq06b341nnz-libglvnd-1.7.…
-- glaze dependency not found, retrieving v7.2.0 with FetchContent
CMake Error at /nix/store/jfdn7bk2k40afmmaqv85b8v043jrigm5-cmake-4.3.4/sha…
  error: could not find git for clone of glaze
Call Stack (most recent call first):
  ...
  CMakeLists.txt:144 (FetchContent_MakeAvailable)

-- Configuring incomplete, errors occurred!
```

### Expected behavior

`hyprland` builds successfully against the `glaze` version provided by nixpkgs, without falling back to a network fetch.

### Additional context

Worked around locally by overlaying `glaze` back to `7.9.1` (last version before #548864) until this is resolved, either by nixpkgs pinning `glaze` to a version Hyprland supports, or by Hyprland/nixpkgs updating `hyprland`'s CMake invocation to satisfy `glaze` 8.0.0's find_package version check.

### Metadata

```console
$ nix-shell -p nix-info --run "nix-info -m"
system: "x86_64-linux", nixpkgs: nixos-unstable, rev e72e4f299401a3689d4b3d5fc6496b11db7064eb
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/549246
