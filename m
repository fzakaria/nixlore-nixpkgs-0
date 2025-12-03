From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] ansifilter: use GitLab src
Date: Wed, 03 Dec 2025 09:50:03 +0000
Message-ID: <467425.patch.8a7639f1d1ad@nixpkgs.nixlore.dev>
In-Reply-To: <467425@nixpkgs.nixlore.dev>
References: <467425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467425/commits/8a7639f1d1ad40455a92cd05cf28d57099bd1f47
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream's andre-simon.de website is not using SSL, and using the GitLab
repo should be more reliable in terms of automatic updates.
---
 pkgs/by-name/an/ansifilter/package.nix | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/an/ansifilter/package.nix b/pkgs/by-name/an/ansifilter/package.nix
index 7b80800a8059..7a039987eb8a 100644
--- a/pkgs/by-name/an/ansifilter/package.nix
+++ b/pkgs/by-name/an/ansifilter/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitLab,
   pkg-config,
   boost,
   lua,
@@ -11,9 +11,11 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "ansifilter";
   version = "2.22";
 
-  src = fetchurl {
-    url = "http://www.andre-simon.de/zip/ansifilter-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-zP9BynQLgTv5EDhotQAPQkPTKnUwTqkpohTEm5Q+zJM=";
+  src = fetchFromGitLab {
+    owner = "saalen";
+    repo = "ansifilter";
+    tag = finalAttrs.version;
+    hash = "sha256-jCgucC5mHkDwVtTKP92RBStxpouQCR7PHWkDt0y+9BM=";
   };
 
   nativeBuildInputs = [
@@ -35,13 +37,14 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   meta = {
-    description = "Tool to convert ANSI to other formats";
+    description = "ANSI sequence filter";
     mainProgram = "ansifilter";
     longDescription = ''
-      Tool to remove ANSI or convert them to another format
-      (HTML, TeX, LaTeX, RTF, Pango or BBCode)
+      Ansifilter handles text files containing ANSI terminal escape codes.
+      The command sequences may be stripped or be interpreted to generate formatted
+      output (HTML, RTF, TeX, LaTeX, BBCode, Pango).
     '';
-    homepage = "http://www.andre-simon.de/doku/ansifilter/en/ansifilter.html";
+    homepage = "https://gitlab.com/saalen/ansifilter";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ doronbehar ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
