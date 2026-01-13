From: "mulatta" <67085791+mulatta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotnet: fix Y2026 FileVersion overflow (backport dotnet/dotnet#4043)
Date: Tue, 13 Jan 2026 13:37:55 +0000
Message-ID: <479689.patch.2ad880e960cc@nixpkgs.nixlore.dev>
In-Reply-To: <479689@nixpkgs.nixlore.dev>
References: <479689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479689/commits/2ad880e960cc9ea177320ede2877f9631eee551b
X-GitHub-Login: mulatta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Starting in 2026, the FileVersion calculation formula
(Year-2019)*10000+MMdd in azure-activedirectory-identitymodel-extensions-for-dotnet
exceeds UInt16 max (65535), causing CS7035 build errors.

- dotnet 8: add patch to patches/ directory as 0003 (after 0002)
- dotnet 9: patch build/common.props directly
- dotnet 10: use externalPackages/patches/ mechanism

New formula: 61232 + (year_offset * 416) + (month * 32) + day
(valid until 2029, long-term fix needed upstream)

Upstream: https://github.com/dotnet/dotnet/pull/4043
---
 .../dotnet/fix-y2026-common-props.patch       | 40 ++++++++++++++++++
 .../dotnet/fix-y2026-updateassemblyinfo.patch | 41 +++++++++++++++++++
 pkgs/development/compilers/dotnet/vmr.nix     | 18 ++++++++
 3 files changed, 99 insertions(+)
 create mode 100644 pkgs/development/compilers/dotnet/fix-y2026-common-props.patch
 create mode 100644 pkgs/development/compilers/dotnet/fix-y2026-updateassemblyinfo.patch

diff --git a/pkgs/development/compilers/dotnet/fix-y2026-common-props.patch b/pkgs/development/compilers/dotnet/fix-y2026-common-props.patch
new file mode 100644
index 000000000000..a0e60a67089b
--- /dev/null
+++ b/pkgs/development/compilers/dotnet/fix-y2026-common-props.patch
@@ -0,0 +1,40 @@
+From: mulatta <67085791+mulatta@users.noreply.github.com>
+Subject: [PATCH] Fix FileVersion calculation overflow in 2026
+
+The old formula Year(Now-2019)+MMdd overflows UInt16 max (65535) in 2026
+(7*10000 + 0112 = 70112 > 65535), causing CS7035 build errors.
+
+Backport of dotnet/dotnet#4043.
+---
+ build/common.props | 19 ++++++++++++++++++-
+ 1 file changed, 18 insertions(+), 1 deletion(-)
+
+diff --git a/build/common.props b/build/common.props
+--- a/build/common.props
++++ b/build/common.props
+@@ -42,7 +42,24 @@
+     <VersionSuffix Condition="'$(WilsonVersion)' == ''">$(PreviewVersionSuffix)</VersionSuffix>
+     <VersionPrefix Condition="'$(WilsonVersion)' == ''">$(WilsonCurrentVersion)</VersionPrefix>
+     <FileVersion Condition="'$(WilsonVersion)' != '' and '$(IsCustomPreview)' != 'true' ">$(WilsonVersion).$([System.DateTime]::Now.AddYears(-2019).Year)$([System.DateTime]::Now.ToString("MMdd"))</FileVersion>
+-    <FileVersion Condition="'$(WilsonVersion)' == ''">$(WilsonCurrentVersion).$([System.DateTime]::Now.AddYears(-2019).Year)$([System.DateTime]::Now.ToString("MMdd"))</FileVersion>
++    <!-- TODO: Makes sure that the revision is higher than what's in already shipped packages (> 61231).
++         This will overflow in 2029 though and needs a long term fix. -->
++    <FileVersion Condition="'$(WilsonVersion)' == ''">$(WilsonCurrentVersion).$([MSBuild]::Add(
++      61232,
++      $([MSBuild]::Add(
++        $([MSBuild]::Add(
++          $([MSBuild]::Multiply(
++            $([System.DateTime]::Now.AddYears(-2019).Year),
++            416
++          )),
++          $([MSBuild]::Multiply(
++            $([System.DateTime]::Now.ToString("MM")),
++            32
++          ))
++        )),
++        $([System.DateTime]::Now.ToString("dd"))
++      ))
++    ))</FileVersion>
+   </PropertyGroup>
+ 
+   <PropertyGroup>
diff --git a/pkgs/development/compilers/dotnet/fix-y2026-updateassemblyinfo.patch b/pkgs/development/compilers/dotnet/fix-y2026-updateassemblyinfo.patch
new file mode 100644
index 000000000000..cc4237312fbe
--- /dev/null
+++ b/pkgs/development/compilers/dotnet/fix-y2026-updateassemblyinfo.patch
@@ -0,0 +1,41 @@
+From: mulatta <67085791+mulatta@users.noreply.github.com>
+Subject: [PATCH] Fix FileVersion calculation overflow in 2026
+
+The old formula Year(Now-2019)+MMdd overflows UInt16 max (65535) in 2026
+(7*10000 + 0112 = 70112 > 65535), causing CS7035 build errors.
+
+Backport of dotnet/dotnet#4043.
+---
+ updateAssemblyInfo.sh | 13 ++++++++++++-
+ 1 file changed, 12 insertions(+), 1 deletion(-)
+
+diff --git a/updateAssemblyInfo.sh b/updateAssemblyInfo.sh
+--- a/updateAssemblyInfo.sh
++++ b/updateAssemblyInfo.sh
+@@ -5,6 +5,17 @@ scriptroot=$(cd -P "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
+ 
+ packageType=${1:-preview}
+ 
++# Get current date components
++year=$(date '+%Y')
++year_offset=$((year - 2019))
++month=$(date '+%m')
++day=$(date '+%d')
++
++# Calculate revision using the new formula that prevents overflow
++# Base: 61232 (ensures revision is higher than already shipped packages)
++# This will overflow in 2029 and needs a long term fix
++revision=$((61232 + (year_offset * 416) + (10#$month * 32) + 10#$day))
++
+ date=$(date '+%y%m%d%H%M%S')
+ # Formats the date by replacing the 4-digit year with a 2-digit value and then subtract 19
+ dateTimeStamp=$(echo $((10#${date:0:2}-19)))${date:2}
+@@ -12,7 +23,7 @@ dateTimeStamp=$(echo $((10#${date:0:2}-19)))${date:2}
+ commitSha=$(git rev-parse HEAD)
+ 
+ assemblyVersion=$(sed -n 's/.*<assemblyVersion>\([^<]*\)<.*/\1/p' ${scriptroot}/buildConfiguration.xml)
+-assemblyFileVersion="$assemblyVersion.${dateTimeStamp::$((${#dateTimeStamp} - 6))}" # Trim minutes/seconds
++assemblyFileVersion="$assemblyVersion.$revision"
+ assemblyInformationalVersion="$assemblyVersion.$dateTimeStamp.$commitSha"
+ 
+ echo "assemblyVersion: $assemblyVersion"
diff --git a/pkgs/development/compilers/dotnet/vmr.nix b/pkgs/development/compilers/dotnet/vmr.nix
index 4e976cd73ba8..4beb4a8ae449 100644
--- a/pkgs/development/compilers/dotnet/vmr.nix
+++ b/pkgs/development/compilers/dotnet/vmr.nix
@@ -176,12 +176,30 @@ stdenv.mkDerivation rec {
       src/source-build-reference-packages/src/referencePackages/Directory.Build.props
 
   ''
+  + lib.optionalString (lib.versionAtLeast version "10") ''
+    # Y2026 fix: FileVersion calculation overflow (dotnet/dotnet#4043)
+    mkdir -p src/source-build-reference-packages/src/externalPackages/patches/azure-activedirectory-identitymodel-extensions-for-dotnet
+    cp ${./fix-y2026-common-props.patch} \
+      src/source-build-reference-packages/src/externalPackages/patches/azure-activedirectory-identitymodel-extensions-for-dotnet/0002-Fix-assembly-version-calculation-in-2026.patch
+  ''
   + lib.optionalString (lib.versionOlder version "10") ''
     # https://github.com/microsoft/ApplicationInsights-dotnet/issues/2848
     xmlstarlet ed \
       --inplace \
       -u //_:Project/_:PropertyGroup/_:BuildNumber -v 0 \
       src/source-build-externals/src/application-insights/.props/_GlobalStaticVersion.props
+
+  ''
+  + lib.optionalString (lib.versionOlder version "9") ''
+    # Y2026 fix for dotnet 8: Add patch to patches directory (dotnet/dotnet#4043)
+    # Must be 0003 to apply after existing 0002-Remove-commit-SHA patch
+    cp ${./fix-y2026-updateassemblyinfo.patch} \
+      src/source-build-externals/patches/azure-activedirectory-identitymodel-extensions-for-dotnet/0003-Fix-assembly-version-calculation-in-2026.patch
+  ''
+  + lib.optionalString (lib.versionAtLeast version "9" && lib.versionOlder version "10") ''
+    # Y2026 fix for dotnet 9: patch build/common.props (dotnet/dotnet#4043)
+    patch -p1 -d src/source-build-externals/src/azure-activedirectory-identitymodel-extensions-for-dotnet \
+      < ${./fix-y2026-common-props.patch}
   ''
   + ''
 
