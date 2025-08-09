From: "Aidan Gauland" <aidalgol@fastmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] legendary-heroic: move beside heroic-unwrapped
Date: Sat, 09 Aug 2025 05:41:33 +0000
Message-ID: <432183.patch.043ee2d9c71c@nixpkgs.nixlore.dev>
In-Reply-To: <432183@nixpkgs.nixlore.dev>
References: <432183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432183/commits/043ee2d9c71c43079635200e70fe7dadfb1fc4e4
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a fork only for Heroic, so move the nix file for this derivation
to beside heroic-unwrapped, but expose it as a passthru for ease of
overriding.
---
 .../by-name/he/heroic-unwrapped/legendary.nix | 45 +++++++++++++++++++
 pkgs/by-name/he/heroic-unwrapped/package.nix  |  8 ++--
 pkgs/by-name/le/legendary-heroic/package.nix  | 45 -------------------
 3 files changed, 50 insertions(+), 48 deletions(-)
 create mode 100644 pkgs/by-name/he/heroic-unwrapped/legendary.nix
 delete mode 100644 pkgs/by-name/le/legendary-heroic/package.nix

diff --git a/pkgs/by-name/he/heroic-unwrapped/legendary.nix b/pkgs/by-name/he/heroic-unwrapped/legendary.nix
new file mode 100644
index 000000000000..e917395009f0
--- /dev/null
+++ b/pkgs/by-name/he/heroic-unwrapped/legendary.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  gitUpdater,
+  fetchFromGitHub,
+  python3Packages,
+}:
+let
+  version = "0.20.37";
+in
+python3Packages.buildPythonApplication {
+  pname = "legendary-heroic";
+  inherit version;
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "Heroic-Games-Launcher";
+    repo = "legendary";
+    rev = version;
+    sha256 = "sha256-mOys7lOPrrzBUBMIM/JvKygFQ/qIGD68BDNigk5BCIo=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    requests
+    filelock
+  ];
+
+  pythonImportsCheck = [ "legendary" ];
+
+  meta = with lib; {
+    description = "Free and open-source Epic Games Launcher alternative";
+    longDescription = ''
+      This is the Heroic Games Launcher's fork of legendary.
+    '';
+    homepage = "https://github.com/Heroic-Games-Launcher/legendary";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ aidalgol ];
+    mainProgram = "legendary";
+  };
+
+  passthru.updateScript = gitUpdater { };
+}
diff --git a/pkgs/by-name/he/heroic-unwrapped/package.nix b/pkgs/by-name/he/heroic-unwrapped/package.nix
index 6eb9aed9a7a5..01b7d196013b 100644
--- a/pkgs/by-name/he/heroic-unwrapped/package.nix
+++ b/pkgs/by-name/he/heroic-unwrapped/package.nix
@@ -12,13 +12,13 @@
   electron_36,
   vulkan-helper,
   gogdl,
-  legendary-heroic,
   nile,
   comet-gog,
   umu-launcher,
 }:
 
 let
+  legendary = callPackage ./legendary.nix { };
   epic-integration = callPackage ./epic-integration.nix { };
   electron = electron_36;
 in
@@ -85,7 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
       "$out/opt/heroic/resources/app.asar.unpacked/build/bin/x64/win32"
     ln -s \
       "${lib.getExe gogdl}" \
-      "${lib.getExe legendary-heroic}" \
+      "${lib.getExe legendary}" \
       "${lib.getExe nile}" \
       "${lib.getExe comet-gog}" \
       "${lib.getExe vulkan-helper}" \
@@ -112,7 +112,9 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.epic-integration = epic-integration;
+  passthru = {
+    inherit epic-integration legendary;
+  };
 
   meta = with lib; {
     description = "Native GOG, Epic, and Amazon Games Launcher for Linux, Windows and Mac";
diff --git a/pkgs/by-name/le/legendary-heroic/package.nix b/pkgs/by-name/le/legendary-heroic/package.nix
deleted file mode 100644
index e917395009f0..000000000000
--- a/pkgs/by-name/le/legendary-heroic/package.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  gitUpdater,
-  fetchFromGitHub,
-  python3Packages,
-}:
-let
-  version = "0.20.37";
-in
-python3Packages.buildPythonApplication {
-  pname = "legendary-heroic";
-  inherit version;
-  format = "pyproject";
-
-  src = fetchFromGitHub {
-    owner = "Heroic-Games-Launcher";
-    repo = "legendary";
-    rev = version;
-    sha256 = "sha256-mOys7lOPrrzBUBMIM/JvKygFQ/qIGD68BDNigk5BCIo=";
-  };
-
-  build-system = with python3Packages; [
-    setuptools
-  ];
-
-  dependencies = with python3Packages; [
-    requests
-    filelock
-  ];
-
-  pythonImportsCheck = [ "legendary" ];
-
-  meta = with lib; {
-    description = "Free and open-source Epic Games Launcher alternative";
-    longDescription = ''
-      This is the Heroic Games Launcher's fork of legendary.
-    '';
-    homepage = "https://github.com/Heroic-Games-Launcher/legendary";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ aidalgol ];
-    mainProgram = "legendary";
-  };
-
-  passthru.updateScript = gitUpdater { };
-}
