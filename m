From: "helgereneurholm" <helge@urholm.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bicep: fix build on aarch64-darwin
Date: Wed, 28 Oct 2026 07:25:48 +0000
Message-ID: <579953.patch.48c68e3e64df@nixpkgs.nixlore.dev>
In-Reply-To: <579953@nixpkgs.nixlore.dev>
References: <579953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579953/commits/48c68e3e64dfd6f0a536194968825dc2ccf178e9
X-GitHub-Login: helgeu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Grpc.Tools only ships x86_64 protoc and grpc_csharp_plugin for macOS,
so the build fails with "Bad CPU type in executable" when Rosetta is
not available. Use the native tools from nixpkgs instead.

The test suite then fails on hosts whose system region uses a comma
decimal separator, because .NET on macOS ignores LANG/LC_ALL. Run the
tests with invariant globalization.

Assisted-by: OpenCode (claude-opus-5.5)
---
 pkgs/by-name/bi/bicep/package.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/by-name/bi/bicep/package.nix b/pkgs/by-name/bi/bicep/package.nix
index 1fe9768a4296..581e0be40393 100644
--- a/pkgs/by-name/bi/bicep/package.nix
+++ b/pkgs/by-name/bi/bicep/package.nix
@@ -1,8 +1,11 @@
 {
   lib,
+  stdenv,
   buildDotnetModule,
   fetchFromGitHub,
   dotnetCorePackages,
+  protobuf,
+  grpc,
 }:
 
 buildDotnetModule rec {
@@ -34,8 +37,23 @@ buildDotnetModule rec {
   # Compression in single-file bundles requires self-contained builds.
   dotnetInstallFlags = [ "-p:EnableCompressionInSingleFile=false" ];
 
+  # Grpc.Tools only ships x86_64 protoc and grpc_csharp_plugin for macOS,
+  # which fail with "Bad CPU type in executable" without Rosetta.
+  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    PROTOBUF_PROTOC = lib.getExe' protobuf "protoc";
+    GRPC_PROTOC_PLUGIN = lib.getExe' grpc "grpc_csharp_plugin";
+  };
+
   doCheck = true;
 
+  # On macOS, .NET takes the culture from the system region and ignores
+  # LANG/LC_ALL, so DeploymentRendererTests fail with e.g. "0,3s" instead of
+  # "0.3s". Only set this for tests: during the build it breaks the
+  # GeneratedRegex source generator (SYSLIB1042).
+  preCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    export DOTNET_SYSTEM_GLOBALIZATION_INVARIANT=1
+  '';
+
   dotnetTestFlags = "-p:UseAppHost=false";
 
   testProjectFile = "src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj";
