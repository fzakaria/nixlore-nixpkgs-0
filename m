From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dotnet: use brotli from nixpkgs instead of vendored copy
Date: Mon, 26 Oct 2026 14:30:56 +0000
Message-ID: <579247.patch.6f4a5df4c290@nixpkgs.nixlore.dev>
In-Reply-To: <579247@nixpkgs.nixlore.dev>
References: <579247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579247/commits/6f4a5df4c290f8929ea9f4f02505382ac4f26ec8
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build dotnet/runtime with CLR_CMAKE_USE_SYSTEM_BROTLI: through
--with-system-libs from .NET 10, and through the build files of the
runtime for .NET 8 and 9. The runtime packs then have no static brotli
libraries, thus the NativeAOT link gets the library directory of brotli.

Assisted-by: Claude Code (Claude Opus 5.5) with patchix
---
 .../compilers/dotnet/source/vmr.nix           | 38 +++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/pkgs/development/compilers/dotnet/source/vmr.nix b/pkgs/development/compilers/dotnet/source/vmr.nix
index 541f7a406881..4d860017c284 100644
--- a/pkgs/development/compilers/dotnet/source/vmr.nix
+++ b/pkgs/development/compilers/dotnet/source/vmr.nix
@@ -9,6 +9,7 @@
   git,
   cmake,
   pkg-config,
+  brotli,
   zlib,
   icu,
   lttng-ust_2_12,
@@ -68,6 +69,7 @@ let
   runtimeDeps =
     hostPlatform:
     [
+      brotli
       zlib
       _icu
       openssl
@@ -232,6 +234,38 @@ stdenv.mkDerivation {
       src/runtime/src/coreclr/nativeaot/BuildIntegration/Microsoft.NETCore.Native.Unix.targets \
       --replace-fail '$(CrossCompileArch)-linux-' '$(CrossCompileArch)-unknown-linux-'
   ''
+  # use brotli from nixpkgs instead of the bundled copy (see also buildFlags)
+  + lib.optionalString hasRuntime (
+    lib.optionalString (lib.versionOlder version "9") ''
+      substituteInPlace \
+        src/runtime/eng/SourceBuild.props \
+        --replace-fail \
+        '/p:ArcadeBuildFromSource=true</InnerBuildArgs>' \
+        '/p:ArcadeBuildFromSource=true --cmakeargs -DCLR_CMAKE_USE_SYSTEM_BROTLI=true</InnerBuildArgs>'
+    ''
+    + lib.optionalString (lib.versionAtLeast version "9" && lib.versionOlder version "10") ''
+      substituteInPlace \
+        src/runtime/eng/DotNetBuild.props \
+        --replace-fail \
+        "<InnerBuildArgs Condition=\"'\$(PortableBuild)' != 'true'\">\$(InnerBuildArgs) --cmakeargs -DCLR_CMAKE_USE_SYSTEM_BROTLI=true" \
+        "<InnerBuildArgs>\$(InnerBuildArgs) --cmakeargs -DCLR_CMAKE_USE_SYSTEM_BROTLI=true"
+
+      substituteInPlace \
+        src/runtime/src/coreclr/nativeaot/BuildIntegration/Microsoft.NETCore.Native.Unix.targets \
+        --replace-fail \
+        "'\$(UseSystemBrotli)' != 'false' and Exists('\$(IlcSdkPath)nonportable.txt')" \
+        "'\$(UseSystemBrotli)' != 'false'"
+    ''
+    + lib.optionalString (lib.versionAtLeast version "9") ''
+      # apps that publish with NativeAOT link brotli from nixpkgs
+      substituteInPlace \
+        src/runtime/src/coreclr/nativeaot/BuildIntegration/Microsoft.NETCore.Native.Unix.targets \
+        --replace-fail \
+        '<LinkerArg Include="-Wl,--as-needed"' \
+        '<LinkerArg Include="-L${lib.getLib brotli}/lib;-Wl,-rpath,${lib.getLib brotli}/lib" />
+        <LinkerArg Include="-Wl,--as-needed"'
+    ''
+  )
   + lib.optionalString (lib.versionAtLeast version "9" && hasRuntime) (
     ''
       # repro.csproj fails to restore due to missing freebsd packages
@@ -473,6 +507,10 @@ stdenv.mkDerivation {
   ++ lib.optionals (lib.versionAtLeast version "9") [
     "--source-build"
   ]
+  ++ lib.optionals (lib.versionAtLeast version "10" && hasRuntime) [
+    "--with-system-libs"
+    "brotli"
+  ]
   # https://github.com/dotnet/source-build/issues/5521
   ++ lib.optionals (version == "11.0.0-preview.2") [
     "--branding"
