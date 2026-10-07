From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tilemaker: use lua5_5
Date: Wed, 07 Oct 2026 18:18:22 +0000
Message-ID: <571454.patch.e420b92732ed@nixpkgs.nixlore.dev>
In-Reply-To: <571454@nixpkgs.nixlore.dev>
References: <571454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571454/commits/e420b92732edfd81632b008c3b4581784e966b9f
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tilemaker/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ti/tilemaker/package.nix b/pkgs/by-name/ti/tilemaker/package.nix
index 03cf40c61a43..0472bc5c6905 100644
--- a/pkgs/by-name/ti/tilemaker/package.nix
+++ b/pkgs/by-name/ti/tilemaker/package.nix
@@ -5,7 +5,7 @@
   buildPackages,
   cmake,
   boost,
-  lua,
+  lua5_5,
   protobuf_21,
   rapidjson,
   shapelib,
@@ -17,6 +17,7 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "tilemaker";
   version = "3.2.0";
+  # XXX: Check the Lua version on update
 
   src = fetchFromGitHub {
     owner = "systemed";
@@ -37,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     boost
-    lua
+    lua5_5
     protobuf_21
     rapidjson
     shapelib
