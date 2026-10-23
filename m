From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_xkeyboard-config:_2.48_=E2=86=92_2.49?=
Date: Fri, 23 Oct 2026 23:47:16 +0000
Message-ID: <578094.patch.0d1293192b7b@nixpkgs.nixlore.dev>
In-Reply-To: <578094@nixpkgs.nixlore.dev>
References: <578094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578094/commits/0d1293192b7b5f244e8ced64287ba33f8ead4888
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://lists.x.org/archives/xorg-announce/2026-October/003758.html
https://gitlab.freedesktop.org/xkeyboard-config/xkeyboard-config/-/compare/xkeyboard-config-2.48...xkeyboard-config-2.49
---
 pkgs/by-name/xk/xkeyboard-config/package.nix | 26 ++++++++------------
 1 file changed, 10 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/xk/xkeyboard-config/package.nix b/pkgs/by-name/xk/xkeyboard-config/package.nix
index 685de9619f8c..cf93fe8e0946 100644
--- a/pkgs/by-name/xk/xkeyboard-config/package.nix
+++ b/pkgs/by-name/xk/xkeyboard-config/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitLab,
   pkg-config,
   meson,
   ninja,
@@ -9,15 +9,18 @@
   perl,
   libxslt,
   gettext,
-  writeScript,
+  gitUpdater,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "xkeyboard-config";
-  version = "2.48";
+  version = "2.49";
 
-  src = fetchurl {
-    url = "mirror://xorg/individual/data/xkeyboard-config/xkeyboard-config-${finalAttrs.version}.tar.xz";
-    hash = "sha256-t3BBMk8BCfdxYe5DdD/gS6pIWGavhGDTHkdq0/dkj9U=";
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    owner = "xkeyboard-config";
+    repo = "xkeyboard-config";
+    tag = "xkeyboard-config-${finalAttrs.version}";
+    hash = "sha256-55CigEgcPNc3YQlwFVKv+fV5W9JYwnsi9ZPgs13Z14w=";
   };
 
   strictDeps = true;
@@ -48,16 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
-    updateScript = writeScript "update-${finalAttrs.pname}" ''
-      #!/usr/bin/env nix-shell
-      #!nix-shell -i bash -p common-updater-scripts
-
-      version="$(list-directory-versions --pname ${finalAttrs.pname} \
-        --url https://xorg.freedesktop.org/releases/individual/data/xkeyboard-config/ \
-        | sort -V | tail -n1)"
-
-      update-source-version ${finalAttrs.pname} "$version"
-    '';
+    updateScript = gitUpdater { };
   };
 
   meta = {
