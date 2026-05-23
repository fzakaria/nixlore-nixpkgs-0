From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guile-fibers: 1.3.1 -> 1.4.3
Date: Sat, 23 May 2026 12:26:42 +0000
Message-ID: <523340.patch.1e5ea0a2b9a6@nixpkgs.nixlore.dev>
In-Reply-To: <523340@nixpkgs.nixlore.dev>
References: <523340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523340/commits/1e5ea0a2b9a642bad16dfd500a7c50861ec96810
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/gu/guile-fibers/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/gu/guile-fibers/package.nix b/pkgs/by-name/gu/guile-fibers/package.nix
index 37d1e50eba55..3a862431ff2b 100644
--- a/pkgs/by-name/gu/guile-fibers/package.nix
+++ b/pkgs/by-name/gu/guile-fibers/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
+  fetchFromGitea,
   autoreconfHook,
   guile,
   libevent,
@@ -11,13 +11,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "guile-fibers";
-  version = "1.3.1";
+  version = "1.4.3";
 
-  src = fetchFromGitHub {
-    owner = "wingo";
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "guile";
     repo = "fibers";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-jJKA5JEHsmqQ/IKb1aNmOtoVaGKNjcgTKyo5VCiJbXM=";
+    hash = "sha256-RiZYHnlvUd1/LAJ7YpOdoMFGpwtGsnp+aDQjxoBPCuA=";
   };
 
   strictDeps = true;
@@ -39,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   meta = {
-    homepage = "https://github.com/wingo/fibers";
+    homepage = "https://codeberg.org/guile/fibers";
     description = "Concurrent ML-like concurrency for Guile";
     license = lib.licenses.lgpl3Plus;
     maintainers = [ ];
