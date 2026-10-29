From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python3Packages.python-discovery: Add cacert to the checks
Date: Thu, 29 Oct 2026 23:24:48 +0000
Message-ID: <580722.patch.866666c2759f@nixpkgs.nixlore.dev>
In-Reply-To: <580722@nixpkgs.nixlore.dev>
References: <580722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580722/commits/866666c2759fff4fa8f336d7d72b9819ce589f70
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix tests: ensurepip provided pip now only runs with cacert present
---
 pkgs/development/python-modules/python-discovery/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/python-discovery/default.nix b/pkgs/development/python-modules/python-discovery/default.nix
index 90785cba3442..72b90bac29f1 100644
--- a/pkgs/development/python-modules/python-discovery/default.nix
+++ b/pkgs/development/python-modules/python-discovery/default.nix
@@ -12,6 +12,7 @@
   platformdirs,
 
   # tests
+  cacert,
   pytest-mock,
   pytestCheckHook,
 }:
@@ -42,6 +43,7 @@ buildPythonPackage (finalAttrs: {
   pythonImportsCheck = [ "python_discovery" ];
 
   nativeCheckInputs = [
+    cacert
     pytest-mock
     pytestCheckHook
   ];
