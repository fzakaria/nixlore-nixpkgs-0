From: "Henri Menke" <henri@henrimenke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rdiff-backup: add optional dependencies
Date: Wed, 30 Sep 2026 15:48:33 +0000
Message-ID: <568714.patch.2553b5087574@nixpkgs.nixlore.dev>
In-Reply-To: <568714@nixpkgs.nixlore.dev>
References: <568714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568714/commits/2553b50875745f1ec5297e991e1a33dd7496f5f0
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pylibacl and pyxattr are actually important, because without them backups will
lack ACLs and extended attributes.

psutil is a bit less important, but without it rdiff-backup will shell out to
`ps` to record who holds the repository lock.
---
 pkgs/by-name/rd/rdiff-backup/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/rd/rdiff-backup/package.nix b/pkgs/by-name/rd/rdiff-backup/package.nix
index 4094e1a7d4dc..6a0378fabc78 100644
--- a/pkgs/by-name/rd/rdiff-backup/package.nix
+++ b/pkgs/by-name/rd/rdiff-backup/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   python3Packages,
   fetchPypi,
   librsync,
@@ -26,7 +27,16 @@ pypkgs.buildPythonApplication (finalAttrs: {
 
   buildInputs = [ librsync ];
 
-  dependencies = with pypkgs; [ pyyaml ];
+  dependencies =
+    with pypkgs;
+    [
+      psutil
+      pyxattr
+      pyyaml
+    ]
+    ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+      pylibacl
+    ];
 
   # no tests from pypi
   doCheck = false;
