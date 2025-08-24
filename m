From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bitsandbytes: 0.46.1 -> 0.47.0
Date: Sun, 24 Aug 2025 22:34:25 +0000
Message-ID: <436594.patch.dd9401368527@nixpkgs.nixlore.dev>
In-Reply-To: <436594@nixpkgs.nixlore.dev>
References: <436594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436594/commits/dd94013685279f44ad1024cea68ab21c1f84da5e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bitsandbytes-foundation/bitsandbytes/compare/0.46.1...0.47.0

Changelog: https://github.com/bitsandbytes-foundation/bitsandbytes/releases/tag/0.47.0
---
 .../python-modules/bitsandbytes/default.nix            | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bitsandbytes/default.nix b/pkgs/development/python-modules/bitsandbytes/default.nix
index 6dd1b0bd30a5..a70ed26e6137 100644
--- a/pkgs/development/python-modules/bitsandbytes/default.nix
+++ b/pkgs/development/python-modules/bitsandbytes/default.nix
@@ -5,13 +5,18 @@
   buildPythonPackage,
   fetchFromGitHub,
   cmake,
+
+  # build-system
+  scikit-build-core,
   setuptools,
+
+  # dependencies
   scipy,
 }:
 
 let
   pname = "bitsandbytes";
-  version = "0.46.1";
+  version = "0.47.0";
 
   inherit (torch) cudaPackages cudaSupport;
   inherit (cudaPackages) cudaMajorMinorVersion;
@@ -57,7 +62,7 @@ buildPythonPackage {
     owner = "bitsandbytes-foundation";
     repo = "bitsandbytes";
     tag = version;
-    hash = "sha256-CAGKp8aFp1GjJ1uR+O1Ptxr8wfz1zECCEWhWMYs3zEQ=";
+    hash = "sha256-iUAeiNbPa3Q5jJ4lK2G0WvTKuipb0zO1mNe+wcRdnqs=";
   };
 
   # By default, which library is loaded depends on the result of `torch.cuda.is_available()`.
@@ -82,6 +87,7 @@ buildPythonPackage {
   ];
 
   build-system = [
+    scikit-build-core
     setuptools
   ];
 
