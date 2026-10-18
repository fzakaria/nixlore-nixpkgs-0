From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doit: fix passthru overridePythonAttrs
Date: Sun, 18 Oct 2026 20:40:50 +0000
Message-ID: <575745.patch.f85dabc01bbb@nixpkgs.nixlore.dev>
In-Reply-To: <575745@nixpkgs.nixlore.dev>
References: <575745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575745/commits/f85dabc01bbbd5414ca6660dae6a51bad5b001b8
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/doit/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/doit/default.nix b/pkgs/development/python-modules/doit/default.nix
index 753a334bd5fe..c28745552066 100644
--- a/pkgs/development/python-modules/doit/default.nix
+++ b/pkgs/development/python-modules/doit/default.nix
@@ -16,6 +16,7 @@
   pyflakes,
   configclass,
   mergedict,
+  doit,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -54,7 +55,8 @@ buildPythonPackage (finalAttrs: {
 
   passthru.tests = {
     # hangs on darwin
-    check = finalAttrs.finalPackage.overridePythonAttrs (_: {
+    # note: overridePythonAttrs is not available in finalAttrs.finalPackage
+    check = doit.overridePythonAttrs (_: {
       doCheck = !stdenv.hostPlatform.isDarwin;
     });
   };
