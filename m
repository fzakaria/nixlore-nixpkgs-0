From: =?utf-8?q?=C3=85smund_=C3=98stvold?= <aos@resoptima.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python3Packages.pythonnet: 3.0.5 -> 3.2.1
Date: Thu, 12 Nov 2026 21:38:56 +0000
Message-ID: <587386.patch.7fe6a99e970f@nixpkgs.nixlore.dev>
In-Reply-To: <587386@nixpkgs.nixlore.dev>
References: <587386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587386/commits/7fe6a99e970fe2ccfcc28a69227d902ffb3c522e
X-GitHub-Login: asmundo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

3.0.5 requires clr-loader<0.3.0, which no longer matches clr-loader 0.3.1;
3.2.1 requires clr_loader>=0.3.1,<0.4.0.

Changelog: https://github.com/pythonnet/pythonnet/releases/tag/v3.2.1

- add pyproject-parser and packaging to build-system (required by setup.py)
- drop the pyproject.toml version substitution: upstream reads version.txt
- drop the RunAnalyzers workaround: NonCopyableAnalyzer is no longer
  referenced upstream
- drop the Python.Test.csproj substitution: upstream targets net10.0
- use dependencies instead of propagatedBuildInputs
- regenerate deps.json
- set passthru.skipBulkUpdate, as update-python-libraries can't regenerate
  deps.json

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../python-modules/pythonnet/default.nix      |  37 +++---
 .../python-modules/pythonnet/deps.json        | 114 +++++-------------
 2 files changed, 44 insertions(+), 107 deletions(-)

diff --git a/pkgs/development/python-modules/pythonnet/default.nix b/pkgs/development/python-modules/pythonnet/default.nix
index 8c22e5b767a7..72eaa851927b 100644
--- a/pkgs/development/python-modules/pythonnet/default.nix
+++ b/pkgs/development/python-modules/pythonnet/default.nix
@@ -9,17 +9,19 @@
   dotnet-sdk_10,
   buildDotnetModule,
   clr-loader,
+  packaging,
+  pyproject-parser,
   setuptools,
 }:
 
 let
   pname = "pythonnet";
-  version = "3.0.5";
+  version = "3.2.1";
   src = fetchFromGitHub {
     owner = "pythonnet";
     repo = "pythonnet";
     tag = "v${version}";
-    hash = "sha256-3LBrV/cQrXFKMFE1rCalDsPZ3rOY7RczqXoryMoVi14=";
+    hash = "sha256-hE0dDcbImBPS6/aZlRHkziKBE+REtso3g14Tqs6vucc=";
   };
 
   # This buildDotnetModule is used only to get nuget sources, the actual
