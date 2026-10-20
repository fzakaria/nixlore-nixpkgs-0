From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "python3Packages.reno: use setuptools_80"
Date: Tue, 20 Oct 2026 22:08:34 +0000
Message-ID: <576566.patch.60c7665be27b@nixpkgs.nixlore.dev>
In-Reply-To: <576566@nixpkgs.nixlore.dev>
References: <576566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576566/commits/60c7665be27b5bb3cf1e2214869392f18a10a032
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit bfc24198158b0508134ac713741321226c5c59c4.
---
 pkgs/development/python-modules/reno/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/reno/default.nix b/pkgs/development/python-modules/reno/default.nix
index d48bc50bce67..2ee12e77fdb9 100644
--- a/pkgs/development/python-modules/reno/default.nix
+++ b/pkgs/development/python-modules/reno/default.nix
@@ -8,7 +8,7 @@
   gnupg,
   pbr,
   pyyaml,
-  setuptools_80,
+  setuptools,
   sphinx,
   stestr,
   testtools,
@@ -29,13 +29,15 @@ buildPythonPackage (finalAttrs: {
 
   env.PBR_VERSION = finalAttrs.version;
 
-  build-system = [ setuptools_80 ];
+  build-system = [
+    setuptools
+  ];
 
   dependencies = [
     dulwich
     pbr
     pyyaml
-    setuptools_80
+    setuptools
   ];
 
   nativeCheckInputs = [
