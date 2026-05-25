From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] mcaimi-st: fix repository
Date: Mon, 25 May 2026 08:25:02 +0000
Message-ID: <523922.patch.e341b869603d@nixpkgs.nixlore.dev>
In-Reply-To: <523922@nixpkgs.nixlore.dev>
References: <523922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523922/commits/e341b869603d6571e7160e920a4d44eacf565637
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

old repo: https://github.com/mcaimi/st
---
 pkgs/by-name/mc/mcaimi-st/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mc/mcaimi-st/package.nix b/pkgs/by-name/mc/mcaimi-st/package.nix
index 62b03e0d9e00..8a95bdd53db7 100644
--- a/pkgs/by-name/mc/mcaimi-st/package.nix
+++ b/pkgs/by-name/mc/mcaimi-st/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
+  fetchFromCodeberg,
   fontconfig,
   libx11,
   libxext,
@@ -13,9 +13,12 @@
 
 stdenv.mkDerivation {
   pname = "mcaimi-st";
-  version = "0-unstable-2025-09-22";
+  version = "0.9.3-unstable-2025-09-22";
 
-  src = fetchFromGitHub {
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromCodeberg {
     owner = "mcaimi";
     repo = "st";
     rev = "667ded8e13457b0ba9d84b98545885e5a3e9dcc7";
@@ -24,7 +27,9 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [
     pkg-config
+    ncurses
   ];
+
   buildInputs = [
     fontconfig
     libx11
@@ -43,7 +48,7 @@ stdenv.mkDerivation {
   };
 
   meta = {
-    homepage = "https://github.com/mcaimi/st";
+    homepage = "https://codeberg.org/mcaimi/st";
     description = "Suckless Terminal fork";
     mainProgram = "st";
     license = lib.licenses.mit;
