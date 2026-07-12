From: "Anton Tayanovskyy" <anton.tayanovskyy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sage: scope the ntl threads disablement to darwin
Date: Sun, 12 Jul 2026 19:08:39 +0000
Message-ID: <541155.patch.8a9d8cf6d007@nixpkgs.nixlore.dev>
In-Reply-To: <541155@nixpkgs.nixlore.dev>
References: <541155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541155/commits/8a9d8cf6d0072dbd57ccf99785645fd3f5b44aa7
X-GitHub-Login: t0yv0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sage/package.nix | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sa/sage/package.nix b/pkgs/by-name/sa/sage/package.nix
index 44300857e8de..54d5323a1712 100644
--- a/pkgs/by-name/sa/sage/package.nix
+++ b/pkgs/by-name/sa/sage/package.nix
@@ -1,5 +1,6 @@
 {
   pkgs,
+  stdenv,
   withDoc ? false,
   requireSageTests ? true,
   extraPythonPackages ? ps: [ ],
@@ -12,11 +13,16 @@
 let
   inherit (pkgs) symlinkJoin callPackage mathjax;
 
-  ntl = pkgs.ntl.overrideAttrs (old: {
-    configureFlags = (old.configureFlags or [ ]) ++ [
-      "NTL_THREADS=off"
-    ];
-  });
+  ntl = (
+    if stdenv.hostPlatform.isDarwin then
+      (pkgs.ntl.overrideAttrs (old: {
+        configureFlags = (old.configureFlags or [ ]) ++ [
+          "NTL_THREADS=off"
+        ];
+      }))
+    else
+      pkgs.ntl
+  );
 
   python3 = pkgs.python3 // {
     pkgs = pkgs.python3.pkgs.overrideScope (
