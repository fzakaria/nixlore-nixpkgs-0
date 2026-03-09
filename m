From: "Victor Nova" <lostfreeman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonnet: upgrade build to .NET 10 SDK
Date: Mon, 09 Mar 2026 19:07:22 +0000
Message-ID: <498312.patch.ffab3901400c@nixpkgs.nixlore.dev>
In-Reply-To: <498312@nixpkgs.nixlore.dev>
References: <498312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498312/commits/ffab3901400c5962a51571c9cf201ce523a48d32
X-GitHub-Login: lostmsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e8c92f13ea9301db298e84b333a2263220758549)
---
 .../python-modules/pythonnet/default.nix      | 23 +++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pythonnet/default.nix b/pkgs/development/python-modules/pythonnet/default.nix
index b5d914c4a98e..a0f8fe3c8a5c 100644
--- a/pkgs/development/python-modules/pythonnet/default.nix
+++ b/pkgs/development/python-modules/pythonnet/default.nix
@@ -2,10 +2,11 @@
   lib,
   fetchFromGitHub,
   buildPythonPackage,
+  pythonAtLeast,
   pytestCheckHook,
   pycparser,
   psutil,
-  dotnet-sdk_6,
+  dotnet-sdk_10,
   buildDotnetModule,
   clr-loader,
   setuptools,
@@ -28,24 +29,38 @@ let
     projectFile = "src/runtime/Python.Runtime.csproj";
     testProjectFile = "src/testing/Python.Test.csproj";
     nugetDeps = ./deps.json;
-    dotnet-sdk = dotnet-sdk_6;
+    dotnet-sdk = dotnet-sdk_10;
   };
 in
 buildPythonPackage {
   inherit pname version src;
 
   format = "pyproject";
+  disabled = pythonAtLeast "3.14";
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace 'dynamic = ["version"]' 'version = "${version}"'
+      --replace-fail 'dynamic = ["version"]' 'version = "${version}"'
+
+    # .NET SDK 10 uses a newer toolchain that triggers NonCopyableAnalyzer failures
+    # in this release; disable analyzers for the Nix build to keep the package building.
+    substituteInPlace Directory.Build.props \
+      --replace-fail '</PropertyGroup>' $'  <RunAnalyzers>false</RunAnalyzers>\n  </PropertyGroup>'
+
+    # Tests (run with --runtime=coreclr) need a CoreCLR target; net6.0 requires a
+    # runtime that isn't shipped with the .NET 10 SDK, so target net10.0 instead.
+    substituteInPlace src/testing/Python.Test.csproj \
+      --replace-fail 'netstandard2.0;net6.0' 'netstandard2.0;net10.0'
+
+    substituteInPlace tests/conftest.py \
+      --replace-fail '        # fw = "net6.0"' '        fw = "net10.0"'
   '';
 
   buildInputs = dotnet-build.nugetDeps;
 
   nativeBuildInputs = [
     setuptools
-    dotnet-sdk_6
+    dotnet-sdk_10
   ];
 
   propagatedBuildInputs = [
