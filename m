From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] openttd: use in-tree opengfx
Date: Tue, 17 Nov 2026 08:36:30 +0000
Message-ID: <589395.patch.36f0f966a995@nixpkgs.nixlore.dev>
In-Reply-To: <589395@nixpkgs.nixlore.dev>
References: <589395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589395/commits/36f0f966a995a316089faf7b4963e20317d9d2ee
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openttd-openmsx/package.nix | 44 +++++++++++++++++++++
 pkgs/by-name/op/openttd/package.nix         |  8 +---
 2 files changed, 46 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/op/openttd-openmsx/package.nix

diff --git a/pkgs/by-name/op/openttd-openmsx/package.nix b/pkgs/by-name/op/openttd-openmsx/package.nix
new file mode 100644
index 000000000000..b81cf2cb3955
--- /dev/null
+++ b/pkgs/by-name/op/openttd-openmsx/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  python3,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "openttd-openmsx";
+  version = "0.4.2";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "OpenTTD";
+    repo = "OpenMSX";
+    tag = finalAttrs.version;
+    hash = "sha256-l5yD2+iTk/3xa5wBpg6SOY5sMUYpUnUtEaIOrKJqQio=";
+  };
+
+  postPatch = ''
+    patchShebangs scripts/*
+    substituteInPlace scripts/md5list.py \
+      --replace-fail "md5call = [\"md5\", \"-r\"]" "md5call = [\"md5sum\"]"
+  '';
+
+  makeFlags = [
+    "INSTALL_DIR=${placeholder "out"}"
+    "DIR_NAME=openmsx-${finalAttrs.version}"
+  ];
+
+  nativeBuildInputs = [
+    python3
+  ];
+
+  meta = {
+    changelog = "https://github.com/OpenTTD/OpenMSX/blob/master/changelog.txt";
+    homepage = "https://github.com/OpenTTD/OpenMSX";
+    description = "Music Base Set for OpenTTD";
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ lib.maintainers.magicquark ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/by-name/op/openttd/package.nix b/pkgs/by-name/op/openttd/package.nix
index 7162b41ee827..b83a53d7646f 100644
--- a/pkgs/by-name/op/openttd/package.nix
+++ b/pkgs/by-name/op/openttd/package.nix
@@ -17,6 +17,7 @@
   expat,
   glib,
   pcre2,
+  openttd-opengfx,
   withOpenGFX ? true,
   withOpenSFX ? true,
   withOpenMSX ? true,
@@ -39,11 +40,6 @@
 }:
 
 let
-  opengfx = fetchzip {
-    url = "https://cdn.openttd.org/opengfx-releases/8.0/opengfx-8.0-all.zip";
-    hash = "sha256-aqLEZ3EptxBZrYQd1IG6B1rSRJJTGIijKu2NIqpAYRA=";
-  };
-
   opensfx = fetchzip {
     url = "https://cdn.openttd.org/opensfx-releases/1.0.3/opensfx-1.0.3-all.zip";
     hash = "sha256-QmfXizrRTu/fUcVOY7tCndv4t4BVW+fb0yUi8LgSYzM=";
@@ -125,7 +121,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postInstall =
     lib.optionalString withOpenGFX ''
-      cp ${opengfx}/*.tar $out/share/games/openttd/baseset
+      cp -r ${openttd-opengfx}/* $out/share/games/openttd/baseset
     ''
     + lib.optionalString withOpenSFX ''
       cp ${opensfx}/*.tar $out/share/games/openttd/baseset
