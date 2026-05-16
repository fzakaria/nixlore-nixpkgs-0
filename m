From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hurrican: init at 1.0.9.3-unstable-2026-04-05
Date: Sat, 16 May 2026 03:50:56 +0000
Message-ID: <520711.patch.caccf893ad8f@nixpkgs.nixlore.dev>
In-Reply-To: <520711@nixpkgs.nixlore.dev>
References: <520711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520711/commits/caccf893ad8f3a67bf023260ca7a4ce94fceb56d
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6-luna)
---
 pkgs/by-name/hu/hurrican/package.nix | 130 +++++++++++++++++++++++++++
 1 file changed, 130 insertions(+)
 create mode 100644 pkgs/by-name/hu/hurrican/package.nix

diff --git a/pkgs/by-name/hu/hurrican/package.nix b/pkgs/by-name/hu/hurrican/package.nix
new file mode 100644
index 000000000000..1fdaca8557dc
--- /dev/null
+++ b/pkgs/by-name/hu/hurrican/package.nix
@@ -0,0 +1,130 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  pkg-config,
+  SDL2,
+  SDL2_image,
+  SDL2_mixer,
+  libwebp,
+  libtiff,
+  libjpeg,
+  libpng,
+  zlib,
+  libepoxy,
+  libGL,
+  glm,
+  openmptSupport ? false,
+  libopenmpt,
+  copyDesktopItems,
+  makeDesktopItem,
+}:
+
+stdenv.mkDerivation (
+  finalAttrs:
+  let
+    root = "${finalAttrs.src}/Hurrican";
+    iconName = "hurrican";
+  in
+  {
+    pname = "hurrican";
+    version = "1.0.9.3-unstable-2026-04-05";
+
+    __structuredAttrs = true;
+
+    src = fetchFromGitHub {
+      owner = "HurricanGame";
+      repo = "Hurrican";
+      rev = "0d91d1f2d40f38d21e7f41afc01369ee55649fb6";
+      fetchSubmodules = true;
+      hash = "sha256-pSC0+Ae3tP+SQnOvnZIKQyQgl528oictOF98v6lyZOA=";
+    };
+
+    postUnpack = ''
+      sourceRoot="$sourceRoot/Hurrican"
+    '';
+
+    nativeBuildInputs = [
+      cmake
+      ninja
+      pkg-config
+      copyDesktopItems
+    ];
+
+    strictDeps = true;
+
+    buildInputs = [
+      SDL2
+      SDL2_image
+      SDL2_mixer
+      libwebp
+      libtiff
+      libjpeg
+      libpng
+      zlib
+      glm
+      libepoxy
+    ]
+    ++ lib.optional stdenv.hostPlatform.isLinux libGL
+    ++ lib.optional openmptSupport libopenmpt;
+
+    cmakeFlags =
+      lib.optionals stdenv.hostPlatform.isDarwin [
+        # macOS Core Profile rejects GLES-style #version 110 shaders (see data/shaders/100/).
+        "-DRENDERER=GL3"
+      ]
+      ++ lib.optional openmptSupport (lib.cmakeBool "OPENMPT" true);
+
+    env.NIX_CFLAGS_COMPILE = toString [
+      "-I${lib.getDev SDL2}/include/SDL2"
+      "-I${lib.getDev SDL2_image}/include/SDL2"
+      "-I${lib.getDev SDL2_mixer}/include/SDL2"
+      "-isystem ${glm}/include"
+    ];
+
+    desktopItems = [
+      (makeDesktopItem {
+        name = "hurrican";
+        desktopName = "Hurrican";
+        comment = "Jump-and-shoot game inspired by the Turrican series";
+        icon = iconName;
+        exec = finalAttrs.meta.mainProgram;
+        categories = [ "Game" ];
+      })
+    ];
+
+    postInstall = ''
+      install -D -m644 "${root}/data/textures/hurrican-logo.png" \
+        "$out/share/icons/hicolor/256x256/apps/${iconName}.png"
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      app="$out/Applications/Hurrican.app/Contents"
+      mkdir -p "$app/MacOS" "$app/Resources"
+      install -m644 "${root}/darwin/Hurrican.icns" "$app/Resources/Hurrican.icns"
+
+      substitute "${root}/darwin/Hurrican-Info.plist" "$app/Info.plist" \
+        --subst-var-by HURRICAN_BUNDLE_VERSION "${finalAttrs.version}"
+
+      printf 'APPL????' > "$app/PkgInfo"
+
+      ln -sf "$out/bin/${finalAttrs.meta.mainProgram}" "$app/MacOS/${finalAttrs.meta.mainProgram}"
+    '';
+
+    meta = {
+      description = "Jump-and-shoot game inspired by the Turrican series";
+      homepage = "https://github.com/HurricanGame/Hurrican";
+      changelog = "https://github.com/HurricanGame/Hurrican/tags";
+      longDescription = ''
+        Community-maintained Hurrican fork with SDL2, optional OpenMPT music, and XDG paths on Unix.
+        Upstream permits use and redistribution of the source archive provided it is not sold. The
+        original game README also requires the original content to remain intact when redistributed.
+      '';
+      license = lib.licenses.unfreeRedistributable;
+      maintainers = with lib.maintainers; [ philocalyst ];
+      mainProgram = "hurrican";
+      platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    };
+  }
+)
