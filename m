From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.clr-loader: 0.2.7.post0 -> 0.2.10, unbreak
Date: Fri, 13 Feb 2026 20:34:32 +0000
Message-ID: <490215.patch.26266250f626@nixpkgs.nixlore.dev>
In-Reply-To: <490215@nixpkgs.nixlore.dev>
References: <490215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490215/commits/26266250f62684e2f2177d4a79793629c7f0d2db
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Update from 0.2.7.post0 to 0.2.10
- Remove dotnet-8-upgrade.patch (upstream now targets net8.0)
- Remove netfx_loader from build (Windows-only .NET Framework project)
- Move sdk packages to nativeBuildInputs to prevent propagation conflicts
- Disable test_coreclr_properties (Python 3.13 pickling bug)
- Remove broken = true
- Regenerate deps.json
---
 .../python-modules/clr-loader/default.nix     | 25 +++---
 .../python-modules/clr-loader/deps.json       | 85 +++++++++++++++++--
 .../clr-loader/dotnet-8-upgrade.patch         | 31 -------
 3 files changed, 92 insertions(+), 49 deletions(-)
 delete mode 100644 pkgs/development/python-modules/clr-loader/dotnet-8-upgrade.patch

diff --git a/pkgs/development/python-modules/clr-loader/default.nix b/pkgs/development/python-modules/clr-loader/default.nix
index 6362095e170c..d3fb28c65a2d 100644
--- a/pkgs/development/python-modules/clr-loader/default.nix
+++ b/pkgs/development/python-modules/clr-loader/default.nix
@@ -13,17 +13,21 @@
 
 let
   pname = "clr-loader";
-  version = "0.2.7.post0";
+  version = "0.2.10";
   src = fetchPypi {
     pname = "clr_loader";
     inherit version;
-    hash = "sha256-t6iz+PuxvLu2OC2IfiHRdC1PELXqIJ5K2VVo/pfhx8Y=";
+    hash = "sha256-gfEUr7xQBbr8Xv5a8TQdQA4iE34nWwQqiXnz/rn8lEY=";
   };
-  patches = [ ./dotnet-8-upgrade.patch ];
   # This stops msbuild from picking up $version from the environment
   postPatch = ''
     echo '<Project><PropertyGroup><Version/></PropertyGroup></Project>' > \
       Directory.Build.props
+
+    # The netfx_loader builds Windows-only .NET Framework DLLs (net472)
+    # which are not needed on Linux
+    substituteInPlace setup.py \
+      --replace-fail 'dotnet_libs = [' 'dotnet_libs = []; _dotnet_libs = ['
   '';
 
   # This buildDotnetModule is used only to get nuget sources, the actual
@@ -33,11 +37,9 @@ let
       pname
       version
       src
-      patches
       postPatch
       ;
     projectFile = [
-      "netfx_loader/ClrLoader.csproj"
       "example/example.csproj"
     ];
     nugetDeps = ./deps.json;
@@ -49,20 +51,20 @@ buildPythonPackage {
     pname
     version
     src
-    patches
     postPatch
     ;
 
   pyproject = true;
 
-  buildInputs = dotnetCorePackages.sdk_8_0.packages ++ dotnet-build.nugetDeps;
+  buildInputs = dotnet-build.nugetDeps;
 
   nativeBuildInputs = [
     setuptools
     setuptools-scm
     wheel
     dotnetCorePackages.sdk_8_0
-  ];
+  ]
+  ++ dotnetCorePackages.sdk_8_0.packages;
 
   propagatedBuildInputs = [ cffi ];
 
@@ -74,14 +76,12 @@ buildPythonPackage {
     "test_mono_debug"
     "test_mono_signal_chaining"
     "test_mono_set_dir"
+    # Pickling error with Python 3.13 multiprocessing
+    "test_coreclr_properties"
   ];
 
   # Perform dotnet restore based on the nuget-source
   preConfigure = ''
-    dotnet restore "netfx_loader/ClrLoader.csproj" \
-      -p:ContinuousIntegrationBuild=true \
-      -p:Deterministic=true
-
     dotnet restore "example/example.csproj" \
       -p:ContinuousIntegrationBuild=true \
       -p:Deterministic=true
