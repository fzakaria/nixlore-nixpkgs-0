From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] dotnet/source: set meta for packages
Date: Thu, 19 Nov 2026 18:17:12 +0000
Message-ID: <590548.patch.159c064efc6f@nixpkgs.nixlore.dev>
In-Reply-To: <590548@nixpkgs.nixlore.dev>
References: <590548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590548/commits/159c064efc6f97fb88fe0cc24b19f025d5b2f327
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This includes setting the correct platform metadata for
platform-specific packages, so they aren't picked up by eval-release.

(cherry picked from commit d4a0102d9f899ce22442e09e0d6f3797987054dc)
---
 .../compilers/dotnet/source/packages.nix      | 37 ++++++++++++++-----
 1 file changed, 27 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/source/packages.nix b/pkgs/development/compilers/dotnet/source/packages.nix
index b87c4dcfe463..d92fd9c4e805 100644
--- a/pkgs/development/compilers/dotnet/source/packages.nix
+++ b/pkgs/development/compilers/dotnet/source/packages.nix
@@ -87,18 +87,35 @@ let
 
         runHook postInstall
       '';
+
+      meta = {
+        inherit (vmr.meta)
+          homepage
+          license
+          maintainers
+          platforms
+          ;
+      };
     };
 
+  mkHostPackage =
+    pname: version:
+    (mkPackage pname version).overrideAttrs (old: {
+      meta = old.meta // {
+        platforms = [ stdenvNoCC.hostPlatform.system ];
+      };
+    });
+
   packages = [
     (mkPackage "Microsoft.AspNetCore.App.Ref" aspnetcore.version)
     (mkPackage "Microsoft.NETCore.DotNetAppHost" runtime.version)
     (mkPackage "Microsoft.NETCore.App.Ref" runtime.version)
     (mkPackage "Microsoft.DotNet.ILCompiler" runtime.version)
     (mkPackage "Microsoft.NET.ILLink.Tasks" runtime.version)
-    (mkPackage "Microsoft.NETCore.App.Crossgen2.${hostRid}" runtime.version)
+    (mkHostPackage "Microsoft.NETCore.App.Crossgen2.${hostRid}" runtime.version)
   ]
   ++ lib.optional vmr.hasILCompiler (
-    mkPackage "runtime.${hostRid}.Microsoft.DotNet.ILCompiler" runtime.version
+    mkHostPackage "runtime.${hostRid}.Microsoft.DotNet.ILCompiler" runtime.version
   )
   ++ lib.optionals (lib.versionOlder runtime.version "9") [
     (mkPackage "Microsoft.NETCore.DotNetHost" runtime.version)
@@ -109,18 +126,18 @@ let
 
   targetPackages = fallbackTargetPackages // {
     ${hostRid} = [
-      (mkPackage "Microsoft.AspNetCore.App.Runtime.${hostRid}" aspnetcore.version)
-      (mkPackage "Microsoft.NETCore.App.Host.${hostRid}" runtime.version)
-      (mkPackage "Microsoft.NETCore.App.Runtime.${hostRid}" runtime.version)
-      (mkPackage "runtime.${hostRid}.Microsoft.NETCore.DotNetAppHost" runtime.version)
+      (mkHostPackage "Microsoft.AspNetCore.App.Runtime.${hostRid}" aspnetcore.version)
+      (mkHostPackage "Microsoft.NETCore.App.Host.${hostRid}" runtime.version)
+      (mkHostPackage "Microsoft.NETCore.App.Runtime.${hostRid}" runtime.version)
+      (mkHostPackage "runtime.${hostRid}.Microsoft.NETCore.DotNetAppHost" runtime.version)
     ]
     ++ lib.optionals (lib.versionOlder runtime.version "9") [
-      (mkPackage "runtime.${hostRid}.Microsoft.NETCore.DotNetHost" runtime.version)
-      (mkPackage "runtime.${hostRid}.Microsoft.NETCore.DotNetHostPolicy" runtime.version)
-      (mkPackage "runtime.${hostRid}.Microsoft.NETCore.DotNetHostResolver" runtime.version)
+      (mkHostPackage "runtime.${hostRid}.Microsoft.NETCore.DotNetHost" runtime.version)
+      (mkHostPackage "runtime.${hostRid}.Microsoft.NETCore.DotNetHostPolicy" runtime.version)
+      (mkHostPackage "runtime.${hostRid}.Microsoft.NETCore.DotNetHostResolver" runtime.version)
     ]
     ++ lib.optionals (lib.versionAtLeast runtime.version "10") [
-      (mkPackage "Microsoft.NETCore.App.Runtime.NativeAOT.${hostRid}" runtime.version)
+      (mkHostPackage "Microsoft.NETCore.App.Runtime.NativeAOT.${hostRid}" runtime.version)
     ];
   };
 
