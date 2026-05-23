From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.numpy: remove references to dev outputs
Date: Sat, 23 May 2026 23:44:06 +0000
Message-ID: <523485.patch.96615b43f868@nixpkgs.nixlore.dev>
In-Reply-To: <523485@nixpkgs.nixlore.dev>
References: <523485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523485/commits/96615b43f868e26d567fbce6e8a2d8e62411c041
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/numpy/2.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/numpy/2.nix b/pkgs/development/python-modules/numpy/2.nix
index f336a573ca13..db41501d4e03 100644
--- a/pkgs/development/python-modules/numpy/2.nix
+++ b/pkgs/development/python-modules/numpy/2.nix
@@ -18,6 +18,7 @@
   blas,
   coreutils,
   lapack,
+  removeReferencesTo,
 
   # Reverse dependency
   sage,
@@ -103,12 +104,18 @@ buildPythonPackage (finalAttrs: {
     ln -s ${finalAttrs.finalPackage.passthru.cfg} site.cfg
   '';
 
+  postBuild = ''
+    remove-references-to -t ${blas} build/numpy/__config__.py
+    remove-references-to -t ${lapack} build/numpy/__config__.py
+  '';
+
   enableParallelBuilding = true;
 
   nativeCheckInputs = [
     hypothesis
     pytestCheckHook
     pytest-xdist
+    removeReferencesTo
     setuptools
     typing-extensions
   ];
