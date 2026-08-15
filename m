From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] pgsrip: relax trakit
Date: Sat, 15 Aug 2026 04:07:41 +0000
Message-ID: <552880.patch.f4a7200876ae@nixpkgs.nixlore.dev>
In-Reply-To: <552880@nixpkgs.nixlore.dev>
References: <552880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552880/commits/f4a7200876ae6ba40885fca3b54abd1460a3c1ef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pgsrip/package.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pg/pgsrip/package.nix b/pkgs/by-name/pg/pgsrip/package.nix
index 44080d62d5e4..3f2545e0e026 100644
--- a/pkgs/by-name/pg/pgsrip/package.nix
+++ b/pkgs/by-name/pg/pgsrip/package.nix
@@ -16,7 +16,14 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-8UzElhMdhjZERdogtAbkcfw67blk9lOTQ09vjF5SXm4=";
   };
 
-  build-system = [ python3Packages.poetry-core ];
+  pythonRelaxDeps = [
+    "click"
+    "opencv-python"
+    "setuptools"
+    "trakit"
+  ];
+
+  build-system = with python3Packages; [ poetry-core ];
 
   dependencies = with python3Packages; [
     babelfish
@@ -30,11 +37,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     trakit
   ];
 
-  pythonRelaxDeps = [
-    "click"
-    "opencv-python"
-    "setuptools"
-  ];
+  pythonImportsCheck = [ "pgsrip" ];
 
   meta = {
     description = "Rip your PGS subtitles";
