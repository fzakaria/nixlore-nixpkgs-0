From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] asunder: switch to GTK 3 fork
Date: Fri, 22 May 2026 00:03:19 +0000
Message-ID: <522843.patch.bf30dd0b2152@nixpkgs.nixlore.dev>
In-Reply-To: <522843@nixpkgs.nixlore.dev>
References: <522843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522843/commits/bf30dd0b21528f4e91cb35a6b9ebd03231989c7a
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: codex with gpt-5.5-high
---
 pkgs/by-name/as/asunder/package.nix | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/as/asunder/package.nix b/pkgs/by-name/as/asunder/package.nix
index 3299b9ef16d5..31bb09cb0179 100644
--- a/pkgs/by-name/as/asunder/package.nix
+++ b/pkgs/by-name/as/asunder/package.nix
@@ -1,9 +1,10 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  autoreconfHook,
+  fetchFromGitHub,
   makeWrapper,
-  gtk2,
+  gtk3,
   libcddb,
   intltool,
   pkg-config,
@@ -36,20 +37,24 @@ let
 in
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "3.0.2";
   pname = "asunder";
-  src = fetchurl {
-    url = "http://littlesvr.ca/asunder/releases/asunder-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-txNB10bM9WqnexeFxq+BqmQdCErD00t4vrU3YYhItks=";
+  version = "3.1.0-unstable-2025-03-24";
+
+  src = fetchFromGitHub {
+    owner = "rizalmart";
+    repo = "asunder-gtk3";
+    rev = "e3676704f7c7912e61ad7d78fe19015c102a27e1";
+    hash = "sha256-bJVrSbjOUkmrF76e6euM5VPwbvvRrA5ZLPzZGjEep98=";
   };
 
   nativeBuildInputs = [
+    autoreconfHook
     intltool
     makeWrapper
     pkg-config
   ];
   buildInputs = [
-    gtk2
+    gtk3
     libcddb
   ];
 
@@ -61,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Graphical Audio CD ripper and encoder for Linux";
     mainProgram = "asunder";
-    homepage = "http://littlesvr.ca/asunder/index.php";
+    homepage = "https://github.com/rizalmart/asunder-gtk3";
     license = lib.licenses.gpl2;
     maintainers = with lib.maintainers; [ mudri ];
     platforms = lib.platforms.linux;
