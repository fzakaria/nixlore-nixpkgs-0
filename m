From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.xarray: add pytest-xdist to speed up tests by 2x
Date: Tue, 23 Jun 2026 09:02:36 +0000
Message-ID: <534526.patch.0515e4e0f144@nixpkgs.nixlore.dev>
In-Reply-To: <534526@nixpkgs.nixlore.dev>
References: <534526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534526/commits/0515e4e0f144f593b3a9150d009dc1ad5c39c184
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xarray/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/xarray/default.nix b/pkgs/development/python-modules/xarray/default.nix
index 6bc6e731ce2b..b0e9e537cd56 100644
--- a/pkgs/development/python-modules/xarray/default.nix
+++ b/pkgs/development/python-modules/xarray/default.nix
@@ -7,7 +7,7 @@
   setuptools,
   setuptools-scm,
 
-  # dependenices
+  # dependencies
   numpy,
   packaging,
   pandas,
@@ -32,6 +32,7 @@
 
   # tests
   pytest-asyncio,
+  pytest-xdist,
   pytestCheckHook,
   h5py,
 }:
@@ -98,8 +99,14 @@ buildPythonPackage (finalAttrs: {
       accel ++ io ++ etc ++ parallel ++ viz;
   };
 
+  preCheck = ''
+    # tests become flaky with to many cores
+    export NIX_BUILD_CORES=$((NIX_BUILD_CORES > 8 ? 8 : NIX_BUILD_CORES))
+  '';
+
   nativeCheckInputs = [
     pytest-asyncio
+    pytest-xdist
     pytestCheckHook
   ]
   # Besides scipy, these are not strictly needed for the tests, but adding all
