From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lib.licenses: caossl rename to asl11
Date: Mon, 01 Sep 2025 19:50:06 +0000
Message-ID: <439307.patch.7e3c021be1d9@nixpkgs.nixlore.dev>
In-Reply-To: <439307@nixpkgs.nixlore.dev>
References: <439307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439307/commits/7e3c021be1d963ce47ac36a7f892b16dc4365f64
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is just the Apache-1.1 license so make use of it and not some random name
---
 lib/licenses.nix                     | 10 +++++-----
 pkgs/by-name/jx/jxplorer/package.nix |  2 +-
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 25a46867b30f..103e52666bfe 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -152,6 +152,11 @@ lib.mapAttrs mkLicense (
       fullName = "Artistic License 2.0";
     };
 
+    asl11 = {
+      spdxId = "Apache-1.1";
+      fullName = "Apache License 1.1";
+    };
+
     asl20 = {
       spdxId = "Apache-2.0";
       fullName = "Apache License 2.0";
@@ -274,11 +279,6 @@ lib.mapAttrs mkLicense (
       redistributable = true;
     };
 
-    caossl = {
-      fullName = "Computer Associates Open Source Licence Version 1.0";
-      url = "http://jxplorer.org/licence.html";
-    };
-
     cal10 = {
       spdxId = "CAL-1.0";
       fullName = "Cryptographic Autonomy License version 1.0 (CAL-1.0)";
diff --git a/pkgs/by-name/jx/jxplorer/package.nix b/pkgs/by-name/jx/jxplorer/package.nix
index eea1c6a6a7de..e0e324fb3ab8 100644
--- a/pkgs/by-name/jx/jxplorer/package.nix
+++ b/pkgs/by-name/jx/jxplorer/package.nix
@@ -51,7 +51,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Java Ldap Browser";
     homepage = "https://sourceforge.net/projects/jxplorer/";
-    license = lib.licenses.caossl;
+    license = lib.licenses.asl11;
     maintainers = with maintainers; [ benwbooth ];
     platforms = platforms.linux;
     mainProgram = "jxplorer";