@@ -94,6 +94,5 @@ buildPythonPackage {
     homepage = "https://pythonnet.github.io/clr-loader/";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ mdarocha ];
-    broken = true;
   };
 }
diff --git a/pkgs/development/python-modules/clr-loader/deps.json b/pkgs/development/python-modules/clr-loader/deps.json
index f787d633257a..c7271196bfbe 100644
--- a/pkgs/development/python-modules/clr-loader/deps.json
+++ b/pkgs/development/python-modules/clr-loader/deps.json
@@ -1,4 +1,74 @@
 [
+  {
+    "pname": "Microsoft.AspNetCore.App.Ref",
+    "version": "8.0.23",
+    "hash": "sha256-MhWoomc6BwUta7PxbnGC3Fno+GQx3aUEtg/LBDAEi38="
+  },
+  {
+    "pname": "Microsoft.AspNetCore.App.Runtime.linux-arm64",
+    "version": "8.0.23",
+    "hash": "sha256-tG2pcAzeiDBouBrMVaYrCD2M2jCXJ4wk2sNOF2KQILk="
+  },
+  {
+    "pname": "Microsoft.AspNetCore.App.Runtime.linux-x64",
+    "version": "8.0.23",
+    "hash": "sha256-PGtAymoWt5+PBLjt+krej6KruhWy+D+dUE4PgVZSx88="
+  },
+  {
+    "pname": "Microsoft.AspNetCore.App.Runtime.osx-arm64",
+    "version": "8.0.23",
+    "hash": "sha256-fZQKWvYkS/fXUK8BIWD4dSOo1jltO0fDSy0TT+U3H9c="
+  },
+  {
+    "pname": "Microsoft.AspNetCore.App.Runtime.osx-x64",
+    "version": "8.0.23",
+    "hash": "sha256-HsEhlsBgaDkIDgVz3oPkFe3dRcYFqrHEnikKaTqqWpo="
+  },
+  {
+    "pname": "Microsoft.NETCore.App.Host.linux-arm64",
+    "version": "8.0.23",
+    "hash": "sha256-C7fkJ6CSrORo8ST27oN1bvApyFD/3P5G40LEJHan8dQ="
+  },
+  {
+    "pname": "Microsoft.NETCore.App.Host.linux-x64",
+    "version": "8.0.23",
+    "hash": "sha256-QSyUAyYwlDbFdWXKMD+Gm+2gkwjEZu+JyxpTIuIHl5w="
+  },
+  {
+    "pname": "Microsoft.NETCore.App.Host.osx-arm64",
+    "version": "8.0.23",
+    "hash": "sha256-7ztl28l8zPNREGKvR9IcrVDm13/Fi2xSqD8fjxE6yLM="
+  },
+  {
+    "pname": "Microsoft.NETCore.App.Host.osx-x64",
+    "version": "8.0.23",
+    "hash": "sha256-/eDywkBIggw2lt65yf1HFs8wSc1IgrTpEg/aKIz1y7g="
+  },
+  {
+    "pname": "Microsoft.NETCore.App.Ref",
+    "version": "8.0.23",
+    "hash": "sha256-Vevn8gsO4gCnGo0ns6B7i0MedAnEq3nBgnqx/E7aI44="
+  },
+  {
+    "pname": "Microsoft.NETCore.App.Runtime.linux-arm64",
+    "version": "8.0.23",
+    "hash": "sha256-DyEbaM692s4YBvufr3ebhFH9j2miUAisTIXT5E3fCYg="
+  },
+  {
+    "pname": "Microsoft.NETCore.App.Runtime.linux-x64",
+    "version": "8.0.23",
+    "hash": "sha256-s5iFeWfR2RebcBVPJcxxs2ceDdyol6ut2+g2kRCGIJs="
+  },
+  {
+    "pname": "Microsoft.NETCore.App.Runtime.osx-arm64",
+    "version": "8.0.23",
+    "hash": "sha256-IN/OdsXuwiuJG7gu/Gh7nVoL8rgUyMlK+LOkrHoyo+s="
+  },
+  {
+    "pname": "Microsoft.NETCore.App.Runtime.osx-x64",
+    "version": "8.0.23",
+    "hash": "sha256-86dZZBxKLtaQH17UBBIu1nO8CNfxT64ZBL+HRf1kd4A="
+  },
   {
     "pname": "Microsoft.NETCore.Platforms",
     "version": "1.1.0",
@@ -9,15 +79,20 @@
     "version": "1.0.0",
     "hash": "sha256-6faPQ4jaFY3OGGVk3lZKW+DEZaIOBZ/wHqbiDTsRR1k="
   },
+  {
+    "pname": "Microsoft.NETFramework.ReferenceAssemblies",
+    "version": "1.0.3",
+    "hash": "sha256-FBoJP5DHZF0QHM0xLm9yd4HJZVQOuSpSKA+VQRpphEE="
+  },
   {
     "pname": "Microsoft.NETFramework.ReferenceAssemblies.net461",
     "version": "1.0.0",
     "hash": "sha256-oS7sUMzKBkLmhggqbI6eBqb1OPAipH0TDTaDaBixcwM="
   },
   {
-    "pname": "Microsoft.NETFramework.ReferenceAssemblies.net47",
-    "version": "1.0.0",
-    "hash": "sha256-Jh40dua+AQpSUGTOCQG493sJzbfqH+yIgyoA6+A1ZQM="
+    "pname": "Microsoft.NETFramework.ReferenceAssemblies.net472",
+    "version": "1.0.3",
+    "hash": "sha256-/6ClVwo5+RE5kWTQWB/93vmbXj37ql8iDlziKWm89Xw="
   },
   {
     "pname": "NETStandard.Library",
@@ -26,7 +101,7 @@
   },
   {
     "pname": "NXPorts",
-    "version": "1.0.0",
-    "hash": "sha256-kpqQDljgsCBRDqbuJkgwClG3dkgjrBAhtXoPZlJR+ws="
+    "version": "1.1.0",
+    "hash": "sha256-etygV3Z2OnkrErt/1WVMHCGuvO00YtxxfFmp0W7x6is="
   }
 ]
