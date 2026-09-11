From: "tuhtah" <tuhtah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tumbler: missing librsvg, webp-pixbuf-loader, etc. in buildInputs breaks SVG/WebP thumbnailing in XFCE
Date: Fri, 11 Sep 2026 03:45:29 +0000
Message-ID: <562119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562119
X-GitHub-Login: tuhtah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

When using XFCE on NixOS, applications relying on **Tumbler** (`xfdesktop-settings`, `ristretto`, `thunar`) fail to thumbnail and display SVG images (including the default desktop wallpaper `share/backgrounds/xfce/xfce-cp-dark.svg` shipped by `xfdesktop`).

## Root cause

In `pkgs/by-name/tu/tumbler/package.nix`, `librsvg`, `webp-pixbuf-loader`, `libheif`, and `libjxl` are passed into the derivation function arguments, but they are omitted from `buildInputs`:
```nix
  buildInputs = [
    libxfce4util
    ffmpegthumbnailer
    freetype
    gdk-pixbuf
    glib
    gst_all_1.gst-plugins-base
    libgepub
    libgsf
    libopenraw
    poppler
    # librsvg, webp-pixbuf-loader, libheif, libjxl are missing here!
  ];
```
Because `librsvg` and `webp-pixbuf-loader` are missing from `buildInputs`, `wrapGAppsNoGuiHook's` setup hook generates a truncated `gdk-pixbuf` `loaders.cache` that only includes core raster loaders.

During `postFixup`, `wrapGApp $out/lib/tumbler-1/tumblerd` hardcodes this truncated cache into `tumblerd's` wrapper (`GDK_PIXBUF_MODULE_FILE=/nix/store/<hash>-gdk-pixbuf-<version>/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache`), completely overriding any host/system-level `GDK_PIXBUF_MODULE_FILE` and preventing `tumblerd` from processing `image/svg+xml` or `image/webp`.

## Proposed fix

Add the missing image loaders/libraries to `buildInputs` in `pkgs/by-name/tu/tumbler/package.nix`:
```diff
   buildInputs = [
     libxfce4util
     ffmpegthumbnailer
     freetype
     gdk-pixbuf
     glib
     gst_all_1.gst-plugins-base
     libgepub
     libgsf
+    libheif
+    libjxl
     libopenraw
+    librsvg
     poppler
+    webp-pixbuf-loader
   ];
```
## Workaround

Adding this overlay to `configuration.nix` resolves the problem:
```nix
nixpkgs.overlays = [
  (final: prev: {
    tumbler = prev.tumbler.overrideAttrs (oldAttrs: {
      buildInputs = (oldAttrs.buildInputs or [ ]) ++ [
        prev.librsvg
        prev.webp-pixbuf-loader
        prev.libheif
        prev.libjxl
      ];
    });
    xfce = prev.xfce // {
      tumbler = final.tumbler;
    };
  })
];
```
### Steps to reproduce

1. Enable XFCE in `configuration.nix`:
   ```nix
   services.xserver.desktopManager.xfce.enable = true;
   ```
2. In an XFCE session open **Settings -> Desktop -> Background**
3. The .svg wallpapers do not appear in the selection list. Opening the images in `ristretto` also fails to generate thumbnails.

### Expected behaviour

All bundled XFCE4 background images should show in the wallpaper selection dialog.

### Screenshots

- Tumbler without librsvg support, only `xfce-blue.jpg` gets displayed (none of the SVG backgrounds):
   https://github.com/user-attachments/assets/30ecaff2-5982-4db4-a4c1-3abe9f1ba390

- Folder with packaged XFCE4 backgrounds:
   https://github.com/user-attachments/assets/279f8b58-74aa-4eca-8771-8be9fdd94862

- Tumbler built with librsvg in buildInputs:
   https://github.com/user-attachments/assets/b1adcf1a-3954-4fa0-bddd-602e65da6239

### Additional context

Note that SVG rendering and processing itself in XFCE4 and apps (`ristrettro`) works fine. Only functionality relying on thumbnail generation is affected (as `tumbler` is missing SVG support).

### System metadata

- System: x86_64-linux
- **NixOS** version: **26.05.20260909.6aefcda (Yarara)**
- **xfdesktop** version: **4.20.2**
- **tumbler** version: **4.20.1**

### Notify maintainers

@bobby285271 @romildo @muscaln

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/562119
