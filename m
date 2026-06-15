From: "RoGreat" <roguegreat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] goverlay: 1.8.2 -> 1.8.11
Date: Mon, 15 Jun 2026 23:40:46 +0000
Message-ID: <532126.patch.710f570b5837@nixpkgs.nixlore.dev>
In-Reply-To: <532126@nixpkgs.nixlore.dev>
References: <532126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532126/commits/710f570b58372040bd398f5a02561ac95a99f5a2
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goverlay/package.nix | 107 ++++++++++++++++++++-------
 1 file changed, 79 insertions(+), 28 deletions(-)

diff --git a/pkgs/by-name/go/goverlay/package.nix b/pkgs/by-name/go/goverlay/package.nix
index 6f46d7cca2a6..71b6841e91aa 100644
--- a/pkgs/by-name/go/goverlay/package.nix
+++ b/pkgs/by-name/go/goverlay/package.nix
@@ -1,9 +1,11 @@
 {
-  autoPatchelfHook,
+  bash,
   coreutils,
+  curl,
   fetchFromGitHub,
-  fontconfig,
   fpc,
+  git,
+  glib,
   gnugrep,
   gnused,
   iproute2,
@@ -11,26 +13,32 @@
   lazarus-qt6,
   lib,
   libnotify,
+  libx11,
+  libz,
   mangohud,
   nix-update-script,
   p7zip,
-  pascube,
+  patchelfUnstable,
   pciutils,
   polkit,
+  procps,
+  psmisc,
   qt6Packages,
+  SDL2,
   stdenv,
-  wget,
+  which,
+  xdg-utils,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "goverlay";
-  version = "1.8.2";
+  version = "1.8.11";
 
   src = fetchFromGitHub {
     owner = "benjamimgois";
     repo = "goverlay";
     tag = finalAttrs.version;
-    hash = "sha256-c36s1AW0+Ar8m8y0nvxwyVMu3DvhZk5LhCfDerJZuyY=";
+    hash = "sha256-N/lLvRU6uvYTLRlSrDkMund7U3q5qDxYxTj9T0C9he0=";
   };
 
   outputs = [
@@ -39,60 +47,103 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postPatch = ''
-    substituteInPlace data/goverlay.sh.in --replace-fail 'mangohud' "${lib.getExe' mangohud "mangohud"}"
+    substituteInPlace data/goverlay.sh.in --replace-fail 'mangohud' "${lib.getExe mangohud}"
   '';
 
   nativeBuildInputs = [
-    autoPatchelfHook
     fpc
     lazarus-qt6
+    patchelfUnstable
     qt6Packages.wrapQtAppsHook
   ];
 
   buildInputs = [
     qt6Packages.libqtpas
     qt6Packages.qtbase
+    SDL2
   ];
 
-  installPhase = ''
-    runHook preInstall
-    make prefix=$out install
-    runHook postInstall
-  '';
+  installFlags = [ "prefix=$(out)" ];
 
   buildPhase = ''
     runHook preBuild
+    # goverlay
     HOME=$(mktemp -d) lazbuild --lazarusdir=${lazarus-qt6}/share/lazarus -B goverlay.lpi --bm=Release
+    # pascube_bin
+    HOME=$(mktemp -d) lazbuild --lazarusdir=${lazarus-qt6}/share/lazarus -B pascube_src/pascube.lpi
+    cp pascube_src/pascube pascube
     runHook postBuild
   '';
 
+  doCheck = true;
+
+  checkPhase = ''
+    # test-logic
+    HOME=$(mktemp -d) lazbuild --lazarusdir=${lazarus-qt6}/share/lazarus -B tests/logic/logic_tests.lpi --widgetset=qt6
+    patchelf ./tests/logic/logic_tests --set-rpath ${
+      lib.makeLibraryPath [
+        libx11
+        qt6Packages.libqtpas
+      ]
+    }
+    ./tests/logic/logic_tests
+    # test-gui
+    HOME=$(mktemp -d) lazbuild --lazarusdir=${lazarus-qt6}/share/lazarus -B tests/gui/gui_tests.lpi --widgetset=qt6
+    patchelf ./tests/gui/gui_tests --set-rpath ${
+      lib.makeLibraryPath [
+        libx11
+        qt6Packages.libqtpas
+      ]
+    }
+    QT_QPA_PLATFORM=offscreen ./tests/gui/gui_tests
+  '';
+
   preFixup = ''
     qtWrapperArgs+=(
       --suffix PATH : ${
         lib.makeBinPath [
-          coreutils
-          fontconfig
-          gnugrep
-          gnused
-          iproute2
-          kmod
-          libnotify
+          bash # sh
+          coreutils # cp, chmod, nohup, ln, mv, uname, sha256sum
+          curl
+          git
+          glib # gdbus
+          gnugrep # grep
+          gnused # sed
+          iproute2 # ip
+          kmod # lsmod
+          libnotify # notify-send (fallback)
           mangohud
-          p7zip
-          pascube
-          pciutils
-          polkit
-          wget
+          p7zip # 7z
+          pciutils # lspci
+          polkit # pkexec
+          procps # pgrep
+          psmisc # killall
+          which
+          xdg-utils # xdg-open
         ]
-      })
+      }
+    )
+    patchelf $out/libexec/goverlay --set-rpath ${
+      lib.makeLibraryPath [
+        libx11
+        qt6Packages.libqtpas
+      ]
+    }
+    patchelf $out/libexec/pascube --set-rpath ${
+      lib.makeLibraryPath [
+        libx11
+        libz
+        SDL2
+      ]
+    }
   '';
 
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    description = "Opensource project that aims to create a Graphical UI to help manage Linux overlays";
+    description = "Open source project that aims to create a Graphical UI to help manage Linux overlays";
     homepage = "https://github.com/benjamimgois/goverlay";
-    changelog = "https://github.com/benjamimgois/goverlay/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/benjamimgois/goverlay/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ RoGreat ];
     mainProgram = "goverlay";
