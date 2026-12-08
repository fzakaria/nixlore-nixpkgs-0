From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] python3Packages.nvidia-cutlass-dsl: fix import error
Date: Tue, 08 Dec 2026 12:11:28 +0000
Message-ID: <599214.patch.378ee2c671c1@nixpkgs.nixlore.dev>
In-Reply-To: <599214@nixpkgs.nixlore.dev>
References: <599214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599214/commits/378ee2c671c1b813d48d121f94c730aae70aa516
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208121128.y5q7u4z7hAhwhPz48Vab2NN-nOBHkjo5H8bI3tCy_d8@z>

Assisted-by: Deepseek V4.1 Flash (Pi)
---
 .../python-modules/nvidia-cutlass-dsl/default.nix         | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/nvidia-cutlass-dsl/default.nix b/pkgs/development/python-modules/nvidia-cutlass-dsl/default.nix
index 256c23828cb4..4158a2aaef5f 100644
--- a/pkgs/development/python-modules/nvidia-cutlass-dsl/default.nix
+++ b/pkgs/development/python-modules/nvidia-cutlass-dsl/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  python,
 
   # dependencies
   nvidia-cutlass-dsl-libs-base,
@@ -32,6 +33,13 @@ buildPythonPackage (finalAttrs: {
     nvidia-cutlass-dsl-libs-base
   ];
 
+  # Fix `ModuleNotFoundError: No module named 'nvidia_cutlass_dsl'` when
+  # importing. It is not needed in Nixpkgs since nvidia-cutlass-dsl-libs-base
+  # handles the import and path changes itself.
+  postInstall = ''
+    rm "$out/${python.sitePackages}/nvidia_cutlass_dsl_packages.pth"
+  '';
+
   pythonImportsCheck = [ "cutlass" ];
 
   # No tests in the Pypi archive
