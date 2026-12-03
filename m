From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] openafs: Add passthru.tests
Date: Thu, 03 Dec 2026 21:05:36 +0000
Message-ID: <597211.patch.ee8baa6a7a83@nixpkgs.nixlore.dev>
In-Reply-To: <597211@nixpkgs.nixlore.dev>
References: <597211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597211/commits/ee8baa6a7a83412e33e2987bcc0c417e3adb4a29
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
---
 pkgs/by-name/op/openafs/module.nix  | 3 +++
 pkgs/by-name/op/openafs/package.nix | 3 +++
 2 files changed, 6 insertions(+)

diff --git a/pkgs/by-name/op/openafs/module.nix b/pkgs/by-name/op/openafs/module.nix
index 3b761791c7f4..8a7bd25d22a7 100644
--- a/pkgs/by-name/op/openafs/module.nix
+++ b/pkgs/by-name/op/openafs/module.nix
@@ -11,6 +11,7 @@
   perl,
   libtool_2,
   libkrb5,
+  nixosTests,
 }:
 
 let
@@ -62,6 +63,8 @@ stdenv.mkDerivation {
     xz -f ${modDestDir}/libafs.ko
   '';
 
+  passthru.tests = { inherit (nixosTests) openafs; };
+
   meta = {
     description = "Open AFS client kernel module";
     homepage = "https://www.openafs.org";
diff --git a/pkgs/by-name/op/openafs/package.nix b/pkgs/by-name/op/openafs/package.nix
index d056fd12e559..9280dd17cfce 100644
--- a/pkgs/by-name/op/openafs/package.nix
+++ b/pkgs/by-name/op/openafs/package.nix
@@ -15,6 +15,7 @@
   docbook_xsl,
   docbook_xml_dtd_43,
   libtool_2,
+  nixosTests,
   withDevdoc ? false,
   doxygen,
   dblatex, # Extra developer documentation
@@ -134,6 +135,8 @@ stdenv.mkDerivation {
 
   passthru.cellservdb = callPackage ./cellservdb.nix { };
 
+  passthru.tests = { inherit (nixosTests) openafs; };
+
   meta = {
     outputsToInstall = [
       "out"
