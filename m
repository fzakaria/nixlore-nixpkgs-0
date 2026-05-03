From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] present: override Python package set rather than one package
Date: Sun, 03 May 2026 18:26:43 +0000
Message-ID: <516183.patch.1c96faed4fc8@nixpkgs.nixlore.dev>
In-Reply-To: <516183@nixpkgs.nixlore.dev>
References: <516183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516183/commits/1c96faed4fc866c0eb2307eb95cff6c15aa6e54d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/present/package.nix | 28 ++++++++++++++++------------
 1 file changed, 16 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/pr/present/package.nix b/pkgs/by-name/pr/present/package.nix
index 1e1e2579f56b..b5157e44827a 100644
--- a/pkgs/by-name/pr/present/package.nix
+++ b/pkgs/by-name/pr/present/package.nix
@@ -6,16 +6,20 @@
 
 let
   # https://github.com/NixOS/nixpkgs/issues/348788
-  mistune_2 = python3Packages.mistune.overridePythonAttrs (oldAttrs: rec {
-    version = "2.0.5";
-    src = fetchPypi {
-      inherit (oldAttrs) pname;
-      inherit version;
-      hash = "sha256-AkYRPLJJLbh1xr5Wl0p8iTMzvybNkokchfYxUc7gnTQ=";
-    };
-  });
+  pythonPackages = python3Packages.overrideScope (
+    self: super: {
+      mistune = super.mistune.overridePythonAttrs (oldAttrs: rec {
+        version = "2.0.5";
+        src = fetchPypi {
+          inherit (oldAttrs) pname;
+          inherit version;
+          hash = "sha256-AkYRPLJJLbh1xr5Wl0p8iTMzvybNkokchfYxUc7gnTQ=";
+        };
+      });
+    }
+  );
 in
-python3Packages.buildPythonPackage rec {
+pythonPackages.buildPythonPackage rec {
   pname = "present";
   version = "0.6.0";
   pyproject = true;
@@ -25,14 +29,14 @@ python3Packages.buildPythonPackage rec {
     hash = "sha256-l9W5L4LD9qRo3rLBkgd2I/aDaj+ucib5UYg+X4RYg6c=";
   };
 
-  build-system = with python3Packages; [ setuptools ];
+  build-system = with pythonPackages; [ setuptools ];
 
-  dependencies = with python3Packages; [
+  dependencies = with pythonPackages; [
     click
     pyyaml
     pyfiglet
     asciimatics
-    mistune_2
+    mistune
   ];
 
   pythonImportsCheck = [ "present" ];
