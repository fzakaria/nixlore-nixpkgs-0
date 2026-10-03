From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] qt6.qtmultimedia: fix PipeWire runtime loading
Date: Sat, 03 Oct 2026 14:39:33 +0000
Message-ID: <569859.patch.1035fcecc336@nixpkgs.nixlore.dev>
In-Reply-To: <569859@nixpkgs.nixlore.dev>
References: <569859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569859/commits/1035fcecc3369fdbc9eead467cdb23e0c46c7fd2
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

QtMultimedia resolves PipeWire through QtCore's QLibrary. The build
input is not on that loader's runtime path, so native PipeWire audio
fails to initialize and falls back to PulseAudio. QtMultimedia's own
RUNPATH cannot reach the QtCore loader either.

Use an absolute library path at the resolver, retaining PW_API_VERSION.
---
 .../libraries/qt-6/modules/qtmultimedia/default.nix        | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix b/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix
index 50829d0b0ef7..5263dab1b9ef 100644
--- a/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix
@@ -65,6 +65,13 @@ qtModule {
     ./windows-resolve-function-name.patch
   ];
 
+  # QLibrary loads through QtCore, so QtMultimedia's RUNPATH cannot supply this.
+  postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
+    substituteInPlace src/multimedia/pipewire/qpipewire_symbolloader.cpp \
+      --replace-fail '"pipewire-" PW_API_VERSION' \
+        '"${lib.getLib pipewire}/lib/libpipewire-" PW_API_VERSION'
+  '';
+
   cmakeFlags = [
     "-DENABLE_DYNAMIC_RESOLVE_VAAPI_SYMBOLS=0"
     "-DQt6ShaderToolsTools_DIR=${pkgsBuildBuild.qt6.qtshadertools}/lib/cmake/Qt6ShaderToolsTools"
