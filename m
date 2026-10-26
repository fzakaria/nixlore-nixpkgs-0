From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] airshipper: migrate to finalAttrs
Date: Mon, 26 Oct 2026 17:41:54 +0000
Message-ID: <579312.patch.ee67fc75b8c9@nixpkgs.nixlore.dev>
In-Reply-To: <579312@nixpkgs.nixlore.dev>
References: <579312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579312/commits/ee67fc75b8c90e396412618567cafd31bada43ad
X-GitHub-Login: NeuralModder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 855542ab36a02b3e66afe15aebc54419cc0c41ea)
---
 pkgs/by-name/ai/airshipper/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ai/airshipper/package.nix b/pkgs/by-name/ai/airshipper/package.nix
index fa4de92417b8..7068cc56482f 100644
--- a/pkgs/by-name/ai/airshipper/package.nix
+++ b/pkgs/by-name/ai/airshipper/package.nix
@@ -23,7 +23,6 @@
   patchelf,
 }:
 let
-  version = "0.17.0";
   # Patch for airshipper to install veloren client
   patchVoxygen =
     let
@@ -62,14 +61,14 @@ let
       veloren-server-cli
   '';
 in
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "airshipper";
-  inherit version;
+  version = "0.17.0";
 
   src = fetchFromGitLab {
     owner = "Veloren";
     repo = "airshipper";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-M89RswC08MZnNfk2T1+rtDajTpDGTnJoZ2U8bU5U2+0=";
   };
 
@@ -103,7 +102,7 @@ rustPlatform.buildRustPackage rec {
     ${patchelf}/bin/patchelf \
       --set-rpath ${
         lib.makeLibraryPath (
-          buildInputs
+          finalAttrs.buildInputs
           ++ [
             (lib.getLib stdenv.cc.cc)
             stdenv.cc.libc
@@ -132,4 +131,4 @@ rustPlatform.buildRustPackage rec {
     license = lib.licenses.gpl3;
     maintainers = with lib.maintainers; [ yusdacra ];
   };
-}
+})
