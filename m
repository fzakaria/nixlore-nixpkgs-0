From: "RoGreat" <roguegreat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] goverlay: 1.3-2 -> 1.5.2
Date: Fri, 08 Aug 2025 05:19:07 +0000
Message-ID: <431925.patch.70058d429303@nixpkgs.nixlore.dev>
In-Reply-To: <431925@nixpkgs.nixlore.dev>
References: <431925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431925/commits/70058d42930336536fc9011c5fdb00b3a91bb645
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

goverlay:
---
 pkgs/by-name/go/goverlay/package.nix | 100 ++++++++++++---------------
 1 file changed, 45 insertions(+), 55 deletions(-)

diff --git a/pkgs/by-name/go/goverlay/package.nix b/pkgs/by-name/go/goverlay/package.nix
index a41a636445c4..7fb2153ecaf2 100644
--- a/pkgs/by-name/go/goverlay/package.nix
+++ b/pkgs/by-name/go/goverlay/package.nix
@@ -1,38 +1,34 @@
 {
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  bash,
+  autoPatchelfHook,
   coreutils,
+  fetchFromGitHub,
+  fontconfig,
   fpc,
-  git,
   gnugrep,
+  gnused,
   iproute2,
+  kmod,
   lazarus-qt6,
-  libGL,
-  libGLU,
+  lib,
   libnotify,
-  libX11,
+  mangohud,
   nix-update-script,
+  pascube,
   pciutils,
   polkit,
-  procps,
   qt6Packages,
-  systemd,
-  util-linux,
-  vulkan-tools,
-  which,
+  stdenv,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "goverlay";
-  version = "1.3-2";
+  version = "1.5.2";
 
   src = fetchFromGitHub {
     owner = "benjamimgois";
     repo = "goverlay";
-    rev = version;
-    sha256 = "sha256-Vxmmsf/l3OK1Q6UKdhCWvU4WPJkdQG2Hn+s9tS+D5KM=";
+    tag = "v${finalAttrs.version}";
+    sha256 = "sha256-dXbqFCBydbd5Nm7G4BzJYlDAF0F9Tf86zPWNtYHkpMY=";
   };
 
   outputs = [
@@ -41,67 +37,61 @@ stdenv.mkDerivation rec {
   ];
 
   postPatch = ''
-    substituteInPlace Makefile \
-      --replace-fail 'prefix = /usr/local' "prefix = $out"
-
-    substituteInPlace overlayunit.pas \
-      --replace-fail '/usr/share/icons/hicolor/128x128/apps/goverlay.png' "$out/share/icons/hicolor/128x128/apps/goverlay.png" \
-      --replace-fail '/sbin/ip' "${lib.getExe' iproute2 "ip"}" \
-      --replace-fail '/bin/bash' "${lib.getExe' bash "bash"}" \
-      --replace-fail '/bin/uname' "${lib.getExe' coreutils "uname"}" \
-      --replace-fail '/usr/bin/lspci' "${lib.getExe' pciutils "lspci"}" \
-      --replace-fail "FONTFOLDER := '/usr/share/fonts/'" "FONTFOLDER := GetEnvironmentVariable('HOME') + '/.local/share/fonts/'" \
-      --replace-fail "'/usr/share/fonts/'" 'FONTFOLDER'
+    substituteInPlace data/goverlay.sh.in --replace-fail 'mangohud' "${lib.getExe' mangohud "mangohud"}"
   '';
 
   nativeBuildInputs = [
+    autoPatchelfHook
     fpc
     lazarus-qt6
     qt6Packages.wrapQtAppsHook
   ];
 
   buildInputs = [
-    libGL
-    libGLU
     qt6Packages.libqtpas
-    libX11
     qt6Packages.qtbase
   ];
 
-  NIX_LDFLAGS = "-lGLU -lGL -rpath ${lib.makeLibraryPath buildInputs}";
+  installPhase = ''
+    runHook preInstall
+    make prefix=$out install
+    runHook postInstall
+  '';
 
   buildPhase = ''
     runHook preBuild
-    HOME=$(mktemp -d) lazbuild --lazarusdir=${lazarus-qt6}/share/lazarus -B goverlay.lpi
+    HOME=$(mktemp -d) lazbuild --lazarusdir=${lazarus-qt6}/share/lazarus -B goverlay.lpi --bm=Release
     runHook postBuild
   '';
 
-  qtWrapperArgs = [
-    "--prefix PATH : ${
-      lib.makeBinPath [
-        bash
-        coreutils
-        git
-        gnugrep
-        libnotify
-        polkit
-        procps
-        systemd
-        util-linux.bin
-        vulkan-tools
-        which
-      ]
-    }"
-  ];
+  preFixup = ''
+    qtWrapperArgs+=(
+      --suffix PATH : ${
+        lib.makeBinPath [
+          coreutils
+          fontconfig
+          gnugrep
+          gnused
+          iproute2
+          kmod
+          libnotify
+          mangohud
+          pascube
+          pciutils
+          polkit
+        ]
+      })
+  '';
 
   passthru.updateScript = nix-update-script { };
 
-  meta = with lib; {
+  meta = {
     description = "Opensource project that aims to create a Graphical UI to help manage Linux overlays";
     homepage = "https://github.com/benjamimgois/goverlay";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ RoGreat ];
-    platforms = platforms.linux;
+    changelog = "https://github.com/benjamimgois/goverlay/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ RoGreat ];
     mainProgram = "goverlay";
+    platforms = lib.platforms.linux;
   };
-}
+})
