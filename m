From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gfold: use finalAttrs, remove lib
Date: Sat, 11 Oct 2025 17:14:35 +0000
Message-ID: <451062.patch.0dc3bb079dd1@nixpkgs.nixlore.dev>
In-Reply-To: <451062@nixpkgs.nixlore.dev>
References: <451062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451062/commits/0dc3bb079dd1e681f1709ce88b54a1508a01fe1b
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gf/gfold/package.nix | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/gf/gfold/package.nix b/pkgs/by-name/gf/gfold/package.nix
index 953c38a8ff19..d3dec2fd824e 100644
--- a/pkgs/by-name/gf/gfold/package.nix
+++ b/pkgs/by-name/gf/gfold/package.nix
@@ -7,17 +7,14 @@
   mold,
 }:
 
-let
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gfold";
   version = "2025.9.0";
-in
-rustPlatform.buildRustPackage {
-  inherit pname version;
 
   src = fetchFromGitHub {
     owner = "nickgerace";
     repo = "gfold";
-    rev = version;
+    rev = finalAttrs.version;
     hash = "sha256-sPvhZaDGInXH2PT8fg28m7wyDZiIE4fFScNO8WIjV9s=";
   };
 
@@ -28,15 +25,15 @@ rustPlatform.buildRustPackage {
   passthru.tests.version = testers.testVersion {
     package = gfold;
     command = "gfold --version";
-    inherit version;
+    inherit (finalAttrs) version;
   };
 
-  meta = with lib; {
+  meta = {
     description = "CLI tool to help keep track of your Git repositories, written in Rust";
     homepage = "https://github.com/nickgerace/gfold";
-    license = licenses.asl20;
-    maintainers = [ maintainers.sigmanificient ];
-    platforms = platforms.unix;
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ sigmanificient ];
+    platforms = lib.platforms.unix;
     mainProgram = "gfold";
   };
-}
+})
