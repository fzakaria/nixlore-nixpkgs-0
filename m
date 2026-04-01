From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imageglass: init at 10.0.6.906
Date: Wed, 01 Apr 2026 03:25:29 +0000
Message-ID: <505538.patch.fb4a139a1089@nixpkgs.nixlore.dev>
In-Reply-To: <505538@nixpkgs.nixlore.dev>
References: <505538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505538/commits/fb4a139a10891b06c748413cfd268712760fa6e0
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6-luna)
---
 pkgs/by-name/im/imageglass/deps.json          | 252 ++++++++++++++++++
 ...itialize-theme-with-platform-default.patch |  47 ++++
 pkgs/by-name/im/imageglass/package.nix        | 234 ++++++++++++++++
 3 files changed, 533 insertions(+)
 create mode 100644 pkgs/by-name/im/imageglass/deps.json
 create mode 100644 pkgs/by-name/im/imageglass/linux-initialize-theme-with-platform-default.patch
 create mode 100644 pkgs/by-name/im/imageglass/package.nix

diff --git a/pkgs/by-name/im/imageglass/deps.json b/pkgs/by-name/im/imageglass/deps.json
new file mode 100644
index 000000000000..cd168dccbc46
--- /dev/null
+++ b/pkgs/by-name/im/imageglass/deps.json
@@ -0,0 +1,252 @@
+[
+  {
+    "pname": "Avalonia",
+    "version": "12.1.2",
+    "hash": "sha256-mZh0FMY6w5kzRqhKhSAG35Y/+Dn5bRQFV+4x+IUNsI8="
+  },
+  {
+    "pname": "Avalonia.Angle.Windows.Natives",
+    "version": "2.1.27548.20260419",
+    "hash": "sha256-dtZ5AQl+kXPRVe/EwrfSyOMSLywuBBUCjrDIhHijhvk="
+  },
+  {
+    "pname": "Avalonia.BuildServices",
+    "version": "11.3.2",
+    "hash": "sha256-6wx06tjSKWQOlX2czdp6Wh0nuwVapx5qf/s8Qj5we40="
+  },
+  {
+    "pname": "Avalonia.Controls.ColorPicker",
+    "version": "12.1.2",
+    "hash": "sha256-wK+8S+PYFJahG6gJDx0oKB4e+ltfsPEq11vWCv+XFIc="
+  },
+  {
+    "pname": "Avalonia.Desktop",
+    "version": "12.1.2",
+    "hash": "sha256-wsNZFYW6jH9D8fx54xwAEsbpjqGsxzwbGlj+MVf2ZHo="
+  },
+  {
+    "pname": "Avalonia.Fonts.Inter",
+    "version": "12.1.2",
+    "hash": "sha256-Arv2YbLBb7mDoeiTPk5KukrmThsTj/KvxfEcfH0D0Kg="
+  },
+  {
+    "pname": "Avalonia.FreeDesktop",
+    "version": "12.1.2",
+    "hash": "sha256-Esxo2rYv/MSVmdWqY5nu1Vd4YcAr87mg4o56maQaaSs="
+  },
+  {
+    "pname": "Avalonia.FreeDesktop.AtSpi",
+    "version": "12.1.2",
+    "hash": "sha256-XMWyVgn3S5x9Z0fzffD2lSQvhJKMCjLDUlFizUqp4aQ="
+  },
+  {
+    "pname": "Avalonia.HarfBuzz",
+    "version": "12.1.2",
+    "hash": "sha256-M2+qSEJk3MncUvFQmA5I5S+Vjf7o5aHnpgXqbbrVT2s="
+  },
+  {
+    "pname": "Avalonia.Native",
+    "version": "12.1.2",
+    "hash": "sha256-46paePGddiQlQqvy6fg/QLmlKaV6B1tDbckd/pRYWMk="
+  },
+  {
+    "pname": "Avalonia.Remote.Protocol",
+    "version": "12.1.2",
+    "hash": "sha256-IPuepoUzVR+llgU9CInvkrTYW00CVHdzewzE6QYcZV0="
+  },
+  {
+    "pname": "Avalonia.Skia",
+    "version": "12.0.0",
+    "hash": "sha256-w8i8lTkf3yp78rPxg7LlcsrKF/K3J7ATOTy3D/Bt6CA="
+  },
+  {
+    "pname": "Avalonia.Skia",
+    "version": "12.1.2",
+    "hash": "sha256-K4vnkvwFFGdbPKzpfD+MCKbY3fmmCMroSzJanPVlI0A="
+  },
+  {
+    "pname": "Avalonia.Themes.Fluent",
+    "version": "12.1.2",
+    "hash": "sha256-wBngLXs5jn3Pk+UWz+uz9ftGPOStpt++NQTHswsvPr8="
+  },
+  {
+    "pname": "Avalonia.Win32",
+    "version": "12.1.2",
+    "hash": "sha256-vcVvzUkvG7ByiuTKuN0ZhrRZYyW8ynNIdVkHkLUZYII="
+  },
+  {
+    "pname": "Avalonia.X11",
+    "version": "12.1.2",
+    "hash": "sha256-lu2v/wUT7MGeCood/qfjizTrf8Bq1Nd/wpjcrrdMWOw="
+  },
+  {
+    "pname": "AvaloniaUI.DiagnosticsSupport",
+    "version": "2.2.3",
+    "hash": "sha256-JIFcmHnxVAreGaFJ7nK1RESg0zYINL6Zyc79k2QwFUk="
+  },
+  {
+    "pname": "D2Phap.FileWatcherEx",
+    "version": "3.0.0",
+    "hash": "sha256-dy/jcd6R4T/lDVd0afHc5mFVg23Undg3iqAmvVWkltA="
+  },
+  {
+    "pname": "ExCSS",
+    "version": "4.3.1",
+    "hash": "sha256-nNn5+YEaqKSULhtDsImNEyndU/MHna7VpZNUExmo80o="
+  },
+  {
+    "pname": "HarfBuzzSharp",
+    "version": "8.3.1.3",
+    "hash": "sha256-/+ZEhjpOs8B4tMPw3vDyuQqGGZHJEWvy3WaKMaDwmrU="
+  },
+  {
+    "pname": "HarfBuzzSharp.NativeAssets.Linux",
+    "version": "8.3.1.3",
+    "hash": "sha256-feWOna/8ncvmrq7CxnDczv1facV2poZV5R+OyCtocpU="
+  },
+  {
+    "pname": "HarfBuzzSharp.NativeAssets.macOS",
+    "version": "8.3.1.3",
+    "hash": "sha256-6WKsJ/jF9pHnaWcQvaezc5AV6flu3XsOxQs7i4BGYJs="
+  },
+  {
+    "pname": "HarfBuzzSharp.NativeAssets.WebAssembly",
+    "version": "8.3.1.3",
+    "hash": "sha256-arBiI82fXPjAqftqnG7Wc3BRzZ6+vKd7b58vQSWJVk0="
+  },
+  {
+    "pname": "HarfBuzzSharp.NativeAssets.Win32",
+    "version": "8.3.1.3",
+    "hash": "sha256-WNUQmLWVFSwBKT9x7UdhSz9T2FA7wibvwjuPew/3yUM="
+  },
+  {
+    "pname": "ImageGlass.SDK",
+    "version": "1.2.0",
+    "hash": "sha256-+CBgxP/M0UbyTUdF5KKi1oFFn7NElpb5EmTGdQ0TF/c="
+  },
+  {
+    "pname": "Magick.NET-Q16-HDRI-OpenMP-arm64",
+    "version": "14.17.1",
+    "hash": "sha256-Z/GvDBOMTtmJ0tITK1oavSqshDPzkUA9vGKTt3St1sE="
+  },
+  {
+    "pname": "Magick.NET-Q16-HDRI-arm64",
+    "version": "14.17.1",
+    "hash": "sha256-KnZ8B06A0xYDnnU+KhlLvmSJjMtFWUp0oth9gKY7Tfw="
+  },
+  {
+    "pname": "Magick.NET-Q16-HDRI-OpenMP-x64",
+    "version": "14.17.1",
+    "hash": "sha256-+tOceZsnofDdM8t9e7AxttLgxaH2/e9ZlfyH4QzzvF0="
+  },
+  {
+    "pname": "Magick.NET.Core",
+    "version": "14.17.1",
+    "hash": "sha256-nYIxGzdemUAWJwgOq7BOv8nN66k8OzitARyHjfZQGDk="
+  },
+  {
+    "pname": "MicroCom.Runtime",
+    "version": "0.11.6",
+    "hash": "sha256-RTr200R3sZuyxi0XQ25ox2p1kVt5R1CbH/YBs21+eNg="
+  },
+  {
+    "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
+    "version": "8.0.0",
+    "hash": "sha256-75KzEGWjbRELczJpCiJub+ltNUMMbz5A/1KQU+5dgP8="
+  },
+  {
+    "pname": "Microsoft.Extensions.Logging.Abstractions",
+    "version": "8.0.0",
+    "hash": "sha256-Jmddjeg8U5S+iBTwRlVAVLeIHxc4yrrNgqVMOB7EjM4="
+  },
+  {
+    "pname": "Microsoft.IO.RecyclableMemoryStream",
+    "version": "3.0.1",
+    "hash": "sha256-unFg/5EcU/XKJbob4GtQC43Ydgi5VjeBGs7hfhj4EYo="
+  },
+  {
+    "pname": "NativeMemoryArray",
+    "version": "1.2.2",
+    "hash": "sha256-ZOjNOqc+8mRKaIwhzO2lzqx+4T7tyZ5akmEza2KVHrk="
+  },
+  {
+    "pname": "NetCoreAudio",
+    "version": "2.0.1",
+    "hash": "sha256-aqMVYpW/CbcxolzF8Qd3rwXyC1kCG3+o6pYeSrb5U0k="
+  },
+  {
+    "pname": "ShimSkiaSharp",
+    "version": "5.1.1",
+    "hash": "sha256-dusvqnuofmzxcALMFAAsJK2a08H4WNjwXwWk368xau0="
+  },
+  {
+    "pname": "SkiaSharp",
+    "version": "3.119.2",
+    "hash": "sha256-A9F397K5FfLeOsNZacKmUh4IU/WMK60B4Z6TEtS/oqo="
+  },
+  {
+    "pname": "SkiaSharp",
+    "version": "3.119.4",
+    "hash": "sha256-4ypEnTGUXAudFp61vGduHj9YmqtpiI5J1wP9wcOEwXY="
+  },
+  {
+    "pname": "SkiaSharp.NativeAssets.Linux",
+    "version": "3.119.4",
+    "hash": "sha256-+uBVQFmxEH73iI5GwgvftUhAHvenpvc5GtT63HQy1Qo="
+  },
+  {
+    "pname": "SkiaSharp.NativeAssets.macOS",
+    "version": "3.119.4",
+    "hash": "sha256-9/L1Oc5bujN6pKjW6sJcr1jL3RLt8/Mt3MmClOcwzyw="
+  },
+  {
+    "pname": "SkiaSharp.NativeAssets.WebAssembly",
+    "version": "3.119.4",
+    "hash": "sha256-xLfsWBsFFpv5Qg79GIMi+5CM6YDfcg//oywNlB5Y3J0="
+  },
+  {
+    "pname": "SkiaSharp.NativeAssets.Win32",
+    "version": "3.119.4",
+    "hash": "sha256-WlaYsbTh/cn/6YaN9odNtfpp8hpN52unGgGlQum0M5E="
+  },
+  {
+    "pname": "Svg.Animation",
+    "version": "5.1.1",
+    "hash": "sha256-mXcfShsZh2D9r79feD8Btv2y7kBDjsqca+0sB0/bToc="
+  },
+  {
+    "pname": "Svg.Controls.Skia.Avalonia",
+    "version": "12.0.0.13",
+    "hash": "sha256-VuuF97bbrU3sBJG+A8da87pllN1qiu3qnBpM85kcF8Q="
+  },
+  {
+    "pname": "Svg.Custom",
+    "version": "5.1.1",
+    "hash": "sha256-0wxNoAJHEXM7aH3N6hqxlIiG2sGuMKiLWuSyE80zBgY="
+  },
+  {
+    "pname": "Svg.Model",
+    "version": "5.1.1",
+    "hash": "sha256-JnOJYoRZxnRKRdgiUbfwvz4PHDat2TyngCM7O/jN2YY="
+  },
+  {
+    "pname": "Svg.SceneGraph",
+    "version": "5.1.1",
+    "hash": "sha256-Uag4IC+BwBgw5Dawozpl4/km9cwuL8vLDTsVJtw9098="
+  },
+  {
+    "pname": "Svg.Skia",
+    "version": "5.1.1",
+    "hash": "sha256-P8TI6uzXppCtCBj0ctD9/T0AvDBj7O1NTXc2KGWNewk="
+  },
+  {
+    "pname": "System.IO.Hashing",
+    "version": "10.0.11",
+    "hash": "sha256-/jfgyL1M+xs27yRJeg/RJimNSHuzuiqhV241pvfooac="
+  },
+  {
+    "pname": "Tmds.DBus.Protocol",
+    "version": "0.94.1",
+    "hash": "sha256-T3HQasQOcl/7zxt5hT3ZMhhpWoTyPTb6/IX0d6TJWA8="
+  }
+]
diff --git a/pkgs/by-name/im/imageglass/linux-initialize-theme-with-platform-default.patch b/pkgs/by-name/im/imageglass/linux-initialize-theme-with-platform-default.patch
new file mode 100644
index 000000000000..96c015ab7e0d
--- /dev/null
+++ b/pkgs/by-name/im/imageglass/linux-initialize-theme-with-platform-default.patch
@@ -0,0 +1,47 @@
+--- a/source/ImageGlass.Lib/App.axaml.cs
++++ b/source/ImageGlass.Lib/App.axaml.cs
+@@ -101,0 +102 @@
++        PlatformSettings?.ColorValuesChanged += PlatformSettings_ColorValuesChanged;
+@@ -103 +103,0 @@
+-        PlatformSettings?.ColorValuesChanged += PlatformSettings_ColorValuesChanged;
+@@ -609,21 +609,19 @@
+-        // load theme for the first time
+-        // NOTE: on Linux, we skip this because we need to wait for the first ColorValuesChanged event
+-        // to get the system dark mode.
+-        if (BHelper.OS != OSType.Linux)
+-        {
+-            var info = PlatformSettings!.GetColorValues();
+-            var isSystemDarkMode = info.ThemeVariant == PlatformThemeVariant.Dark;
+-
+-            // sync the global: ColorValuesChanged only fires on later OS theme changes, so without
+-            // this Core.IsSystemDarkMode would stay at its default and mis-resolve live theme re-applies
+-            Core.IsSystemDarkMode = isSystemDarkMode;
+-
+-            try
+-            {
+-                await ApplyThemePackAsync(isSystemDarkMode, info.AccentColor1);
+-            }
+-            catch (Exception ex)
+-            {
+-                var isContinue = await ModalWindow.ShowUnhandledErrorAsync(ex);
+-                if (!isContinue) return;
+-            }
++        // Seed the initial theme from the platform's current values on every OS. On Linux,
++        // Avalonia populates these asynchronously from the desktop portal; in a portal-less
++        // X11 session no ColorValuesChanged event may arrive, so waiting for it prevents the
++        // main window (and initial image load) from ever starting. The listener is already
++        // registered above and reapplies the theme when portal values arrive later.
++        var info = PlatformSettings!.GetColorValues();
++        var isSystemDarkMode = info.ThemeVariant == PlatformThemeVariant.Dark;
++
++        // sync the global so later theme re-applies use the current platform appearance
++        Core.IsSystemDarkMode = isSystemDarkMode;
++
++        try
++        {
++            await ApplyThemePackAsync(isSystemDarkMode, info.AccentColor1);
++        }
++        catch (Exception ex)
++        {
++            var isContinue = await ModalWindow.ShowUnhandledErrorAsync(ex);
++            if (!isContinue) return;
diff --git a/pkgs/by-name/im/imageglass/package.nix b/pkgs/by-name/im/imageglass/package.nix
new file mode 100644
index 000000000000..846d28514521
--- /dev/null
+++ b/pkgs/by-name/im/imageglass/package.nix
@@ -0,0 +1,234 @@
+{
+  lib,
+  stdenv,
+  buildDotnetModule,
+  copyDesktopItems,
+  dotnetCorePackages,
+  fetchFromGitHub,
+  makeDesktopItem,
+  makeBinaryWrapper,
+  makeWrapper,
+  libicns,
+  autoPatchelfHook,
+  alsa-utils,
+  fontconfig,
+  freetype,
+  glib,
+  icu,
+  libGL,
+  libx11,
+  libxcursor,
+  libxext,
+  libxfixes,
+  libxi,
+  libxrandr,
+  libxrender,
+  libice,
+  libsm,
+  libxcb,
+  libxkbcommon,
+  mesa,
+  openssl,
+  xdg-utils,
+  zlib,
+  nix-update-script,
+}:
+buildDotnetModule (finalAttrs: {
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  pname = "imageglass";
+  version = "10.0.6.906";
+
+  src = fetchFromGitHub {
+    owner = "d2phap";
+    repo = "ImageGlass";
+    tag = finalAttrs.version;
+    hash = "sha256-JfdIAf7ctmY1EjWDqXd202OVWCjFssWyPFEuyeTxM/M=";
+  };
+
+  patches = [ ./linux-initialize-theme-with-platform-default.patch ];
+
+  projectFile =
+    if stdenv.hostPlatform.isLinux then
+      "source/ImageGlass.Linux/ImageGlass.Linux.csproj"
+    else
+      "source/ImageGlass.Mac/ImageGlass.Mac.csproj";
+
+  nugetDeps = ./deps.json;
+
+  dotnet-sdk = dotnetCorePackages.sdk_10_0;
+  dotnet-runtime = dotnetCorePackages.runtime_10_0;
+  executables = [ "ImageGlass" ];
+  selfContainedBuild = false;
+
+  # The upstream projects default to trimmed, single-file NativeAOT builds.
+  # Nix supplies the .NET runtime separately, so use a regular apphost here
+  dotnetFlags = [
+    "-p:Platform=${if stdenv.hostPlatform.isAarch64 then "ARM64" else "x64"}"
+    "-p:PublishAot=false"
+    "-p:PublishReadyToRun=false"
+    "-p:PublishSingleFile=false"
+    "-p:PublishTrimmed=false"
+  ];
+
+  nativeBuildInputs =
+    lib.optionals stdenv.hostPlatform.isLinux [
+      autoPatchelfHook
+      copyDesktopItems
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      libicns
+      makeBinaryWrapper
+    ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux (
+    map lib.getLib [
+      stdenv.cc.cc
+      fontconfig
+      freetype
+      icu
+      libGL
+      libx11
+      libxcursor
+      libxext
+      libxfixes
+      libxi
+      libxrandr
+      libxrender
+      libice
+      libsm
+      libxcb
+      libxkbcommon
+      mesa
+      openssl
+      zlib
+    ]
+  );
+
+  runtimeDeps = finalAttrs.buildInputs;
+
+  preInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
+    makeWrapperArgs+=(
+      --prefix PATH : ${
+        lib.makeBinPath [
+          alsa-utils
+          glib
+          xdg-utils
+        ]
+      }
+    )
+  '';
+
+  postInstall = ''
+    cp -r source/__assets/__app/. "$out/lib/imageglass/"
+    rm -rf "$out/lib/imageglass/_ext_icons"
+    rm -f "$out/lib/imageglass"/*.pdb
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    install -Dm644 source/__assets/logo_c.svg \
+      "$out/share/icons/hicolor/scalable/apps/imageglass.svg"
+  '';
+
+  desktopItems = lib.optional stdenv.hostPlatform.isLinux (makeDesktopItem {
+    name = "imageglass";
+    exec = "imageglass %F";
+    icon = "imageglass";
+    desktopName = "ImageGlass";
+    genericName = "Image viewer";
+    comment = finalAttrs.meta.description;
+    categories = [
+      "Graphics"
+      "Viewer"
+    ];
+    startupNotify = true;
+    mimeTypes = [
+      "image/jpeg"
+      "image/png"
+      "image/gif"
+      "image/bmp"
+      "image/tiff"
+      "image/svg+xml"
+      "image/webp"
+      "image/avif"
+      "image/heic"
+      "image/heif"
+      "image/x-icon"
+      "image/vnd.microsoft.icon"
+      "image/x-tga"
+      "image/x-xcf"
+      "image/x-portable-pixmap"
+      "image/x-portable-graymap"
+      "image/x-portable-bitmap"
+      "image/x-portable-anymap"
+      "image/x-exr"
+      "image/x-radiance"
+      "image/x-dds"
+      "image/x-adobe-dng"
+      "image/x-canon-cr2"
+      "image/x-canon-cr3"
+      "image/x-canon-crw"
+      "image/x-nikon-nef"
+      "image/x-nikon-nrw"
+      "image/x-sony-arw"
+      "image/x-sony-sr2"
+      "image/x-sony-srf"
+      "image/x-panasonic-raw"
+      "image/x-panasonic-rw2"
+      "image/x-olympus-orf"
+      "image/x-fuji-raf"
+      "image/x-kodak-dcr"
+      "image/x-pentax-pef"
+      "image/x-samsung-srw"
+      "image/vnd.adobe.photoshop"
+    ];
+  });
+
+  postFixup =
+    lib.optionalString stdenv.hostPlatform.isDarwin ''
+      app="$out/Applications/ImageGlass.app"
+      mkdir -p "$app/Contents/MacOS" "$app/Contents/Resources"
+
+      cp "$src/source/__assets/mac/Info.plist" "$app/Contents/Info.plist"
+
+      # The escaped dollar is required by substituteInPlace's Bash-backed
+      substituteInPlace "$app/Contents/Info.plist" \
+        --replace-quiet "\''${IG_VERSION}" "${finalAttrs.version}" \
+        --replace-quiet "\''${IG_SHORT_VERSION}" "${lib.concatStringsSep "." (lib.take 3 (lib.splitVersion finalAttrs.version))}" \
+        --replace-quiet "\''${IG_BUILD}" "${lib.last (lib.splitVersion finalAttrs.version)}"
+
+      mv "$out/bin/ImageGlass" "$out/bin/.imageglass-wrapper"
+      mv "$out/bin/.imageglass-wrapper" "$out/bin/imageglass"
+
+      # The upstream ICNS has opaque white corners.
+      ${lib.getExe' libicns "png2icns"} \
+        "$app/Contents/Resources/logo.icns" "$src/source/__assets/logo_c_512.png"
+      makeBinaryWrapper "$out/bin/imageglass" "$app/Contents/MacOS/ImageGlass"
+    ''
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
+      ln -s "$out/bin/ImageGlass" "$out/bin/imageglass"
+    '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Fast, modern image viewer for 90+ image formats";
+    longDescription = ''
+      ImageGlass is a fast, modern and lightweight image viewer supporting more
+      than 90 image formats, including common, raw camera and high-dynamic-range
+      images.
+    '';
+    homepage = "https://imageglass.org";
+    downloadPage = "https://github.com/d2phap/ImageGlass/releases";
+    changelog = "https://github.com/d2phap/ImageGlass/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = [ ];
+    mainProgram = "imageglass";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "aarch64-darwin"
+    ];
+  };
+})
