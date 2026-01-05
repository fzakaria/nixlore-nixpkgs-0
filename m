From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python314Packages.pypika: add patch to fix ast deprecation
Date: Mon, 05 Jan 2026 15:56:17 +0000
Message-ID: <477195.patch.cbccbf934de5@nixpkgs.nixlore.dev>
In-Reply-To: <477195@nixpkgs.nixlore.dev>
References: <477195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477195/commits/cbccbf934de511f2cceea39dca260bf308db5fa2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pypika/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/pypika/default.nix b/pkgs/development/python-modules/pypika/default.nix
index b13d5511783b..bd29b60e11f6 100644
--- a/pkgs/development/python-modules/pypika/default.nix
+++ b/pkgs/development/python-modules/pypika/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   parameterized,
   unittestCheckHook,
   setuptools,
@@ -19,6 +20,15 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-Lawsc19sJ3U7rCOnYvDWhWqK/J+Hd3zKG6TrhDsTtVs=";
   };
 
+  patches = [
+    # Fix ast deprecation warnings, https://github.com/HENNGE/arsenic/pull/160
+    (fetchpatch {
+      name = "ast-deprecation.patch";
+      url = "https://github.com/pyctrl/pypika/commit/e302e4d1c26242bcff61b50e0e8f157f181e1bc0.patch";
+      hash = "sha256-pbJwOE5xaAapMKdm1xsNrISbCzHIKuhCgA2lA0vB1T8=";
+    })
+  ];
+
   build-system = [ setuptools ];
 
   nativeCheckInputs = [
