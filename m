From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rofimoji: 6.5.0 -> 6.7.0
Date: Fri, 17 Oct 2025 05:22:43 +0000
Message-ID: <452820.patch.0d116bc00ab9@nixpkgs.nixlore.dev>
In-Reply-To: <452820@nixpkgs.nixlore.dev>
References: <452820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452820/commits/0d116bc00ab9b034b132f216d85fafb58eaefffb
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/fdw/rofimoji/blob/refs/tags/6.7.0/CHANGELOG.md
---
 pkgs/by-name/ro/rofimoji/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ro/rofimoji/package.nix b/pkgs/by-name/ro/rofimoji/package.nix
index 6ccdfeee37cf..aa7cca6eb539 100644
--- a/pkgs/by-name/ro/rofimoji/package.nix
+++ b/pkgs/by-name/ro/rofimoji/package.nix
@@ -15,18 +15,18 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "rofimoji";
-  version = "6.5.0";
+  version = "6.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fdw";
     repo = "rofimoji";
     tag = version;
-    hash = "sha256-CY+ddF2Rth92R22QKqOb/Us+rZhvWTaU/jKy8fljWqQ=";
+    hash = "sha256-8Y28jlmlKFyqT/OGn/jKjvivMc2U7TQvYmaTX1vCvXQ=";
   };
 
   nativeBuildInputs = [
-    python3Packages.poetry-core
+    python3Packages.hatchling
     installShellFiles
   ];
 
@@ -54,13 +54,13 @@ python3Packages.buildPythonApplication rec {
     installManPage src/picker/docs/rofimoji.1
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Simple emoji and character picker for rofi";
     mainProgram = "rofimoji";
     homepage = "https://github.com/fdw/rofimoji";
     changelog = "https://github.com/fdw/rofimoji/blob/${src.rev}/CHANGELOG.md";
-    license = licenses.mit;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ justinlovinger ];
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ justinlovinger ];
   };
 }
