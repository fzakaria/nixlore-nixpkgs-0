From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opensoldat: fix version, switch to finalAttrs
Date: Tue, 28 Jul 2026 00:24:20 +0000
Message-ID: <546497.patch.754507319e05@nixpkgs.nixlore.dev>
In-Reply-To: <546497@nixpkgs.nixlore.dev>
References: <546497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546497/commits/754507319e0557b1170bf2f760066e513afcfbf1
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opensoldat/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/op/opensoldat/package.nix b/pkgs/by-name/op/opensoldat/package.nix
index e9496e4aa5ce..e6de1fae4deb 100644
--- a/pkgs/by-name/op/opensoldat/package.nix
+++ b/pkgs/by-name/op/opensoldat/package.nix
@@ -17,9 +17,9 @@
 }:
 
 let
-  base = stdenv.mkDerivation rec {
+  base = stdenv.mkDerivation (finalAttrs: {
     pname = "opensoldat-base";
-    version = "unstable-2025-10-16";
+    version = "0.4-unstable-2025-10-15";
 
     src = fetchFromGitHub {
       name = "base";
@@ -44,15 +44,15 @@ let
       description = "Opensoldat's base game content";
       license = lib.licenses.cc-by-40;
       platforms = lib.platforms.all;
-      inherit (src.meta) homepage;
+      inherit (finalAttrs.src.meta) homepage;
     };
-  };
+  });
 
 in
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "opensoldat";
-  version = "unstable-2025-10-21";
+  version = "1.8-unstable-2025-10-16";
 
   src = fetchFromGitHub {
     name = "opensoldat";
@@ -112,7 +112,7 @@ stdenv.mkDerivation rec {
       lib.licenses.mit
       base.meta.license
     ];
-    inherit (src.meta) homepage;
+    inherit (finalAttrs.src.meta) homepage;
     maintainers = [ lib.maintainers.sternenseemann ];
     platforms = [
       "x86_64-linux"
@@ -123,4 +123,4 @@ stdenv.mkDerivation rec {
     # aarch64 and arm support should be possible:
     # https://github.com/opensoldat/opensoldat/issues/45
   };
-}
+})
