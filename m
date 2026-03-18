From: "Korny666" <asd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mixing-station: init at 2.8.0
Date: Wed, 18 Mar 2026 20:54:14 +0000
Message-ID: <501143.patch.4c8320c4f408@nixpkgs.nixlore.dev>
In-Reply-To: <501143@nixpkgs.nixlore.dev>
References: <501143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501143/commits/4c8320c4f408e22ebec61d402aad324d86bb1e02
X-GitHub-Login: Korny666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mixing Station is a proprietary remote control app for digital audio
mixers (XAir, X32, dLive, SQ, Wing, etc.).

https://mixingstation.app
---
 pkgs/by-name/mi/mixing-station/package.nix | 88 ++++++++++++++++++++++
 1 file changed, 88 insertions(+)
 create mode 100644 pkgs/by-name/mi/mixing-station/package.nix

diff --git a/pkgs/by-name/mi/mixing-station/package.nix b/pkgs/by-name/mi/mixing-station/package.nix
new file mode 100644
index 000000000000..acc4445ebaaa
--- /dev/null
+++ b/pkgs/by-name/mi/mixing-station/package.nix
@@ -0,0 +1,88 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  makeWrapper,
+  unzip,
+  jre,
+  libGL,
+  libglvnd,
+  libx11,
+  libxext,
+  libxcursor,
+  libxrandr,
+  libxi,
+  libxxf86vm,
+  libxinerama,
+  libpulseaudio,
+  udev,
+  zenity,
+  yad,
+  which,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mixing-station";
+  version = "2.8.0";
+
+  src = fetchzip {
+    url = "https://mixingstation.app/backend/api/web/download/update/mixing-station-pc/release";
+    name = "mixing-station-${finalAttrs.version}.zip";
+    extension = "zip";
+    hash = "sha256-AGmBCkaYt3kZv/XuR9fkeEVryFw6t/p1CHVirNp+81s=";
+    stripRoot = false;
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    unzip
+  ];
+
+  dontBuild = true;
+
+  installPhase =
+    let
+      runtimeLibs = lib.makeLibraryPath [
+        libGL
+        libglvnd
+        libx11
+        libxext
+        libxcursor
+        libxrandr
+        libxi
+        libxxf86vm
+        libxinerama
+        libpulseaudio
+        udev
+      ];
+      dialogTools = [
+        zenity
+        yad
+        which
+      ];
+    in
+    ''
+      runHook preInstall
+      install -Dm644 mixing-station-desktop.jar \
+        "$out/share/mixing-station/mixing-station-desktop.jar"
+      makeWrapper "${jre}/bin/java" "$out/bin/mixing-station" \
+            --add-flags "-Dawt.useSystemAAFontSettings=gasp" \
+            --add-flags "-jar $out/share/mixing-station/mixing-station-desktop.jar" \
+            --prefix LD_LIBRARY_PATH : "${runtimeLibs}" \
+            --prefix LD_LIBRARY_PATH : "/run/opengl-driver/lib" \
+            --suffix PATH : "${lib.makeBinPath dialogTools}"
+      runHook postInstall
+    '';
+
+  meta = {
+    description = "Remote control app for digital audio mixers (XAir, X32, dLive, etc.)";
+    homepage = "https://mixingstation.app";
+    sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+    mainProgram = "mixing-station";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ korny666 ];
+  };
+})
