From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snapx: init at 0.4.0
Date: Sun, 21 Jun 2026 18:12:24 +0000
Message-ID: <505537.c4762857131@nixpkgs.nixlore.dev>
In-Reply-To: <505537@nixpkgs.nixlore.dev>
References: <505537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505537#issuecomment-4762857131
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this patch should improve this somewhat. Still doesn't seem to work on my environment (Niri), but the flatpak doesn't either.
```diff
diff --git a/pkgs/by-name/sn/snapx/package.nix b/pkgs/by-name/sn/snapx/package.nix
index 40dc051cfc20..d713b923ddf7 100644
--- a/pkgs/by-name/sn/snapx/package.nix
+++ b/pkgs/by-name/sn/snapx/package.nix
@@ -1,48 +1,61 @@
 {
   lib,
   stdenv,
   buildDotnetModule,
   fetchFromGitHub,
   dotnetCorePackages,
-  copyDesktopItems,
   libiconv,
-  makeDesktopItem,
   ffmpeg_7,
   patchelf,
   pkg-config,
   llvm,
   clang,
   zlib,
   cargo,
   rustc,
   dbus,
-  xorg,
+  libx11,
+  libxcb,
+  libXrandr,
   libSM,
   libsecret,
+  glib, # gsettings
+  mesa-demos, # glxinfo
+  xrandr,
+  pciutils,
+  gnugrep,
+  gnused,
 }:
 
-buildDotnetModule rec {
+buildDotnetModule (finalAttrs: {
   pname = "snapx";
   version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "SnapXL";
     repo = "SnapX";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-Z7uqvtM0Q0UZSHcfjWPZVEJ8HqmlqTNQdvetPNwwVpA=";
   };
 
   dotnet-sdk = dotnetCorePackages.sdk_10_0;
   dotnet-runtime = dotnetCorePackages.runtime_10_0;
+  selfContainedBuild = true;
 
   nugetDeps = ./deps.json;
 
-  projectFile = [ "SnapX.Avalonia/SnapX.Avalonia.csproj" ];
+  projectFile = [
+    "SnapX.CLI/SnapX.CLI.csproj"
+    "SnapX.Avalonia/SnapX.Avalonia.csproj"
+  ];
 
-  executables = [ "snapx-ui" ];
+  executables = [
+    "snapx"
+    "snapx-ui"
+  ];
 
   dotnetFlags = [
     "-p:AvaloniaDisableTelemetry=true"
   ];
 
   nativeBuildInputs = [
@@ -52,82 +65,74 @@ buildDotnetModule rec {
     llvm
     clang
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     cargo
     rustc
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    copyDesktopItems
   ];
 
   buildInputs = [
     zlib
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     dbus
     libSM
     libsecret
-    xorg.libX11
-    xorg.libxcb
-    xorg.libXrandr
+    libx11
+    libxcb
+    libXrandr
   ];
 
   runtimeDeps = [
     ffmpeg_7
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     dbus
     libSM
     libsecret
-    xorg.libX11
-    xorg.libxcb
-    xorg.libXrandr
+    libx11
+    libxcb
+    libXrandr
   ];
 
   makeWrapperArgs = [
-    "--suffix PATH : ${lib.makeBinPath [ ffmpeg_7 ]}"
+    "--suffix PATH : ${
+      lib.makeBinPath [
+        ffmpeg_7
+        glib
+        mesa-demos
+        xrandr
+        pciutils
+        gnugrep
+        gnused
+      ]
+    }"
   ];
 
   env = {
     HOME = "/build";
     SKIP_MACOS_VERSION_CHECK = "1";
     ELEVATION_NOT_NEEDED = "1";
     PKGTYPE = "NIXPKGS";
     ALLOW_DOTNET_DOWNLOAD = "0";
   };
 
-  desktopItems = lib.optionals stdenv.hostPlatform.isLinux [
-    (makeDesktopItem {
-      name = "SnapX";
-      exec = "snapx-ui";
-      icon = "snapx";
-      desktopName = "SnapX";
-      categories = [
-        "Utility"
-        "Graphics"
-        "2DGraphics"
-      ];
-      terminal = false;
-      comment = meta.description;
-    })
-  ];
-
   postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
-    install -Dm644 SnapX.Avalonia/Assets/SnapX_Icon.ico $out/share/icons/hicolor/512x512/apps/snapx.png
+    mkdir -p $out/usr/share
+    cp -r packaging/usr/share/* $out/usr/share
   '';
 
   meta = with lib; {
     description = "Capture, share, and automate your screenshots (fork of ShareX)";
     longDescription = ''
       SnapX is a free, open-source, cross-platform tool that lets you capture or record
       any area of your screen and instantly share it with a single keypress.
       Upload images, videos, text, and more to multiple supported destinations.
     '';
     homepage = "https://github.com/SnapXL/SnapX";
-    changelog = "https://github.com/SnapXL/SnapX/releases/tag/v${version}";
+    changelog = "https://github.com/SnapXL/SnapX/releases/tag/v${finalAttrs.version}";
     license = licenses.gpl3Plus;
     mainProgram = "snapx-ui";
     platforms = platforms.unix;
     maintainers = with maintainers; [ philocalyst ];
   };
-}
+})
```
