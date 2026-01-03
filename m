From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bino3d: 2.5 -> 2.6, fix build
Date: Sat, 03 Jan 2026 02:59:21 +0000
Message-ID: <476484.patch.d38c99689721@nixpkgs.nixlore.dev>
In-Reply-To: <476484@nixpkgs.nixlore.dev>
References: <476484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476484/commits/d38c9968972117f632d1c43ffd0edad8c4f67775
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bino3d/package.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/bi/bino3d/package.nix b/pkgs/by-name/bi/bino3d/package.nix
index eb8237128034..964e355924ba 100644
--- a/pkgs/by-name/bi/bino3d/package.nix
+++ b/pkgs/by-name/bi/bino3d/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchgit,
+  fetchFromGitHub,
   cmake,
   ninja,
   pkg-config,
@@ -10,13 +10,14 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  pname = "bino";
-  version = "2.5";
+  pname = "bino3d";
+  version = "2.6";
 
-  src = fetchgit {
-    url = "https://git.marlam.de/git/bino.git";
-    rev = "bino-${finalAttrs.version}";
-    hash = "sha256-vGPbSYTfRy414xVcLIvOnN4Te36HWVz7DQegNhYb3u4=";
+  src = fetchFromGitHub {
+    owner = "marlam";
+    repo = "bino";
+    tag = "bino-${finalAttrs.version}";
+    hash = "sha256-izgiAmMou/EW5KOzC8HuPaH4uVFLajoDhVwkJkzXdP0=";
   };
 
   nativeBuildInputs = [
