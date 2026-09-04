From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _cuda.lib.allowUnfreeCudaPredicate: handle compound licenses
Date: Fri, 04 Sep 2026 23:30:04 +0000
Message-ID: <560037.patch.9c39fe576601@nixpkgs.nixlore.dev>
In-Reply-To: <560037@nixpkgs.nixlore.dev>
References: <560037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560037/commits/9c39fe5766015c8b16d79f03128c85d361c823ad
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b644b7e50a508f439e52f83b98ea6ac6f6b99c96)
---
 .../cuda-modules/_cuda/lib/cuda.nix           | 21 +++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/cuda-modules/_cuda/lib/cuda.nix b/pkgs/development/cuda-modules/_cuda/lib/cuda.nix
index 09cf9c588f4a..2ce8bbcc0d0a 100644
--- a/pkgs/development/cuda-modules/_cuda/lib/cuda.nix
+++ b/pkgs/development/cuda-modules/_cuda/lib/cuda.nix
@@ -115,13 +115,22 @@
   */
   allowUnfreeCudaPredicate =
     let
-      cudaLicenseNames = [
-        lib.licenses.nvidiaCuda.shortName
+      cudaLicenses = [
+        lib.licenses.nvidiaCuda
+        lib.licenses.nvidiaCudaRedist
       ]
-      ++ lib.map (license: license.shortName) (lib.attrValues _cuda.lib.licenses);
+      ++ lib.attrValues _cuda.lib.licenses;
+      cudaLicenseNames = lib.map (license: license.shortName) cudaLicenses;
     in
     package:
-    lib.all (license: license.free || lib.elem (license.shortName or null) cudaLicenseNames) (
-      lib.toList package.meta.license
-    );
+    # new compound licenses
+    if lib.isAttrs package.meta.license && lib.hasAttr "licenseType" package.meta.license then
+      lib.licenses.evaluateProperty (
+        license: (license.free or false) || lib.elem license cudaLicenses
+      ) true (package.meta.license or [ ])
+    else
+      # old license list
+      lib.all (
+        license: (license.free or false) || lib.elem (license.shortName or null) cudaLicenseNames
+      ) (lib.toList package.meta.license);
 }
