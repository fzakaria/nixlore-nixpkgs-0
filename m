From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gay: add ambossmann as maintainer, fix pname misuse
Date: Wed, 28 Oct 2026 11:35:30 +0000
Message-ID: <580013.patch.0fe25c1eb450@nixpkgs.nixlore.dev>
In-Reply-To: <580013@nixpkgs.nixlore.dev>
References: <580013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580013/commits/0fe25c1eb45072d6c90b7098dfdacaf62fa8983b
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gay/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ga/gay/package.nix b/pkgs/by-name/ga/gay/package.nix
index d72ff6a23ce4..b46155a8c67a 100644
--- a/pkgs/by-name/ga/gay/package.nix
+++ b/pkgs/by-name/ga/gay/package.nix
@@ -9,7 +9,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pyproject = true;
 
   src = fetchPypi {
-    inherit (finalAttrs) pname version;
+    pname = "gay";
+    inherit (finalAttrs) version;
     hash = "sha256-pSxRrXnv4tfu7awVnOsQwC2ZOS4qsfCphFR/fpTNdPc=";
   };
 
@@ -19,7 +20,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     homepage = "https://github.com/ms-jpq/gay";
     description = "Colour your text / terminal to be more gay";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ CodeLongAndProsper90 ];
+    maintainers = with lib.maintainers; [
+      CodeLongAndProsper90
+      ambossmann
+    ];
     mainProgram = "gay";
   };
 })