@@ -39,32 +41,23 @@ buildPythonPackage {
 
   pyproject = true;
 
+  # Upstream's commented-out CoreCLR hint targets net6.0, which the .NET 10 SDK can't run
   postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail 'dynamic = ["version"]' 'version = "${version}"'
-
-    # .NET SDK 10 uses a newer toolchain that triggers NonCopyableAnalyzer failures
-    # in this release; disable analyzers for the Nix build to keep the package building.
-    substituteInPlace Directory.Build.props \
-      --replace-fail '</PropertyGroup>' $'  <RunAnalyzers>false</RunAnalyzers>\n  </PropertyGroup>'
-
-    # Tests (run with --runtime=coreclr) need a CoreCLR target; net6.0 requires a
-    # runtime that isn't shipped with the .NET 10 SDK, so target net10.0 instead.
-    substituteInPlace src/testing/Python.Test.csproj \
-      --replace-fail 'netstandard2.0;net6.0' 'netstandard2.0;net10.0'
-
     substituteInPlace tests/conftest.py \
       --replace-fail '        # fw = "net6.0"' '        fw = "net10.0"'
   '';
 
   buildInputs = dotnet-build.nugetDeps;
 
-  nativeBuildInputs = [
+  build-system = [
+    packaging
+    pyproject-parser
     setuptools
-    dotnet-sdk_10
   ];
 
-  propagatedBuildInputs = [
+  nativeBuildInputs = [ dotnet-sdk_10 ];
+
+  dependencies = [
     pycparser
     clr-loader
   ];
@@ -79,8 +72,12 @@ buildPythonPackage {
     psutil # needed for memory leak tests
   ];
 
-  # Rerun this when updating to refresh Nuget dependencies
-  passthru.fetch-deps = dotnet-build.fetch-deps;
+  passthru = {
+    # Rerun this when updating to refresh Nuget dependencies
+    inherit (dotnet-build) fetch-deps;
+    # update-python-libraries only bumps version and hash, leaving deps.json stale
+    skipBulkUpdate = true;
+  };
 
   meta = {
     description = ".NET integration for Python";
diff --git a/pkgs/development/python-modules/pythonnet/deps.json b/pkgs/development/python-modules/pythonnet/deps.json
index f5702d026842..8eb9fbe659df 100644
--- a/pkgs/development/python-modules/pythonnet/deps.json
+++ b/pkgs/development/python-modules/pythonnet/deps.json
@@ -6,8 +6,8 @@
   },
   {
     "pname": "Microsoft.Build.Tasks.Git",
-    "version": "1.1.1",
-    "hash": "sha256-PHxHmsCty8Si5dCUQSizeHkJrHa9+j2nRsg6Sz+5Za0="
+    "version": "10.0.404",
+    "hash": "sha256-QyUBQOXYLQGT8SEh3GcV0bp/x//DX8IWuoHQUuN8M7E="
   },
   {
     "pname": "Microsoft.CSharp",
@@ -16,28 +16,23 @@
   },
   {
     "pname": "Microsoft.Net.Compilers.Toolset",
-    "version": "4.0.1",
-    "hash": "sha256-ggMXdMrFuMLk0KapaO/BrrM9YgOcJO3hNU1+WW1b0iI="
+    "version": "5.9.0",
+    "hash": "sha256-sCJ5EDIMWvFNgOwyteGnWcHjzC7BLn2cyIYs+Ca9lVE="
   },
   {
     "pname": "Microsoft.NETCore.Platforms",
     "version": "1.1.0",
     "hash": "sha256-FeM40ktcObQJk4nMYShB61H/E8B7tIKfl9ObJ0IOcCM="
   },
-  {
-    "pname": "Microsoft.NETCore.Targets",
-    "version": "1.1.0",
-    "hash": "sha256-0AqQ2gMS8iNlYkrD+BxtIg7cXMnr9xZHtKAuN4bjfaQ="
-  },
   {
     "pname": "Microsoft.SourceLink.Common",
-    "version": "1.1.1",
-    "hash": "sha256-b4FaNFneDVDbvJVX1iNyhhLTrnxUfnmyypeJr47GbXY="
+    "version": "10.0.404",
+    "hash": "sha256-SXsrV9dfRLgfOoRvHdMRbx1GwGtHIxI1P6vphr187W8="
   },
   {
     "pname": "Microsoft.SourceLink.GitHub",
-    "version": "1.1.1",
-    "hash": "sha256-3hc9ym5ReONp00ruCKio/Ka1gYXo/jDlUHtfK1wZPiU="
+    "version": "10.0.404",
+    "hash": "sha256-0R7FdMQBeCEY6fVqx2y+S3kyaBYXx8qSAYgwMM9U++g="
   },
   {
     "pname": "NETStandard.Library",
@@ -45,93 +40,38 @@
     "hash": "sha256-Prh2RPebz/s8AzHb2sPHg3Jl8s31inv9k+Qxd293ybo="
   },
   {
-    "pname": "NonCopyableAnalyzer",
-    "version": "0.7.0",
-    "hash": "sha256-QLb/z/unodJs7qTtCTwYMp0d8XmPq5usG3O6Ua4ZPss="
-  },
-  {
-    "pname": "runtime.any.System.IO",
-    "version": "4.3.0",
-    "hash": "sha256-vej7ySRhyvM3pYh/ITMdC25ivSd0WLZAaIQbYj/6HVE="
-  },
-  {
-    "pname": "runtime.any.System.Reflection",
-    "version": "4.3.0",
-    "hash": "sha256-ns6f++lSA+bi1xXgmW1JkWFb2NaMD+w+YNTfMvyAiQk="
+    "pname": "System.Buffers",
+    "version": "4.6.1",
+    "hash": "sha256-sARR6R0Bb77Aka0eNh86cBXh2R1AR/fkinRFWypnPXk="
   },
   {
-    "pname": "runtime.any.System.Reflection.Primitives",
-    "version": "4.3.0",
-    "hash": "sha256-LkPXtiDQM3BcdYkAm5uSNOiz3uF4J45qpxn5aBiqNXQ="
+    "pname": "System.IO.Hashing",
+    "version": "10.0.15",
+    "hash": "sha256-B9FK4YPPGjNXMvhtcGb+Gv0EJDycP818rOzBuKlaAJQ="
   },
   {
-    "pname": "runtime.any.System.Runtime",
-    "version": "4.3.0",
-    "hash": "sha256-qwhNXBaJ1DtDkuRacgHwnZmOZ1u9q7N8j0cWOLYOELM="
+    "pname": "System.Memory",
+    "version": "4.6.3",
+    "hash": "sha256-JgeK63WMmumF6L+FH5cwJgYdpqXrSDcgTQwtIgTHKVU="
   },
   {
-    "pname": "runtime.any.System.Text.Encoding",
-    "version": "4.3.0",
-    "hash": "sha256-Q18B9q26MkWZx68exUfQT30+0PGmpFlDgaF0TnaIGCs="
-  },
-  {
-    "pname": "runtime.any.System.Threading.Tasks",
-    "version": "4.3.0",
-    "hash": "sha256-agdOM0NXupfHbKAQzQT8XgbI9B8hVEh+a/2vqeHctg4="
-  },
-  {
-    "pname": "runtime.native.System",
-    "version": "4.3.0",
-    "hash": "sha256-ZBZaodnjvLXATWpXXakFgcy6P+gjhshFXmglrL5xD5Y="
-  },
-  {
-    "pname": "runtime.unix.System.Private.Uri",
-    "version": "4.3.0",
-    "hash": "sha256-c5tXWhE/fYbJVl9rXs0uHh3pTsg44YD1dJvyOA0WoMs="
-  },
-  {
-    "pname": "System.IO",
-    "version": "4.3.0",
-    "hash": "sha256-ruynQHekFP5wPrDiVyhNiRIXeZ/I9NpjK5pU+HPDiRY="
-  },
-  {
-    "pname": "System.Private.Uri",
-    "version": "4.3.0",
-    "hash": "sha256-fVfgcoP4AVN1E5wHZbKBIOPYZ/xBeSIdsNF+bdukIRM="
-  },
-  {
-    "pname": "System.Reflection",
-    "version": "4.3.0",
-    "hash": "sha256-NQSZRpZLvtPWDlvmMIdGxcVuyUnw92ZURo0hXsEshXY="
+    "pname": "System.Numerics.Vectors",
+    "version": "4.6.1",
+    "hash": "sha256-K8UAqG3LAvIDLW2Hf54tbp5KeQgOVyObQZhnnUAx8sc="
   },
   {
     "pname": "System.Reflection.Emit",
-    "version": "4.3.0",
-    "hash": "sha256-5LhkDmhy2FkSxulXR+bsTtMzdU3VyyuZzsxp7/DwyIU="
+    "version": "4.7.0",
+    "hash": "sha256-Fw/CSRD+wajH1MqfKS3Q/sIrUH7GN4K+F+Dx68UPNIg="
   },
   {
     "pname": "System.Reflection.Emit.ILGeneration",
-    "version": "4.3.0",
-    "hash": "sha256-mKRknEHNls4gkRwrEgi39B+vSaAz/Gt3IALtS98xNnA="
-  },
-  {
-    "pname": "System.Reflection.Primitives",
-    "version": "4.3.0",
-    "hash": "sha256-5ogwWB4vlQTl3jjk1xjniG2ozbFIjZTL9ug0usZQuBM="
-  },
-  {
-    "pname": "System.Runtime",
-    "version": "4.3.0",
-    "hash": "sha256-51813WXpBIsuA6fUtE5XaRQjcWdQ2/lmEokJt97u0Rg="
-  },
-  {
-    "pname": "System.Text.Encoding",
-    "version": "4.3.0",
-    "hash": "sha256-GctHVGLZAa/rqkBNhsBGnsiWdKyv6VDubYpGkuOkBLg="
+    "version": "4.7.0",
+    "hash": "sha256-GUnQeGo/DtvZVQpFnESGq7lJcjB30/KnDY7Kd2G/ElE="
   },
   {
-    "pname": "System.Threading.Tasks",
-    "version": "4.3.0",
-    "hash": "sha256-Z5rXfJ1EXp3G32IKZGiZ6koMjRu0n8C1NGrwpdIen4w="
+    "pname": "System.Runtime.CompilerServices.Unsafe",
+    "version": "6.1.2",
+    "hash": "sha256-X2p/U680Zfkr622oc+vg5JYgbDEzE7mLre5DVaayWTc="
   }
 ]
