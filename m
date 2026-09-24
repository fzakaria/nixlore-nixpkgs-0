From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] grayjay: unvendor CEF, fix aarch64-linux
Date: Thu, 24 Sep 2026 18:56:00 +0000
Message-ID: <566601.patch.935bb8180f35@nixpkgs.nixlore.dev>
In-Reply-To: <566601@nixpkgs.nixlore.dev>
References: <566601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566601/commits/935bb8180f35c3bd2d82e14b0670967fc4d2929f
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../grayjay/0001-justcef-prebuilt-dir.patch   | 44 +++++++++++++++++++
 pkgs/by-name/gr/grayjay/package.nix           | 25 ++++++-----
 2 files changed, 57 insertions(+), 12 deletions(-)
 create mode 100644 pkgs/by-name/gr/grayjay/0001-justcef-prebuilt-dir.patch

diff --git a/pkgs/by-name/gr/grayjay/0001-justcef-prebuilt-dir.patch b/pkgs/by-name/gr/grayjay/0001-justcef-prebuilt-dir.patch
new file mode 100644
index 000000000000..9385e20eaea9
--- /dev/null
+++ b/pkgs/by-name/gr/grayjay/0001-justcef-prebuilt-dir.patch
@@ -0,0 +1,44 @@
+diff --git a/JustCef/JustCef.csproj b/JustCef/JustCef.csproj
+--- a/JustCef/JustCef.csproj
++++ b/JustCef/JustCef.csproj
+@@ -53,27 +53,31 @@
+           BeforeTargets="AssignTargetPaths;GetCopyToOutputDirectoryItems;ComputeFilesToPublish"
+           Condition="'$(DesignTimeBuild)' != 'true'">
+
+-    <Error Condition="'$(JustCefRid)' == ''"
++    <Error Condition="'$(JustCefPrebuiltDir)' == '' and '$(JustCefRid)' == ''"
+            Text="JustCef: Could not infer an effective RID. Set -r or set RuntimeIdentifier." />
+
+-    <Error Condition="'$(JustCefArchiveName)' == ''"
++    <Error Condition="'$(JustCefPrebuiltDir)' == '' and '$(JustCefArchiveName)' == ''"
+            Text="JustCef: No archive mapping for RID '$(JustCefRid)'. Set JustCefArchiveOverride or add a mapping." />
+
+-    <MakeDir Directories="$(JustCefCacheDir);$(JustCefExtractDir)" />
++    <PropertyGroup Condition="'$(JustCefPrebuiltDir)' != ''">
++      <JustCefExtractDir>$(JustCefPrebuiltDir)</JustCefExtractDir>
++    </PropertyGroup>
++
++    <MakeDir Condition="'$(JustCefPrebuiltDir)' == ''" Directories="$(JustCefCacheDir);$(JustCefExtractDir)" />
+
+-    <PropertyGroup>
++    <PropertyGroup Condition="'$(JustCefPrebuiltDir)' == ''">
+       <_JustCefScriptWin>$(MSBuildProjectDirectory)\ensure-justcef-win.ps1</_JustCefScriptWin>
+       <_JustCefScriptLinux>$(MSBuildProjectDirectory)/ensure-justcef-linux.sh</_JustCefScriptLinux>
+       <_JustCefScriptMac>$(MSBuildProjectDirectory)/ensure-justcef-macos.sh</_JustCefScriptMac>
+     </PropertyGroup>
+
+-    <Exec Condition="$([MSBuild]::IsOSPlatform('Windows'))"
++    <Exec Condition="'$(JustCefPrebuiltDir)' == '' and $([MSBuild]::IsOSPlatform('Windows'))"
+           Command='powershell -NoProfile -ExecutionPolicy Bypass -File &quot;$(_JustCefScriptWin)&quot; -Url &quot;$(JustCefUrl)&quot; -ZipPath &quot;$(JustCefZipPath)&quot; -ExtractDir &quot;$(JustCefExtractDir)&quot; -Version &quot;$(JustCefVersion)&quot;' />
+
+-    <Exec Condition="$([MSBuild]::IsOSPlatform('Linux'))"
++    <Exec Condition="'$(JustCefPrebuiltDir)' == '' and $([MSBuild]::IsOSPlatform('Linux'))"
+           Command='bash &quot;$(_JustCefScriptLinux)&quot; &quot;$(JustCefUrl)&quot; &quot;$(JustCefZipPath)&quot; &quot;$(JustCefExtractDir)&quot; &quot;$(JustCefVersion)&quot;' />
+
+-    <Exec Condition="$([MSBuild]::IsOSPlatform('OSX'))"
++    <Exec Condition="'$(JustCefPrebuiltDir)' == '' and $([MSBuild]::IsOSPlatform('OSX'))"
+           Command='bash &quot;$(_JustCefScriptMac)&quot; &quot;$(JustCefUrl)&quot; &quot;$(JustCefZipPath)&quot; &quot;$(JustCefExtractDir)&quot; &quot;$(JustCefVersion)&quot;' />
+
+     <ItemGroup>
+--
+2.55.0
diff --git a/pkgs/by-name/gr/grayjay/package.nix b/pkgs/by-name/gr/grayjay/package.nix
index a868aee98004..d717c16577d7 100644
--- a/pkgs/by-name/gr/grayjay/package.nix
+++ b/pkgs/by-name/gr/grayjay/package.nix
@@ -1,7 +1,6 @@
 {
   buildDotnetModule,
   fetchFromGitLab,
-  fetchurl,
   dotnetCorePackages,
   lib,
   ffmpeg,
@@ -45,6 +44,7 @@
   _experimental-update-script-combinators,
   grayjay-frontend,
   grayjay-libcurlshim,
+  grayjay-justcef,
   unzip,
 }:
 let
