From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] font-util: switch from fetchurl to fetchFromGitLab
Date: Wed, 20 Aug 2025 21:06:17 +0000
Message-ID: <435396.patch.e30a21aa75f3@nixpkgs.nixlore.dev>
In-Reply-To: <435396@nixpkgs.nixlore.dev>
References: <435396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435396/commits/e30a21aa75f3a45d94297498e6270139019c310b
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/font-util/package.nix | 35 +++++++++++++++------------
 1 file changed, 20 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/fo/font-util/package.nix b/pkgs/by-name/fo/font-util/package.nix
index b443788a941a..f21ee7bc2091 100644
--- a/pkgs/by-name/fo/font-util/package.nix
+++ b/pkgs/by-name/fo/font-util/package.nix
@@ -1,31 +1,36 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitLab,
   testers,
-  writeScript,
+  gitUpdater,
+  autoreconfHook,
+  util-macros,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "font-util";
   version = "1.4.1";
 
-  src = fetchurl {
-    url = "mirror://xorg/individual/font/font-util-${finalAttrs.version}.tar.xz";
-    hash = "sha256-XJ9kEjwZSxUP7okEmZFoc4bm/zbvKve4C6U++vNozJU=";
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "font";
+    repo = "util";
+    tag = "font-util-${finalAttrs.version}";
+    hash = "sha256-cv6Whex1s4+J7Ue4IOHdO9WtrarTgSpLEghWpbUl+0o=";
   };
 
-  passthru = {
-    updateScript = writeScript "update-${finalAttrs.pname}" ''
-      #!/usr/bin/env nix-shell
-      #!nix-shell -i bash -p common-updater-scripts
-
-      version="$(list-directory-versions --pname ${finalAttrs.pname} \
-        --url https://xorg.freedesktop.org/releases/individual/font/ \
-        | sort -V | tail -n1)"
+  nativeBuildInputs = [
+    autoreconfHook
+    util-macros
+  ];
 
-      update-source-version ${finalAttrs.pname} "$version"
-    '';
+  passthru = {
+    updateScript = gitUpdater {
+      rev-prefix = "font-util-";
+      ignoredVersions = "1_0_1";
+    };
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
