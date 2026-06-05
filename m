From: =?utf-8?q?David_Chocholat=C3=BD?= <chocholaty.david@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] python3Packages.steamworkspy: Rename to python3Packages.steamworks
Date: Fri, 05 Jun 2026 10:12:39 +0000
Message-ID: <528328.patch.90138ba149a6@nixpkgs.nixlore.dev>
In-Reply-To: <528328@nixpkgs.nixlore.dev>
References: <528328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528328/commits/90138ba149a6985f20348a8b86979573e41dd455
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Requested in https://github.com/NixOS/nixpkgs/pull/528328#discussion_r3650978721.
---
 pkgs/by-name/ri/rimsort/package.nix           |  2 +-
 .../python-modules/steamworks/default.nix     | 73 +++++++++++++++++++
 .../python-modules/steamworkspy/default.nix   | 73 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 5 files changed, 76 insertions(+), 75 deletions(-)
 create mode 100644 pkgs/development/python-modules/steamworks/default.nix
 delete mode 100644 pkgs/development/python-modules/steamworkspy/default.nix

diff --git a/pkgs/by-name/ri/rimsort/package.nix b/pkgs/by-name/ri/rimsort/package.nix
index 0f92d817252a..573e02a9f6c7 100644
--- a/pkgs/by-name/ri/rimsort/package.nix
+++ b/pkgs/by-name/ri/rimsort/package.nix
@@ -111,7 +111,7 @@ stdenv.mkDerivation (finalAttrs: {
       watchdog
       xmltodict
       zstandard
-      steamworkspy
+      steamworks
       ;
   };
 
diff --git a/pkgs/development/python-modules/steamworks/default.nix b/pkgs/development/python-modules/steamworks/default.nix
new file mode 100644
index 000000000000..73602c00e270
--- /dev/null
+++ b/pkgs/development/python-modules/steamworks/default.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  fetchzip,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  setuptools,
+}:
+let
+  src = fetchFromGitHub {
+    owner = "philippj";
+    repo = "SteamworksPy";
+    rev = "c021d1c186084d22a21817fc4fe5fad1e1c20a7e";
+    hash = "sha256-pAl/utInHYZsqCjvVHTeQU4jOX/Vim9EEO6jIFhwz9w=";
+  };
+  steamworksSrc = fetchzip {
+    url = "https://web.archive.org/web/20250527013243/https://partner.steamgames.com/downloads/steamworks_sdk_162.zip";
+    hash = "sha256-yDA92nGj3AKTNI4vnoLaa+7mDqupQv0E4YKRRUWqyZw=";
+  };
+
+  library = stdenv.mkDerivation {
+    pname = "steamworks-c";
+    version = "1.6.5-unstable-2026-06-18";
+
+    unpackPhase = ''
+      runHook preUnpack
+
+      cp -r ${src} source
+      chmod -R 755 source
+      cp -r ${steamworksSrc}/public/steam source/library/sdk/
+      cp ${steamworksSrc}/redistributable_bin/linux64/libsteam_api.so source/library/
+
+      runHook postUnpack
+    '';
+
+    sourceRoot = "source/library";
+
+    installPhase = ''
+      mkdir -p $out
+      cp SteamworksPy.so $out/
+    '';
+  };
+in
+
+buildPythonPackage {
+  pname = "steamworks";
+  version = "1.6.5-unstable-2026-06-18";
+  pyproject = true;
+
+  inherit src;
+
+  build-system = [ setuptools ];
+
+  postInstall = ''
+    cp ${library}/SteamworksPy.so $out/lib
+  '';
+
+  meta = {
+    description = "Python API system for Valve's Steamworks";
+    homepage = "https://github.com/philippj/SteamworksPy";
+    license = with lib.licenses; [
+      mit
+      # For steamworks headers and libsteamapi.so
+      valveSDK
+    ];
+    # steamworksSrc is x86_64-linux only
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [
+      adda
+    ];
+  };
+}
diff --git a/pkgs/development/python-modules/steamworkspy/default.nix b/pkgs/development/python-modules/steamworkspy/default.nix
deleted file mode 100644
index 3a200e50fd0d..000000000000
--- a/pkgs/development/python-modules/steamworkspy/default.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{
-  lib,
-  fetchzip,
-  stdenv,
-  buildPythonPackage,
-  fetchFromGitHub,
-
-  setuptools,
-}:
-let
-  src = fetchFromGitHub {
-    owner = "philippj";
-    repo = "SteamworksPy";
-    rev = "c021d1c186084d22a21817fc4fe5fad1e1c20a7e";
-    hash = "sha256-pAl/utInHYZsqCjvVHTeQU4jOX/Vim9EEO6jIFhwz9w=";
-  };
-  steamworksSrc = fetchzip {
-    url = "https://web.archive.org/web/20250527013243/https://partner.steamgames.com/downloads/steamworks_sdk_162.zip";
-    hash = "sha256-yDA92nGj3AKTNI4vnoLaa+7mDqupQv0E4YKRRUWqyZw=";
-  };
-
-  library = stdenv.mkDerivation {
-    pname = "steamworkspy-c";
-    version = "1.6.5-unstable-2026-06-18";
-
-    unpackPhase = ''
-      runHook preUnpack
-
-      cp -r ${src} source
-      chmod -R 755 source
-      cp -r ${steamworksSrc}/public/steam source/library/sdk/
-      cp ${steamworksSrc}/redistributable_bin/linux64/libsteam_api.so source/library/
-
-      runHook postUnpack
-    '';
-
-    sourceRoot = "source/library";
-
-    installPhase = ''
-      mkdir -p $out
-      cp SteamworksPy.so $out/
-    '';
-  };
-in
-
-buildPythonPackage {
-  pname = "steamworkspy";
-  version = "1.6.5-unstable-2026-06-18";
-  pyproject = true;
-
-  inherit src;
-
-  build-system = [ setuptools ];
-
-  postInstall = ''
-    cp ${library}/SteamworksPy.so $out/lib
-  '';
-
-  meta = {
-    description = "Python API system for Valve's Steamworks";
-    homepage = "https://github.com/philippj/SteamworksPy";
-    license = with lib.licenses; [
-      mit
-      # For steamworks headers and libsteamapi.so
-      valveSDK
-    ];
-    # steamworksSrc is x86_64-linux only
-    platforms = [ "x86_64-linux" ];
-    maintainers = with lib.maintainers; [
-      adda
-    ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 70253056c746..5eec83818678 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -717,6 +717,7 @@ mapAliases {
   sqlalchemy_1_3 = throw "'sqlalchemy_1_3' has been removed because it was actually version 1.4.54"; # added 2026-07-20
   sqlalchemy_migrate = throw "'sqlalchemy_migrate' has been renamed to/replaced by 'sqlalchemy-migrate'"; # Converted to throw 2025-10-29
   steamship = throw "'steamship' has been removed because it is broken and unmaintained upstream"; # Added 2026-05-06
+  steamworkspy = warnAlias "'steamworkspy' has been renamed to 'steamworks' to match the upstream distribution name" steamworks; # Added 2026-09-19
   stookalert = throw "'stookalert' has been removed because it is unmaintained upstream"; # Added 2026-08-04
   strawberry-django = strawberry-graphql-django; # Added 2026-07-14
   subunit2sql = throw "subunit2sql has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-04
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index be24b563ea52..bb0800181e93 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19933,7 +19933,7 @@ self: super: with self; {
 
   steampy = callPackage ../development/python-modules/steampy { };
 
-  steamworkspy = callPackage ../development/python-modules/steamworkspy { };
+  steamworks = callPackage ../development/python-modules/steamworks { };
 
   stem = callPackage ../development/python-modules/stem { };
 
