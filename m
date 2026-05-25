From: "Samuel Silva" <samuel@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] renode: reduce closure size from 3.8 GiB to 1.99 GiB
Date: Mon, 25 May 2026 13:55:08 +0000
Message-ID: <524027.patch.02c7353e8a4e@nixpkgs.nixlore.dev>
In-Reply-To: <524027@nixpkgs.nixlore.dev>
References: <524027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524027/commits/02c7353e8a4ea9413ab791af6cf74d29278d9f0b
X-GitHub-Login: znaniye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drop build/runtime leaks that pull unnecessary deps into the closure:

- Use dotnet-runtime (not dotnet-sdk) for the renode-test wrapper;
  renode-test only invokes `dotnet` to run prebuilt DLLs.
- Remove obj/ dirs in postInstall; MSBuild leaves *.assets.json
  files with paths to dotnet-sdk (702 MiB).
- Remove output/properties.csproj; the file has sed-substituted gcc
  paths that pull in gcc-wrapper (264 MiB transitively).
- Remove `mono` runtime dependencie.
- Remove glibcLocales (222 MiB).
- Add cmake, gcc, dotnet-sdk to disallowedReferences as a guard.

Signed-off-by: Samuel Silva <samuel@ossystems.com.br>
---
 pkgs/by-name/re/renode/package.nix | 21 ++++++++++++---------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/re/renode/package.nix b/pkgs/by-name/re/renode/package.nix
index 9e2b83b7c8d0..e2fbfd91c55b 100644
--- a/pkgs/by-name/re/renode/package.nix
+++ b/pkgs/by-name/re/renode/package.nix
@@ -6,11 +6,10 @@
   fetchFromGitHub,
   fetchpatch,
   gcc,
-  glibcLocales,
+  glibcLocalesUtf8,
   gtk3-x11,
   gtk3,
   lib,
-  mono,
   python3Packages,
 }:
 
@@ -68,9 +67,16 @@ buildDotnetModule rec {
     fetchSubmodules = true;
   };
 
+  disallowedReferences = [
+    cmake
+    gcc
+    dotnet-sdk
+  ];
+
   projectFile = "Renode_NET.sln";
 
   dotnet-sdk = dotnetCorePackages.sdk_10_0;
+  dotnet-runtime = dotnetCorePackages.runtime_10_0;
 
   nugetDeps = ./deps.json;
 
@@ -100,17 +106,12 @@ buildDotnetModule rec {
     sed -i 's/AssemblyVersion("1.0.*")/AssemblyVersion("1.0.0.0")/g' lib/AntShell/AntShell/Properties/AssemblyInfo.cs lib/CxxDemangler/CxxDemangler/Properties/AssemblyInfo.cs
   '';
 
-  # https://github.com/NixOS/nixpkgs/issues/38991
-  # bash: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8)
-  env.LOCALE_ARCHIVE = "${glibcLocales}/lib/locale/locale-archive";
-
   nativeBuildInputs = [
     cmake
     gcc
   ];
   runtimeDeps = [
     gtk3
-    mono
   ];
 
   dontUseCmakeConfigure = true;
@@ -162,15 +163,17 @@ buildDotnetModule rec {
   dotnetInstallFlags = [ "-p:TargetFramework=net10.0" ];
 
   postInstall = ''
+    rm -rf build output/properties.csproj
+    find . -type d -name obj -exec rm -rf {} +
     mkdir -p $out/lib/renode
     mv * .renode-root $out/lib/renode
 
     makeWrapper "$out/lib/renode/renode-test" "$out/bin/renode-test" \
-      --prefix PATH : "$out/lib/renode:${lib.makeBinPath [ dotnet-sdk ]}" \
+      --prefix PATH : "$out/lib/renode:${lib.makeBinPath [ dotnet-runtime ]}" \
       --prefix GIO_EXTRA_MODULES : "${lib.getLib dconf}/lib/gio/modules" \
       --suffix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ gtk3-x11 ]}" \
       --prefix PYTHONPATH : "${pythonLibs}" \
-      --set LOCALE_ARCHIVE "${glibcLocales}/lib/locale/locale-archive"
+      --set LOCALE_ARCHIVE "${glibcLocalesUtf8}/lib/locale/locale-archive"
   '';
 
   postFixup = ''
