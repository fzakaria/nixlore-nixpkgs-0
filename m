From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.gerbonara: migrate to finalAttrs
Date: Wed, 29 Apr 2026 14:01:42 +0000
Message-ID: <514740.patch.fb236f8a82a2@nixpkgs.nixlore.dev>
In-Reply-To: <514740@nixpkgs.nixlore.dev>
References: <514740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514740/commits/fb236f8a82a2919116906cc0c63eec512ee92087
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gerbonara/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/gerbonara/default.nix b/pkgs/development/python-modules/gerbonara/default.nix
index 7306fb50dade..eaf6dcacddc4 100644
--- a/pkgs/development/python-modules/gerbonara/default.nix
+++ b/pkgs/development/python-modules/gerbonara/default.nix
@@ -9,7 +9,7 @@
   rtree,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "gerbonara";
   version = "1.6.3";
   pyproject = true;
@@ -17,7 +17,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "jaseg";
     repo = "gerbonara";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-XWxYgnzvebO+iTL6idWyX+j7bsyvNkWdKDEuqsU/p4w=";
   };
 
@@ -38,9 +38,9 @@ buildPythonPackage rec {
 
   meta = {
     description = "Pythonic library for reading/modifying/writing Gerber/Excellon/IPC-356 files";
-    mainProgram = "gerbonara";
     homepage = "https://github.com/jaseg/gerbonara";
-    license = with lib.licenses; [ asl20 ];
+    license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ wulfsta ];
+    mainProgram = "gerbonara";
   };
-}
+})
