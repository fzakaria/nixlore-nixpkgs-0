From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nbconflux: fix build
Date: Mon, 23 Mar 2026 06:38:29 +0000
Message-ID: <502432.patch.b0c586b89cba@nixpkgs.nixlore.dev>
In-Reply-To: <502432@nixpkgs.nixlore.dev>
References: <502432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502432/commits/b0c586b89cba254a4e833d562e33d2003340603b
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nbconflux/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/nbconflux/default.nix b/pkgs/development/python-modules/nbconflux/default.nix
index 9a6eae1e713d..3c1809fc25e3 100644
--- a/pkgs/development/python-modules/nbconflux/default.nix
+++ b/pkgs/development/python-modules/nbconflux/default.nix
@@ -2,11 +2,14 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  bleach,
+  html5lib,
   nbconvert,
   pytestCheckHook,
   requests,
   responses,
   setuptools,
+  traitlets,
   versioneer,
 }:
 
@@ -28,8 +31,11 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
+    bleach
+    html5lib
     nbconvert
     requests
+    traitlets
   ];
 
   nativeCheckInputs = [
