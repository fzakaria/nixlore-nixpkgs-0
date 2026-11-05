From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ghidra-bin: migrate to by-name
Date: Thu, 05 Nov 2026 02:10:01 +0000
Message-ID: <583427.patch.bfcde1baa56d@nixpkgs.nixlore.dev>
In-Reply-To: <583427@nixpkgs.nixlore.dev>
References: <583427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583427/commits/bfcde1baa56d4cce123796073a67bb4ab0771a5c
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghidra-bin/package.nix | 99 ++++++++++++++++++++++++++
 pkgs/tools/security/ghidra/default.nix | 99 --------------------------
 pkgs/top-level/all-packages.nix        |  2 -
 3 files changed, 99 insertions(+), 101 deletions(-)
 create mode 100644 pkgs/by-name/gh/ghidra-bin/package.nix
 delete mode 100644 pkgs/tools/security/ghidra/default.nix

diff --git a/pkgs/by-name/gh/ghidra-bin/package.nix b/pkgs/by-name/gh/ghidra-bin/package.nix
new file mode 100644
index 000000000000..ce24bb795058
--- /dev/null
+++ b/pkgs/by-name/gh/ghidra-bin/package.nix
@@ -0,0 +1,99 @@
+{
+  stdenv,
+  fetchzip,
+  lib,
+  makeWrapper,
+  autoPatchelfHook,
+  openjdk25,
+  pam,
+  makeDesktopItem,
+  copyDesktopItems,
+  icoutils,
+}:
+
+let
+  openjdk = openjdk25;
+  pkg_path = "$out/lib/ghidra";
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ghidra";
+  version = "12.2";
+  versiondate = "20261016";
+  src = fetchzip {
+    url = "https://github.com/NationalSecurityAgency/ghidra/releases/download/Ghidra_${finalAttrs.version}_build/ghidra_${finalAttrs.version}_PUBLIC_${finalAttrs.versiondate}.zip";
+    hash = "sha256-ueJ5zUytJsXR6S3o/s/Qgp+MBWKFKsu3jhWQstTpqeI=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    icoutils
+    copyDesktopItems
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
+
+  buildInputs = [
+    (lib.getLib stdenv.cc.cc)
+    pam
+  ];
+
+  dontStrip = true;
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "ghidra";
+      exec = "ghidra";
+      icon = "ghidra";
+      desktopName = "Ghidra";
+      genericName = "Ghidra Software Reverse Engineering Suite";
+      categories = [ "Development" ];
+      terminal = false;
+      startupWMClass = "ghidra-Ghidra";
+    })
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "${pkg_path}"
+    cp -a * "${pkg_path}"
+
+    icotool -x "${pkg_path}/support/ghidra.ico"
+    rm ghidra_4_40x40x32.png
+    for f in ghidra_*.png; do
+      res=$(basename "$f" ".png" | cut -d"_" -f3 | cut -d"x" -f1-2)
+      mkdir -pv "$out/share/icons/hicolor/$res/apps"
+      mv "$f" "$out/share/icons/hicolor/$res/apps/ghidra.png"
+    done;
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    mkdir -p "$out/bin"
+    ln -s "${pkg_path}/ghidraRun" "$out/bin/ghidra"
+    ln -s "${pkg_path}/support/analyzeHeadless" "$out/bin/ghidra-analyzeHeadless"
+
+    wrapProgram "${pkg_path}/support/launch.sh" \
+      --prefix PATH : ${lib.makeBinPath [ openjdk ]}
+  '';
+
+  meta = {
+    description = "Software reverse engineering (SRE) suite of tools developed by NSA's Research Directorate in support of the Cybersecurity mission";
+    mainProgram = "ghidra";
+    homepage = "https://github.com/NationalSecurityAgency/ghidra";
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "aarch64-darwin"
+    ];
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      ck3d
+      govanify
+      tbaldwin
+      mic92
+    ];
+  };
+
+})
diff --git a/pkgs/tools/security/ghidra/default.nix b/pkgs/tools/security/ghidra/default.nix
deleted file mode 100644
index ce24bb795058..000000000000
--- a/pkgs/tools/security/ghidra/default.nix
+++ /dev/null
@@ -1,99 +0,0 @@
-{
-  stdenv,
-  fetchzip,
-  lib,
-  makeWrapper,
-  autoPatchelfHook,
-  openjdk25,
-  pam,
-  makeDesktopItem,
-  copyDesktopItems,
-  icoutils,
-}:
-
-let
-  openjdk = openjdk25;
-  pkg_path = "$out/lib/ghidra";
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "ghidra";
-  version = "12.2";
-  versiondate = "20261016";
-  src = fetchzip {
-    url = "https://github.com/NationalSecurityAgency/ghidra/releases/download/Ghidra_${finalAttrs.version}_build/ghidra_${finalAttrs.version}_PUBLIC_${finalAttrs.versiondate}.zip";
-    hash = "sha256-ueJ5zUytJsXR6S3o/s/Qgp+MBWKFKsu3jhWQstTpqeI=";
-  };
-
-  nativeBuildInputs = [
-    makeWrapper
-    icoutils
-    copyDesktopItems
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
-
-  buildInputs = [
-    (lib.getLib stdenv.cc.cc)
-    pam
-  ];
-
-  dontStrip = true;
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "ghidra";
-      exec = "ghidra";
-      icon = "ghidra";
-      desktopName = "Ghidra";
-      genericName = "Ghidra Software Reverse Engineering Suite";
-      categories = [ "Development" ];
-      terminal = false;
-      startupWMClass = "ghidra-Ghidra";
-    })
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p "${pkg_path}"
-    cp -a * "${pkg_path}"
-
-    icotool -x "${pkg_path}/support/ghidra.ico"
-    rm ghidra_4_40x40x32.png
-    for f in ghidra_*.png; do
-      res=$(basename "$f" ".png" | cut -d"_" -f3 | cut -d"x" -f1-2)
-      mkdir -pv "$out/share/icons/hicolor/$res/apps"
-      mv "$f" "$out/share/icons/hicolor/$res/apps/ghidra.png"
-    done;
-
-    runHook postInstall
-  '';
-
-  postFixup = ''
-    mkdir -p "$out/bin"
-    ln -s "${pkg_path}/ghidraRun" "$out/bin/ghidra"
-    ln -s "${pkg_path}/support/analyzeHeadless" "$out/bin/ghidra-analyzeHeadless"
-
-    wrapProgram "${pkg_path}/support/launch.sh" \
-      --prefix PATH : ${lib.makeBinPath [ openjdk ]}
-  '';
-
-  meta = {
-    description = "Software reverse engineering (SRE) suite of tools developed by NSA's Research Directorate in support of the Cybersecurity mission";
-    mainProgram = "ghidra";
-    homepage = "https://github.com/NationalSecurityAgency/ghidra";
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-      "aarch64-darwin"
-    ];
-    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      ck3d
-      govanify
-      tbaldwin
-      mic92
-    ];
-  };
-
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 491cd43689c3..cef3421dd230 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1538,8 +1538,6 @@ with pkgs;
 
   ghidra-extensions = recurseIntoAttrs (callPackage ../tools/security/ghidra/extensions.nix { });
 
-  ghidra-bin = callPackage ../tools/security/ghidra { };
-
   hocr-tools = with python3Packages; toPythonApplication hocr-tools;
 
   hypr = callPackage ../applications/window-managers/hyprwm/hypr {
