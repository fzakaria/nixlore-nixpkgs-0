From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: goverlay: fails to detect vkbasalt and vkcube on NixOS
Date: Sat, 14 Feb 2026 22:14:56 +0000
Message-ID: <490524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490524
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

GOverlay fails to detect `vkbasalt` and `vkcube` on NixOS, reporting both as missing dependencies even when they are properly installed.

## Root Cause

### vkbasalt

GOverlay's `CheckDependencies` in [`overlayunit.pas`](https://github.com/benjamimgois/goverlay/blob/1.7.4/overlayunit.pas) uses hardcoded FHS paths:

```pascal
if not FileExists('/usr/share/vulkan/implicit_layer.d/vkBasalt.json') and
   not FileExists('/usr/lib/libvkbasalt.so') and
   not FileExists('/usr/lib64/libvkbasalt.so') and
   not FileExists('/usr/lib/x86_64-linux-gnu/libvkbasalt.so') then
  Missing.Add('vkbasalt');
```

On NixOS, the vkbasalt layer is registered at `/run/opengl-driver/share/vulkan/implicit_layer.d/vkBasalt.json` via `hardware.graphics.extraPackages`, and the library lives in the nix store. None of the hardcoded paths exist.

### vkcube

GOverlay checks `IsCommandAvailable('vkcube')` (i.e. `which vkcube`) in its dependency check. The nixpkgs goverlay package wraps `pascube` into its PATH (which goverlay uses as a runtime fallback), but `vulkan-tools` (providing `vkcube`) is not included in the wrapper.

## Suggested Fix

In `package.nix`:

1. Add `vulkan-tools` to the `preFixup` PATH list (for `vkcube`)
2. Patch the vkbasalt detection to also check the NixOS path, e.g.:

```nix
postPatch = ''
  substituteInPlace overlayunit.pas \
    --replace-fail \
      "'/usr/share/vulkan/implicit_layer.d/vkBasalt.json'" \
      "'/usr/share/vulkan/implicit_layer.d/vkBasalt.json') or FileExists('/run/opengl-driver/share/vulkan/implicit_layer.d/vkBasalt.json'"
'';
```

Or use `substituteInPlace` to add `/run/opengl-driver/lib/vkbasalt/libvkbasalt.so` as an additional `FileExists` check.

## Steps to Reproduce

1. Install goverlay and vkbasalt on NixOS:
   ```nix
   # NixOS configuration
   hardware.graphics.extraPackages = [ pkgs.vkbasalt ];
   
   # home-manager
   home.packages = [ pkgs.goverlay ];
   ```
2. Launch `goverlay`
3. Observe "vkbasalt" and "vkcube" listed as missing dependencies

## Metadata

- NixOS (unstable)
- `goverlay` 1.7.4
- `vkbasalt` 0.3.2.10

---
GitHub: https://github.com/NixOS/nixpkgs/issues/490524
