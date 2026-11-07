From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proto: enable structuredAttrs
Date: Sat, 07 Nov 2026 14:27:40 +0000
Message-ID: <584511.patch.637907bdf04a@nixpkgs.nixlore.dev>
In-Reply-To: <584511@nixpkgs.nixlore.dev>
References: <584511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584511/commits/637907bdf04a7708c3b0e59f62d7027ebfffff91
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proto/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/proto/package.nix b/pkgs/by-name/pr/proto/package.nix
index 8603a83ec9c4..8353bd3f0d40 100644
--- a/pkgs/by-name/pr/proto/package.nix
+++ b/pkgs/by-name/pr/proto/package.nix
@@ -38,8 +38,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # Tests requires network access
   doCheck = false;
   cargoBuildFlags = [
-    "--bin proto"
-    "--bin proto-shim"
+    "--bin=proto"
+    "--bin=proto-shim"
   ];
 
   postInstall = ''
@@ -48,6 +48,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --set PROTO_LOOKUP_DIR $out/bin
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Pluggable multi-language version manager";
     longDescription = ''
