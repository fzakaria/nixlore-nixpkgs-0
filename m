From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pypdf: 6.12.2 -> 6.13.2
Date: Wed, 10 Jun 2026 18:39:15 +0000
Message-ID: <530465.patch.8c9472aafc2a@nixpkgs.nixlore.dev>
In-Reply-To: <530465@nixpkgs.nixlore.dev>
References: <530465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530465/commits/8c9472aafc2afbc6f34f78964ea01c8ab339ce62
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/py-pdf/pypdf/compare/6.12.2...6.13.2

Changelog: https://github.com/py-pdf/pypdf/blob/6.13.2/CHANGELOG.md
(cherry picked from commit 3d067b05b900eaebc9b4bcfda423938e0c435783)
---
 pkgs/development/python-modules/pypdf/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pypdf/default.nix b/pkgs/development/python-modules/pypdf/default.nix
index 8f3ff66f4a5c..6197626d1be8 100644
--- a/pkgs/development/python-modules/pypdf/default.nix
+++ b/pkgs/development/python-modules/pypdf/default.nix
@@ -17,6 +17,7 @@
 
   # optionals
   cryptography,
+  fonttools,
   pillow,
 
   # tests
@@ -27,7 +28,7 @@
 
 buildPythonPackage rec {
   pname = "pypdf";
-  version = "6.12.2";
+  version = "6.13.2";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -38,7 +39,7 @@ buildPythonPackage rec {
     tag = version;
     # fetch sample files used in tests
     fetchSubmodules = true;
-    hash = "sha256-rRvRAasPgE5nCChYJYB9olSE3RWmztYSJoAbmh+a3Q0=";
+    hash = "sha256-P/tm4roaVVnEq/bUsyk3S2ts7UWBWbDuZ1RqNKGxUS0=";
   };
 
   outputs = [
@@ -62,8 +63,9 @@ buildPythonPackage rec {
   dependencies = lib.optionals (pythonOlder "3.11") [ typing-extensions ];
 
   optional-dependencies = rec {
-    full = crypto ++ image;
+    full = crypto ++ fonts ++ image;
     crypto = [ cryptography ];
+    fonts = [ fonttools ];
     image = [ pillow ];
   };
 
