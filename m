From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] arrow-adbc: set an explicit updateScript with version regex
Date: Mon, 03 Aug 2026 08:05:06 +0000
Message-ID: <548715.patch.3c0b63a6a564@nixpkgs.nixlore.dev>
In-Reply-To: <548715@nixpkgs.nixlore.dev>
References: <548715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548715/commits/3c0b63a6a56497696ad9b4ad03d39b0b9043bb3e
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arrow-adbc/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ar/arrow-adbc/package.nix b/pkgs/by-name/ar/arrow-adbc/package.nix
index eb631d4b920c..52ec1b23f78b 100644
--- a/pkgs/by-name/ar/arrow-adbc/package.nix
+++ b/pkgs/by-name/ar/arrow-adbc/package.nix
@@ -14,6 +14,9 @@
   gtest,
   libpq,
   sqlite,
+
+  # passthru
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -36,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
   preConfigure = ''
     cd c/
   '';
-  # Upstream's build invoces a custom `go build` command to build one of the
+  # Upstream's build invokes a custom `go build` command to build one of the
   # targets. We use buildGoModule's engineering to supply it the offline
   # `goModules` path and other GO[A-Z] environment variables. Ideally, there
   # should be setup hooks for the mechanisms of buildGoModule, that would make
@@ -89,11 +92,16 @@ stdenv.mkDerivation (finalAttrs: {
         ;
       sourceRoot = "${finalAttrs.src.name}/go/adbc";
       # This derivation is not really evaluated anyway, but it is used to
-      # update the vendorHash... TODO: Check that nix-update is capable of
-      # updating vendorHash automatically.
+      # update the vendorHash...
       dontBuild = true;
       dontInstall = true;
     });
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "apache-arrow-adbc-(.*)"
+      ];
+    };
   };
 
   meta = {
