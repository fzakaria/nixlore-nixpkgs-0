From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.pysilero-vad: 3.2.0 -> 3.3.0
Date: Tue, 10 Feb 2026 01:03:48 +0000
Message-ID: <488912.patch.9e7d1ba242ec@nixpkgs.nixlore.dev>
In-Reply-To: <488912@nixpkgs.nixlore.dev>
References: <488912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488912/commits/9e7d1ba242ecc9ff4155bb02d75c8324e87d9ac8
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rhasspy/pysilero-vad/blob/v3.3.0/CHANGELOG.md
---
 .../python-modules/pysilero-vad/default.nix      | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pysilero-vad/default.nix b/pkgs/development/python-modules/pysilero-vad/default.nix
index a9d09932ebef..392d72c8082c 100644
--- a/pkgs/development/python-modules/pysilero-vad/default.nix
+++ b/pkgs/development/python-modules/pysilero-vad/default.nix
@@ -5,7 +5,9 @@
   stdenv,
 
   # build-system
-  setuptools,
+  cmake,
+  ninja,
+  scikit-build-core,
 
   # tests
   pytestCheckHook,
@@ -13,17 +15,23 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pysilero-vad";
-  version = "3.2.0";
+  version = "3.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rhasspy";
     repo = "pysilero-vad";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cqjuU5JtsL+Fp3m3uzz8flrJEyn+JDUMWsXU0Ioh87U=";
+    hash = "sha256-S0PDtooVmy09i2fE40ZhaPIKfOTqXQS/rs7dwtm0+pQ=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [
+    cmake
+    ninja
+    scikit-build-core
+  ];
+
+  dontUseCmakeConfigure = true;
 
   nativeCheckInputs = [ pytestCheckHook ];
 
