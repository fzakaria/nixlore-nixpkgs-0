From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] font-alias: switch from fetchurl to fetchFromGitLab
Date: Wed, 20 Aug 2025 21:22:33 +0000
Message-ID: <435403.patch.41e0112fdfa4@nixpkgs.nixlore.dev>
In-Reply-To: <435403@nixpkgs.nixlore.dev>
References: <435403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435403/commits/41e0112fdfa44371a75013fe59fd807a57fed309
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/font-alias/package.nix | 36 +++++++++++++++-----------
 1 file changed, 21 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/fo/font-alias/package.nix b/pkgs/by-name/fo/font-alias/package.nix
index 4a441d944c8f..7ce6cb893415 100644
--- a/pkgs/by-name/fo/font-alias/package.nix
+++ b/pkgs/by-name/fo/font-alias/package.nix
@@ -1,30 +1,36 @@
 {
   lib,
   stdenv,
-  fetchurl,
-  writeScript,
+  fetchFromGitLab,
+  gitUpdater,
+  autoreconfHook,
+  font-util,
+  util-macros,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "font-alias";
   version = "1.0.5";
 
-  src = fetchurl {
-    url = "mirror://xorg/individual/font/font-alias-${finalAttrs.version}.tar.xz";
-    hash = "sha256-n4niF7tz4ONjagpJP7+LfJlRVuDFPZoEdtIBtnwta24=";
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "font";
+    repo = "alias";
+    tag = "font-alias-${finalAttrs.version}";
+    hash = "sha256-qglRNSt/PgFprpsvOVCeLMA+YagJw8DZMAfFdZ0m0/s=";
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
+    font-util
+    util-macros
+  ];
 
-      update-source-version ${finalAttrs.pname} "$version"
-    '';
+  passthru = {
+    updateScript = gitUpdater {
+      rev-prefix = "font-alias-";
+    };
   };
 
   meta = {
