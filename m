From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ablog: 0.11.12 -> 0.11.13
Date: Wed, 18 Feb 2026 01:57:43 +0000
Message-ID: <491574.patch.8e1e958a9b9e@nixpkgs.nixlore.dev>
In-Reply-To: <491574@nixpkgs.nixlore.dev>
References: <491574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491574/commits/8e1e958a9b9ea7646c2ff54797087ca1ed98cdb6
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/sunpy/ablog/releases/tag/v0.11.13

Don't ignore RemovedInSphinx90Warning, as with sphinx 9, it doesn't exist.
---
 pkgs/by-name/ab/ablog/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ab/ablog/package.nix b/pkgs/by-name/ab/ablog/package.nix
index 6fc85d7e62a2..77249f635f79 100644
--- a/pkgs/by-name/ab/ablog/package.nix
+++ b/pkgs/by-name/ab/ablog/package.nix
@@ -6,7 +6,7 @@
 }:
 
 let
-  version = "0.11.12";
+  version = "0.11.13";
 in
 python3Packages.buildPythonApplication {
   pname = "ablog";
@@ -17,7 +17,7 @@ python3Packages.buildPythonApplication {
     owner = "sunpy";
     repo = "ablog";
     tag = "v${version}";
-    hash = "sha256-bPTaxkuIKeypfnZItG9cl51flHBIx/yg0qENuiqQgY4=";
+    hash = "sha256-P1eSN3wqlPNYbYW3Rkz2Y6yFcC379dt/qK8aVNwZRSs=";
   };
 
   build-system = with python3Packages; [
@@ -43,7 +43,6 @@ python3Packages.buildPythonApplication {
 
   pytestFlags = [
     "--rootdir=src/ablog"
-    "-Wignore::sphinx.deprecation.RemovedInSphinx90Warning" # Ignore ImportError
   ];
 
   disabledTests = [
