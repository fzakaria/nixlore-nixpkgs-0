From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] python3Packages.nvidia-cutlass-dsl: fix import error
Date: Sat, 10 Oct 2026 18:38:17 +0000
Message-ID: <572573.patch.1b5baf1b500c@nixpkgs.nixlore.dev>
In-Reply-To: <572573@nixpkgs.nixlore.dev>
References: <572573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572573/commits/1b5baf1b500c8c201f2865947056d40d1c2223e7
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
