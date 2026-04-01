From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pot: finalAttrs, add changelog & downloadPage
Date: Wed, 01 Apr 2026 18:18:35 +0000
Message-ID: <505762.patch.2383acc21263@nixpkgs.nixlore.dev>
In-Reply-To: <505762@nixpkgs.nixlore.dev>
References: <505762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505762/commits/2383acc21263377d03db019a1af137213d75bc1b
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pot/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pot/default.nix b/pkgs/development/python-modules/pot/default.nix
index 36f22f78c3bd..974f96f141fb 100644
--- a/pkgs/development/python-modules/pot/default.nix
+++ b/pkgs/development/python-modules/pot/default.nix
@@ -19,7 +19,7 @@
   torch,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pot";
   version = "0.9.6.post1";
   pyproject = true;
@@ -27,7 +27,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "PythonOT";
     repo = "POT";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-db4fKXqvg9DEmbI/RTQWcOdw+3ccPk74ME0VDsXZlsQ=";
   };
 
@@ -63,7 +63,7 @@ buildPythonPackage rec {
     ];
     plot = [ matplotlib ];
     all =
-      with optional-dependencies;
+      with finalAttrs.passthru.optional-dependencies;
       (
         backend-numpy
         ++ backend-jax
@@ -137,7 +137,9 @@ buildPythonPackage rec {
   meta = {
     description = "Python Optimal Transport Library";
     homepage = "https://pythonot.github.io/";
+    changelog = "https://github.com/PythonOT/POT/blob/${finalAttrs.version}/RELEASES.md";
+    downloadPage = "https://github.com/PythonOT/POT";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ yl3dy ];
   };
-}
+})
