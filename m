From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] gnome-shell: 51.rc -> 51.0
Date: Thu, 03 Sep 2026 11:50:14 +0000
Message-ID: <559510.patch.b0156c8954af@nixpkgs.nixlore.dev>
In-Reply-To: <559510@nixpkgs.nixlore.dev>
References: <559510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559510/commits/b0156c8954af7f422308c0b60e3b550044dc1da9
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gnome-shell/-/compare/51.rc...51.0
---
 pkgs/by-name/gn/gnome-shell/package.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-shell/package.nix b/pkgs/by-name/gn/gnome-shell/package.nix
index 7ffdb744f407..7990712ac5bd 100644
--- a/pkgs/by-name/gn/gnome-shell/package.nix
+++ b/pkgs/by-name/gn/gnome-shell/package.nix
@@ -1,6 +1,5 @@
 {
   fetchurl,
-  fetchpatch,
   replaceVars,
   lib,
   stdenv,
@@ -74,7 +73,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-shell";
-  version = "51.rc";
+  version = "51.0";
 
   outputs = [
     "out"
@@ -83,7 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-shell/${lib.versions.major finalAttrs.version}/gnome-shell-${finalAttrs.version}.tar.xz";
-    hash = "sha256-uxjNSkxXruWxqjImDYiGm8GKqb8kA8bTR02SYZSeOVI=";
+    hash = "sha256-IXm6sTrzU0JwZQlq+L89MNp7huDFFuW6hqFJmK+VdfY=";
   };
 
   patches = [
@@ -108,12 +107,6 @@ stdenv.mkDerivation (finalAttrs: {
     # https://gitlab.gnome.org/GNOME/gnome-shell/issues/2591
     # Reverts https://gitlab.gnome.org/GNOME/gnome-shell/-/merge_requests/1101
     ./greeter-logo-size.patch
-
-    # Fixes build: https://gitlab.gnome.org/GNOME/gnome-shell/-/merge_requests/4384
-    (fetchpatch {
-      url = "https://gitlab.gnome.org/GNOME/gnome-shell/-/commit/877b7dd14fa36a1b3810034bdfd05425be2e1817.patch";
-      hash = "sha256-klScQaVL71eJzmbzMGAKpc5HtnDFc3074MjeMP1ie6Y=";
-    })
   ];
 
   nativeBuildInputs = [
