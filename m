From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/64] python3Packages.djvulibre-python: use unittestFlags, finalAttrs
Date: Fri, 09 Oct 2026 10:55:53 +0000
Message-ID: <572090.patch.9d39cf1238b2@nixpkgs.nixlore.dev>
In-Reply-To: <572090@nixpkgs.nixlore.dev>
References: <572090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572090/commits/9d39cf1238b2423303564dd153d6fcc12367f45d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/djvulibre-python/default.nix      | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/djvulibre-python/default.nix b/pkgs/development/python-modules/djvulibre-python/default.nix
index b5212124bfda..ddd7ec7fd0ee 100644
--- a/pkgs/development/python-modules/djvulibre-python/default.nix
+++ b/pkgs/development/python-modules/djvulibre-python/default.nix
@@ -10,7 +10,7 @@
   unittestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "djvulibre-python";
   version = "0.9.3";
   pyproject = true;
@@ -18,7 +18,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "FriedrichFroebel";
     repo = "python-djvulibre";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-ntDRntNxVchZm+i+qBbiZlfHAXJRKMin9Hi+BoJQjTM=";
   };
 
@@ -42,8 +42,8 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ unittestCheckHook ];
 
-  unittestFlagsArray = [
-    "tests"
+  unittestFlags = [
+    "--start-directory=tests"
     "-v"
   ];
 
@@ -51,7 +51,7 @@ buildPythonPackage rec {
     description = "Python support for the DjVu image format";
     homepage = "https://github.com/FriedrichFroebel/python-djvulibre";
     license = lib.licenses.gpl2Only;
-    changelog = "https://github.com/FriedrichFroebel/python-djvulibre/releases/tag/${src.tag}";
+    changelog = "https://github.com/FriedrichFroebel/python-djvulibre/releases/tag/${finalAttrs.src.tag}";
     maintainers = with lib.maintainers; [ dansbandit ];
   };
-}
+})
