From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] etesync-dav: use peewee_3
Date: Sat, 14 Nov 2026 21:06:00 +0000
Message-ID: <588347.patch.fcd0d7544baf@nixpkgs.nixlore.dev>
In-Reply-To: <588347@nixpkgs.nixlore.dev>
References: <588347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588347/commits/fcd0d7544baf6b21bd3f6b013bd511282d49c77d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/etesync-dav/package.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/et/etesync-dav/package.nix b/pkgs/by-name/et/etesync-dav/package.nix
index 8d02f6f709b4..980b8fa8cb2f 100644
--- a/pkgs/by-name/et/etesync-dav/package.nix
+++ b/pkgs/by-name/et/etesync-dav/package.nix
@@ -6,7 +6,15 @@
   fetchFromGitHub,
   radicale,
 }:
-python3Packages.buildPythonApplication (finalAttrs: {
+
+let
+  pythonPackages = python3Packages.overrideScope (
+    final: prev: {
+      peewee = final.peewee_3;
+    }
+  );
+in
+pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "etesync-dav";
   version = "0.35.1";
   pyproject = true;
@@ -23,12 +31,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
     ./radicale-3-6-compat.patch
   ];
 
-  build-system = with python3Packages; [ setuptools ];
+  build-system = with pythonPackages; [ setuptools ];
 
   pythonRelaxDeps = [ "radicale" ];
 
   dependencies =
-    with python3Packages;
+    with pythonPackages;
     [
       appdirs
       etebase
@@ -36,7 +44,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       flask
       flask-wtf
       msgpack
-      (python3Packages.toPythonModule (radicale.override { python3 = python; }))
+      (toPythonModule (radicale.override { python3 = python; }))
       requests
     ]
     ++ requests.optional-dependencies.socks;
