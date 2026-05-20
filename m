From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] tests.dotnet.cross-target: override runtime pack versions
Date: Wed, 20 May 2026 17:48:37 +0000
Message-ID: <522311.patch.c09e979fd231@nixpkgs.nixlore.dev>
In-Reply-To: <522311@nixpkgs.nixlore.dev>
References: <522311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522311/commits/c09e979fd2315e7718a2026d8e3663814eb50e0e
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes failures when the bundled pack versions don't match what's in
nixpkgs.

(cherry picked from commit fab3af84d22f3e237218fcec82d7c941ccf295a2)
---
 pkgs/test/dotnet/cross-target/default.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/test/dotnet/cross-target/default.nix b/pkgs/test/dotnet/cross-target/default.nix
index 4aab8d73a244..bf2fa84af5a3 100644
--- a/pkgs/test/dotnet/cross-target/default.nix
+++ b/pkgs/test/dotnet/cross-target/default.nix
@@ -3,6 +3,7 @@
   dotnet-sdk,
   dotnetCorePackages,
   stdenv,
+  writeText,
 }:
 
 let
@@ -17,6 +18,25 @@ let
   mkTest =
     dotnet-sdk_target:
 
+    let
+      runtime = dotnet-sdk_target.runtime;
+
+      targetFramework = "net${lib.versions.majorMinor runtime.version}";
+
+      props = writeText "framework.props" ''
+        <Project>
+          <ItemGroup>
+            <KnownFrameworkReference Update="@(KnownFrameworkReference)">
+              <TargetingPackVersion Condition="'%(TargetFramework)' == '${targetFramework}'">${runtime.version}</TargetingPackVersion>
+            </KnownFrameworkReference>
+            <KnownAppHostPack Update="@(KnownAppHostPack)">
+              <AppHostPackVersion Condition="'%(TargetFramework)' == '${targetFramework}'">${runtime.version}</AppHostPackVersion>
+            </KnownAppHostPack>
+          </ItemGroup>
+        </Project>
+      '';
+    in
+
     stdenv.mkDerivation {
       name = "dotnet-cross-target-${dotnet-sdk_target.version}-from-${dotnet-sdk.version}-test";
 
@@ -32,6 +52,7 @@ let
         runHook preUnpack
         mkdir test
         cd test
+        cp ${props} Directory.Build.props
         ${dotnet-sdk_target}/bin/dotnet new console --no-restore
         runHook postUnpack
       '';