@@ -54,13 +54,15 @@ let
     owner = "videostreaming";
     repo = "Grayjay.Desktop";
     tag = version;
-    hash = "sha256-dhXUjj9x8v1bfHLPxNtcysj/eKeT3kkSeVuX6PKoykE=";
     fetchSubmodules = true;
-    fetchLFS = true;
-  };
-  justcefNative = fetchurl {
-    url = "https://static.grayjay.app/justcef/1/JustCefNative-linux-x64.zip";
-    hash = "sha256-LXOp+QZZcWBd8eP+BpK++AMBo9303+aIDEEYNVWekhE=";
+    nonConeMode = true;
+    sparseCheckout = [
+      "/*"
+      "!/Grayjay.ClientServer/deps/*"
+      "/Grayjay.ClientServer/deps/linux-x64/"
+      "/Grayjay.ClientServer/deps/linux-arm64/"
+    ];
+    hash = "sha256-v+NR18Hy5GyomMBrxfWusdXN1JFmCYhpkLHnI3kZyBE=";
   };
   getLibrary =
     pkg: libnm:
@@ -124,6 +126,9 @@ buildDotnetModule (finalAttrs: {
 
   nugetDeps = ./deps.json;
 
+  patches = [ ./0001-justcef-prebuilt-dir.patch ];
+  dotnetFlags = [ "-p:JustCefPrebuiltDir=${grayjay-justcef}" ];
+
   dotnet-sdk = dotnetCorePackages.sdk_9_0 // {
     inherit
       (dotnetCorePackages.combinePackages [
@@ -141,10 +146,6 @@ buildDotnetModule (finalAttrs: {
   preBuild = ''
     rm -r Grayjay.ClientServer/wwwroot/web
     cp -r ${grayjay-frontend} Grayjay.ClientServer/wwwroot/web
-
-    mkdir -p JustCef/obj/justcef/net8.0/1/linux-x64
-    cp ${justcefNative} \
-      JustCef/obj/justcef/net8.0/1/linux-x64/JustCefNative-linux-x64.zip
   '';
 
   postInstall = ''
@@ -159,7 +160,7 @@ buildDotnetModule (finalAttrs: {
     ln -s ${getLibrary libsodium "sodium"} $out/lib/grayjay/libsodium.so
     ln -s ${getLibrary sqlite "sqlite3"} $out/lib/grayjay/libe_sqlite3.so
 
-    # Explicitly fetched and copied over in preBuild
+    # MSBuild's Copy task does not preserve executable bit
     chmod +x $out/lib/grayjay/cef/justcefnative
 
     mkdir -p $out/share/icons/hicolor/scalable/apps
