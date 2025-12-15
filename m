From: "masrlinu" <5259918+masrlinu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.krohnkite: moved to codeberg.org
Date: Mon, 15 Dec 2025 12:36:41 +0000
Message-ID: <471015.patch.3009b7c3972a@nixpkgs.nixlore.dev>
In-Reply-To: <471015@nixpkgs.nixlore.dev>
References: <471015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471015/commits/3009b7c3972a88cb08f8f6dbf575b765c84e4fa7
X-GitHub-Login: masrlinu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/third-party/krohnkite/default.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/kde/third-party/krohnkite/default.nix b/pkgs/kde/third-party/krohnkite/default.nix
index 6c2ba0138b09..ee805e172f55 100644
--- a/pkgs/kde/third-party/krohnkite/default.nix
+++ b/pkgs/kde/third-party/krohnkite/default.nix
@@ -2,7 +2,7 @@
   lib,
   nix-update-script,
   buildNpmPackage,
-  fetchFromGitHub,
+  fetchFromGitea,
   nodejs_22,
   kwin,
   kpackage,
@@ -12,10 +12,11 @@ buildNpmPackage (finalAttrs: {
   pname = "krohnkite";
   version = "0.9.9.2";
 
-  src = fetchFromGitHub {
+  src = fetchFromGitea {
+    domain = "codeberg.org";
     owner = "anametologin";
-    repo = "krohnkite";
-    tag = finalAttrs.version;
+    repo = "Krohnkite";
+    rev = finalAttrs.version;
     hash = "sha256-gulKg23BeWL270B2omRYJIuAHIsKu1cBVpimgButM9I=";
   };
 
@@ -56,8 +57,8 @@ buildNpmPackage (finalAttrs: {
 
   meta = {
     description = "Dynamic Tiling Extension for KWin 6";
-    homepage = "https://github.com/anametologin/krohnkite";
-    changelog = "https://github.com/anametologin/krohnkite/releases/tag/${finalAttrs.version}";
+    homepage = "https://codeberg.org/anametologin/Krohnkite";
+    changelog = "https://codeberg.org/anametologin/Krohnkite/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       ben9986
