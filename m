From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] dtrx: sort inputs
Date: Mon, 08 Jun 2026 01:58:15 +0000
Message-ID: <529351.patch.ff951ec23a30@nixpkgs.nixlore.dev>
In-Reply-To: <529351@nixpkgs.nixlore.dev>
References: <529351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529351/commits/ff951ec23a3019f369a3d9d9949f083b3765806b
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dt/dtrx/package.nix | 36 ++++++++++++++++----------------
 1 file changed, 18 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/dt/dtrx/package.nix b/pkgs/by-name/dt/dtrx/package.nix
index 711fc0c01282..a5417141e99a 100644
--- a/pkgs/by-name/dt/dtrx/package.nix
+++ b/pkgs/by-name/dt/dtrx/package.nix
@@ -1,24 +1,24 @@
 {
-  lib,
+  binutils,
+  bzip2,
+  cabextract,
+  cpio,
   fetchFromGitHub,
   gitUpdater,
-  python3Packages,
   gnutar,
-  unzip,
-  lhasa,
-  rpm,
-  binutils,
-  cpio,
   gzip,
+  lhasa,
+  lib,
+  lzip,
   p7zip,
-  cabextract,
+  python3Packages,
+  rpm,
   unrar,
   unshield,
-  bzip2,
+  unzip,
   xz,
-  lzip,
-  unzipSupport ? false,
   unrarSupport ? false,
+  unzipSupport ? false,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -37,21 +37,21 @@ python3Packages.buildPythonApplication (finalAttrs: {
     let
       archivers = lib.makeBinPath (
         [
-          gnutar
-          lhasa
-          rpm
           binutils
+          bzip2
+          cabextract
           cpio
+          gnutar
           gzip
+          lhasa
+          lzip
           p7zip
-          cabextract
+          rpm
           unshield
-          bzip2
           xz
-          lzip
         ]
-        ++ lib.optional unzipSupport unzip
         ++ lib.optional unrarSupport unrar
+        ++ lib.optional unzipSupport unzip
       );
     in
     [
