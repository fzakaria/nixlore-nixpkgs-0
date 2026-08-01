From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.checksumdir: add versionCheckHook
Date: Sat, 01 Aug 2026 12:34:00 +0000
Message-ID: <548074.patch.8c173b31ddd2@nixpkgs.nixlore.dev>
In-Reply-To: <548074@nixpkgs.nixlore.dev>
References: <548074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548074/commits/8c173b31ddd276c463bf76c490cba22d8c60022d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/checksumdir/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/checksumdir/default.nix b/pkgs/development/python-modules/checksumdir/default.nix
index 2d58e12fdf4d..d648dc07d257 100644
--- a/pkgs/development/python-modules/checksumdir/default.nix
+++ b/pkgs/development/python-modules/checksumdir/default.nix
@@ -5,6 +5,9 @@
 
   # build-system
   poetry-core,
+
+  # tests
+  versionCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -30,9 +33,13 @@ buildPythonPackage (finalAttrs: {
     poetry-core
   ];
 
-  doCheck = false; # Package does not contain tests
   pythonImportsCheck = [ "checksumdir" ];
 
+  # No python tests
+  nativeCheckInputs = [
+    versionCheckHook
+  ];
+
   meta = {
     description = "Simple package to compute a single deterministic hash of the file contents of a directory";
     homepage = "https://github.com/to-mc/checksumdir";
