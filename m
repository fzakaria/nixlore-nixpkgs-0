From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] dtrx: extract `archivers` to toplevel
Date: Mon, 08 Jun 2026 01:58:16 +0000
Message-ID: <529351.patch.09f6b1b74e01@nixpkgs.nixlore.dev>
In-Reply-To: <529351@nixpkgs.nixlore.dev>
References: <529351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529351/commits/09f6b1b74e01349f3b8f5ad00724a52b6a2fcc4f
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dt/dtrx/package.nix | 46 +++++++++++++++-----------------
 1 file changed, 21 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/dt/dtrx/package.nix b/pkgs/by-name/dt/dtrx/package.nix
index a5417141e99a..d0e2c1e10f1d 100644
--- a/pkgs/by-name/dt/dtrx/package.nix
+++ b/pkgs/by-name/dt/dtrx/package.nix
@@ -20,7 +20,24 @@
   unrarSupport ? false,
   unzipSupport ? false,
 }:
-
+let
+  archivers = [
+    binutils
+    bzip2
+    cabextract
+    cpio
+    gnutar
+    gzip
+    lhasa
+    lzip
+    p7zip
+    rpm
+    unshield
+    xz
+  ]
+  ++ lib.optional unrarSupport unrar
+  ++ lib.optional unzipSupport unzip;
+in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "dtrx";
   version = "8.7.1";
@@ -33,30 +50,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
     sha256 = "sha256-FNSFEGIK0vDNlvqc8BKDCB/0hoxrITfeh59JcyzX3jY=";
   };
 
-  makeWrapperArgs =
-    let
-      archivers = lib.makeBinPath (
-        [
-          binutils
-          bzip2
-          cabextract
-          cpio
-          gnutar
-          gzip
-          lhasa
-          lzip
-          p7zip
-          rpm
-          unshield
-          xz
-        ]
-        ++ lib.optional unrarSupport unrar
-        ++ lib.optional unzipSupport unzip
-      );
-    in
-    [
-      ''--prefix PATH : "${archivers}"''
-    ];
+  makeWrapperArgs = [
+    ''--prefix PATH : "${lib.makeBinPath archivers}"''
+  ];
 
   build-system = with python3Packages; [
     setuptools
