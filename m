From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] lidarr: use fpcalc from chromaprint
Date: Fri, 30 Oct 2026 16:12:21 +0000
Message-ID: <581035.patch.ef1135e8e82f@nixpkgs.nixlore.dev>
In-Reply-To: <581035@nixpkgs.nixlore.dev>
References: <581035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581035/commits/ef1135e8e82f07aca5a909477650ed436a292aec
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lidarr/package.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/by-name/li/lidarr/package.nix b/pkgs/by-name/li/lidarr/package.nix
index 945811fe5c66..fb76b6f498f3 100644
--- a/pkgs/by-name/li/lidarr/package.nix
+++ b/pkgs/by-name/li/lidarr/package.nix
@@ -5,6 +5,7 @@
   buildDotnetModule,
   dotnetCorePackages,
   sqlite,
+  chromaprint,
   fetchYarnDeps,
   yarnConfigHook,
   yarnBuildHook,
@@ -14,6 +15,7 @@
   writeText,
 }:
 let
+  fpcalc = lib.getExe chromaprint;
   rid = dotnetCorePackages.systemToDotnetRid stdenvNoCC.hostPlatform.system;
 in
 buildDotnetModule (finalAttrs: {
@@ -29,6 +31,7 @@ buildDotnetModule (finalAttrs: {
 
   postPatch = ''
     mv src/NuGet.config NuGet.Config
+    rm -r src/Runtimes
   '';
 
   strictDeps = true;
@@ -38,6 +41,7 @@ buildDotnetModule (finalAttrs: {
   postInstall = ''
     cp -a -- ${finalAttrs.passthru.frontend} "$dotnetInstallPath"/UI
     cp -- ${finalAttrs.passthru.package_info} "$dotnetInstallPath"/../package_info
+    ln -s -- ${fpcalc} "$dotnetInstallPath"/fpcalc
   '';
 
   nugetDeps = ./deps.json;
@@ -49,6 +53,10 @@ buildDotnetModule (finalAttrs: {
 
   doCheck = true;
 
+  preCheck = ''
+    ln -s -- ${fpcalc} _tests/net8.0/${rid}/fpcalc
+  '';
+
   __darwinAllowLocalNetworking = true; # for tests
 
   __structuredAttrs = true; # for Copyright property that contains spaces
@@ -92,6 +100,10 @@ buildDotnetModule (finalAttrs: {
     "FullyQualifiedName!~NzbDrone.Core.Test.ImportListTests.SpotifyMappingFixture"
     "FullyQualifiedName!~NzbDrone.Core.Test.MetadataSource.SkyHook.SkyHookProxyFixture"
     "FullyQualifiedName!~NzbDrone.Core.Test.MetadataSource.SkyHook.SkyHookProxySearchFixture"
+
+    # compares against fingerprints from upstream's bundled fpcalc
+    "FullyQualifiedName!~NzbDrone.Core.Test.ParserTests.FingerprintingServiceFixture.should_fingerprint_file"
+    "FullyQualifiedName!~NzbDrone.Core.Test.ParserTests.FingerprintingServiceFixture.should_lookup_file"
   ]
   ++ lib.optionals stdenvNoCC.buildPlatform.isDarwin [
     # fails on macOS
@@ -114,6 +126,11 @@ buildDotnetModule (finalAttrs: {
     "NzbDrone.Common.Test.ProcessProviderFixture.should_be_able_to_start_process"
     "NzbDrone.Common.Test.ProcessProviderFixture.exists_should_find_running_process"
     "NzbDrone.Common.Test.ProcessProviderFixture.kill_all_should_kill_all_process_with_name"
+
+    # compares against fingerprints from upstream's bundled fpcalc
+    "NzbDrone.Core.Test.ParserTests.FingerprintingServiceFixture.should_lookup_list"
+    "NzbDrone.Core.Test.ParserTests.FingerprintingServiceFixture.should_lookup_list_when_fpcalc_fails_for_some_files"
+    "NzbDrone.Core.Test.ParserTests.FingerprintingServiceFixture.should_not_fail_for_some_invalid_fingerprints"
   ];
 
   passthru = {
