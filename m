From: "Anton Tayanovskyy" <anton.tayanovskyy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Disable eclib for sage on darwin+aarch64
Date: Sun, 12 Jul 2026 04:33:56 +0000
Message-ID: <540947.patch.1890ebf4dac7@nixpkgs.nixlore.dev>
In-Reply-To: <540947@nixpkgs.nixlore.dev>
References: <540947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540947/commits/1890ebf4dac72799a335322264f9fb9b0afd9aca
X-GitHub-Login: t0yv0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sage/sagelib.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sa/sage/sagelib.nix b/pkgs/by-name/sa/sage/sagelib.nix
index 46d4972f94a1..d1ecbae589ec 100644
--- a/pkgs/by-name/sa/sage/sagelib.nix
+++ b/pkgs/by-name/sa/sage/sagelib.nix
@@ -19,6 +19,7 @@
   brial,
   cliquer,
   eclib,
+  eclibEnabled ? !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64),
   ecm,
   fflas-ffpack,
   flint,
@@ -115,7 +116,10 @@ buildPythonPackage rec {
     libpng
   ];
 
-  mesonFlags = [ "-Dbuild-docs=false" ];
+  mesonFlags = [ "-Dbuild-docs=false" ]
+               ++ lib.optional (!eclibEnabled) [
+                 "-Declib=disabled"
+               ];
 
   env = lib.optionalAttrs stdenv.cc.isClang {
     # code tries to assign a unsigned long to an int in an initialized list
@@ -130,7 +134,6 @@ buildPythonPackage rec {
     boost
     brial
     cliquer
-    eclib
     ecm
     fflas-ffpack
     flint
@@ -195,6 +198,8 @@ buildPythonPackage rec {
     sphinx
     sympy
     typing-extensions
+  ] ++ lib.optional eclibEnabled [
+    eclib
   ];
 
   preBuild = ''
