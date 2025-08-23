From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python313Packages.flask-babel: fix tests on darwin
Date: Sat, 23 Aug 2025 22:48:56 +0000
Message-ID: <436306.patch.bb70f58de867@nixpkgs.nixlore.dev>
In-Reply-To: <436306@nixpkgs.nixlore.dev>
References: <436306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436306/commits/bb70f58de867471c61d09e997d2d7e03c2b23bab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/flask-babel/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/flask-babel/default.nix b/pkgs/development/python-modules/flask-babel/default.nix
index 168a179fe70f..68dc96b865c8 100644
--- a/pkgs/development/python-modules/flask-babel/default.nix
+++ b/pkgs/development/python-modules/flask-babel/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
 
   # build-system
   poetry-core,
@@ -38,6 +39,15 @@ buildPythonPackage rec {
     "doc"
   ];
 
+  patches = [
+    # Fix list-translations() ordering in tests
+    # https://github.com/python-babel/flask-babel/pull/242
+    (fetchpatch {
+      url = "https://github.com/python-babel/flask-babel/pull/242/commits/999735d825ee2f94701da29bcf819ad70ee03499.patch";
+      hash = "sha256-vhP/aSWaWpy1sVOJAcrLHJN/yrB+McWO9pkXDI9GeQ4=";
+    })
+  ];
+
   nativeBuildInputs = [
     furo
     poetry-core