diff --git a/pkgs/development/python-modules/clr-loader/dotnet-8-upgrade.patch b/pkgs/development/python-modules/clr-loader/dotnet-8-upgrade.patch
deleted file mode 100644
index d261dfc9e3cc..000000000000
--- a/pkgs/development/python-modules/clr-loader/dotnet-8-upgrade.patch
+++ /dev/null
@@ -1,31 +0,0 @@
-diff --git a/example/example.csproj b/example/example.csproj
-index fd6d566..ed76d15 100644
---- a/example/example.csproj
-+++ b/example/example.csproj
-@@ -1,6 +1,6 @@
- ﻿<Project Sdk="Microsoft.NET.Sdk">
-   <PropertyGroup>
--    <TargetFrameworks>net60;netstandard20</TargetFrameworks>
-+    <TargetFrameworks>net8.0;netstandard2.0</TargetFrameworks>
-     <GenerateRuntimeConfigurationFiles>true</GenerateRuntimeConfigurationFiles>
-   </PropertyGroup>
-   <ItemGroup>
-diff --git a/tests/test_common.py b/tests/test_common.py
-index 8a9e36d..8370024 100644
---- a/tests/test_common.py
-+++ b/tests/test_common.py
-@@ -8,12 +8,12 @@ from pathlib import Path
- 
- @pytest.fixture(scope="session")
- def example_netstandard(tmpdir_factory):
--    return build_example(tmpdir_factory, "netstandard20")
-+    return build_example(tmpdir_factory, "netstandard2.0")
- 
- 
- @pytest.fixture(scope="session")
- def example_netcore(tmpdir_factory):
--    return build_example(tmpdir_factory, "net60")
-+    return build_example(tmpdir_factory, "net8.0")
- 
- 
- def build_example(tmpdir_factory, framework):
