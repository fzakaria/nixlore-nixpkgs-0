From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] python3Packages.hyperscan: mark broken due to pcre removal
Date: Sun, 25 Oct 2026 16:50:14 +0000
Message-ID: <578893.patch.15bf14a6208c@nixpkgs.nixlore.dev>
In-Reply-To: <578893@nixpkgs.nixlore.dev>
References: <578893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578893/commits/15bf14a6208c82e3d4e418e7f0ebe8b33d89c92d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hyperscan/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hyperscan/default.nix b/pkgs/development/python-modules/hyperscan/default.nix
index 33d8286fe3bb..9fa584fe89bd 100644
--- a/pkgs/development/python-modules/hyperscan/default.nix
+++ b/pkgs/development/python-modules/hyperscan/default.nix
@@ -7,7 +7,7 @@
   cmake,
   ninja,
   pathspec,
-  pcre,
+  pcre2,
   scikit-build-core,
   pytestCheckHook,
   pytest-mock,
@@ -17,7 +17,7 @@ let
     name = "hyperscan-static-deps";
     paths = [
       (pkgs.hyperscan.override { withStatic = true; })
-      (pcre.overrideAttrs { dontDisableStatic = 0; }).out
+      pcre2
     ];
   };
 in
@@ -58,6 +58,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   meta = {
+    broken = true; # doesn't build with pcre2
     description = "CPython extension for the Hyperscan regular expression matching library";
     homepage = "https://github.com/darvid/python-hyperscan";
     changelog = "https://github.com/darvid/python-hyperscan/blob/${finalAttrs.src.tag}/CHANGELOG.md";
