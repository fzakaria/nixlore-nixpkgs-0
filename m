From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oo7: 0.5.0 -> 0.6.0; update upstream repo
Date: Sat, 28 Feb 2026 18:31:08 +0000
Message-ID: <495273.patch.e57e5909a1ad@nixpkgs.nixlore.dev>
In-Reply-To: <495273@nixpkgs.nixlore.dev>
References: <495273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495273/commits/e57e5909a1adf024a023e90e34a1bb0f7b49d0c1
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The repo has moved to https://github.com/linux-credentials/oo7.
---
 pkgs/by-name/oo/oo7/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/oo/oo7/package.nix b/pkgs/by-name/oo/oo7/package.nix
index 9f91a0f82c15..fe4f60248c95 100644
--- a/pkgs/by-name/oo/oo7/package.nix
+++ b/pkgs/by-name/oo/oo7/package.nix
@@ -10,20 +10,20 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "oo7";
-  version = "0.5.0";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
-    owner = "bilelmoussaoui";
+    owner = "linux-credentials";
     repo = "oo7";
-    rev = finalAttrs.version;
-    hash = "sha256-FIHXjbxAqEH3ekTNL0/TBFZoeDYZ84W2+UeJDxcauk8=";
+    tag = finalAttrs.version;
+    hash = "sha256-FPt37KEap7z1ant+6VHqqFBRwwE4YV3yQrc0V/kd+Mo=";
   };
 
   # TODO: this won't cover tests from the client crate
   # Additionally cargo-credential will also not be built here
   buildAndTestSubdir = "cli";
 
-  cargoHash = "sha256-4ibhHCRBsEcwG5+6Gf/uuswA/k9zJLj+RcMdmBcmvD4=";
+  cargoHash = "sha256-79bSlSbDaOtAXsJe1suMhvhsC/LoSDMZ+G/dhTTQ4EA=";
 
   nativeBuildInputs = [ pkg-config ];
 
@@ -35,8 +35,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "James Bond went on a new mission as a Secret Service provider";
-    homepage = "https://github.com/bilelmoussaoui/oo7";
-    changelog = "https://github.com/bilelmoussaoui/oo7/releases/tag/${finalAttrs.src.rev}";
+    homepage = "https://github.com/linux-credentials/oo7";
+    changelog = "https://github.com/linux-credentials/oo7/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       getchoo
