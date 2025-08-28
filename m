From: "Benjamin Lemouzy" <blemouzy.ml@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kcc: add desktop entry
Date: Thu, 28 Aug 2025 20:32:49 +0000
Message-ID: <438021.patch.3b92505ab4ba@nixpkgs.nixlore.dev>
In-Reply-To: <438021@nixpkgs.nixlore.dev>
References: <438021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438021/commits/3b92505ab4bac1120e5d02cdbdf788419b13131b
X-GitHub-Login: blemouzy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kc/kcc/package.nix | 24 +++++++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/kc/kcc/package.nix b/pkgs/by-name/kc/kcc/package.nix
index 60260fc52e40..7a6a7a5ff4ab 100644
--- a/pkgs/by-name/kc/kcc/package.nix
+++ b/pkgs/by-name/kc/kcc/package.nix
@@ -2,6 +2,8 @@
   lib,
   python3,
   fetchFromGitHub,
+  makeDesktopItem,
+  copyDesktopItems,
 
   qt6,
   archiveSupport ? true,
@@ -23,7 +25,10 @@ python3.pkgs.buildPythonApplication rec {
     hash = "sha256-J4nuVY5eOmHziteLvoBf/+CAY0X/7wBbRtPoIgdd5MA=";
   };
 
-  nativeBuildInputs = [ qt6.wrapQtAppsHook ];
+  nativeBuildInputs = [
+    qt6.wrapQtAppsHook
+    copyDesktopItems
+  ];
 
   buildInputs = [ qt6.qtbase ];
 
@@ -57,10 +62,27 @@ python3.pkgs.buildPythonApplication rec {
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgram = "${placeholder "out"}/bin/kcc-c2e";
 
+  postInstall = ''
+    install -Dm644 \
+      icons/comic2ebook.png \
+      "$out/share/icons/hicolor/256x256/apps/kcc.png"
+  '';
+
   passthru = {
     updateScript = nix-update-script { };
   };
 
+  desktopItems = [
+    (makeDesktopItem {
+      name = "kcc";
+      exec = "kcc";
+      icon = "kcc";
+      desktopName = "Kindle Comic Converter";
+      comment = "A comic and manga converter for ebook readers";
+      categories = [ "Graphics" ];
+    })
+  ];
+
   meta = {
     description = "Python app to convert comic/manga files or folders to EPUB, Panel View MOBI or E-Ink optimized CBZ";
     homepage = "https://kcc.iosphe.re";
