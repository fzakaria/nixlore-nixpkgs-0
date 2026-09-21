From: "alper-han" <89567766+alper-han@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] crossmacro-daemon: update to 1.5.0
Date: Mon, 21 Sep 2026 00:11:14 +0000
Message-ID: <565380.patch.cb07c7c4ead8@nixpkgs.nixlore.dev>
In-Reply-To: <565380@nixpkgs.nixlore.dev>
References: <565380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565380/commits/cb07c7c4ead8d223d8d61fa15db966cc3301be27
X-GitHub-Login: alper-han
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crossmacro-daemon/deps.json   | 38 ++-----------------
 pkgs/by-name/cr/crossmacro-daemon/package.nix | 28 +++++---------
 2 files changed, 14 insertions(+), 52 deletions(-)

diff --git a/pkgs/by-name/cr/crossmacro-daemon/deps.json b/pkgs/by-name/cr/crossmacro-daemon/deps.json
index 348ebde20d7b..716b42401b69 100644
--- a/pkgs/by-name/cr/crossmacro-daemon/deps.json
+++ b/pkgs/by-name/cr/crossmacro-daemon/deps.json
@@ -1,42 +1,12 @@
 [
   {
     "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
-    "version": "10.0.8",
-    "hash": "sha256-HV30fu+lF/GYkeVP+Yq/EU1FzgdMqwqlepCpvxUgugE="
+    "version": "10.0.11",
+    "hash": "sha256-5PZeQgWmVo8K+7GgKEVAd6xcn+3XVNVzT4cg/DBtjqY="
   },
   {
     "pname": "Serilog",
-    "version": "4.0.0",
-    "hash": "sha256-j8hQ5TdL1TjfdGiBO9PyHJFMMPvATHWN1dtrrUZZlNw="
-  },
-  {
-    "pname": "Serilog",
-    "version": "4.1.0",
-    "hash": "sha256-r89nJ5JE5uZlsRrfB8QJQ1byVVfCWQbySKQ/m9PYj0k="
-  },
-  {
-    "pname": "Serilog",
-    "version": "4.2.0",
-    "hash": "sha256-7f3EpCsEbDxXgsuhE430KVI14p7oDUuCtwRpOCqtnbs="
-  },
-  {
-    "pname": "Serilog",
-    "version": "4.3.1",
-    "hash": "sha256-TY+GaQYnyDfOGl0gi67xDyUMOuV/mjz8BU66/UsmStI="
-  },
-  {
-    "pname": "Serilog.Sinks.Async",
-    "version": "2.1.0",
-    "hash": "sha256-LDoLpXkleD2MVPK2KBsLGRf5yqrwckBiAnYDbuIbaUM="
-  },
-  {
-    "pname": "Serilog.Sinks.Console",
-    "version": "6.1.1",
-    "hash": "sha256-CfIg4Us4kSMQAn6rU2rsAeE22g6MpFiZdhoZWySpZeY="
-  },
-  {
-    "pname": "Serilog.Sinks.File",
-    "version": "7.0.0",
-    "hash": "sha256-LxZYUoUPkCjIIVarJilnXnqQiMrFNJtoRilmzTNtUjo="
+    "version": "4.4.0",
+    "hash": "sha256-tP4X06ThcDVL6XXtYIhdJyxn4uL9jLL0s3DRO6HNQk8="
   }
 ]
diff --git a/pkgs/by-name/cr/crossmacro-daemon/package.nix b/pkgs/by-name/cr/crossmacro-daemon/package.nix
index b4e69eeef038..c789bdfb5916 100644
--- a/pkgs/by-name/cr/crossmacro-daemon/package.nix
+++ b/pkgs/by-name/cr/crossmacro-daemon/package.nix
@@ -1,26 +1,24 @@
 {
   lib,
-  stdenv,
   buildDotnetModule,
   dotnetCorePackages,
   fetchFromGitHub,
   nix-update-script,
   autoPatchelfHook,
   clang,
-  patchelf,
-  systemd,
+  systemdLibs,
   zlib,
 }:
 
 buildDotnetModule rec {
   pname = "crossmacro-daemon";
-  version = "1.3.1";
+  version = "1.5.0";
 
   src = fetchFromGitHub {
     owner = "alper-han";
     repo = "CrossMacro";
     tag = "v${version}";
-    hash = "sha256-2L25A2OO2Ju6n1QlblNBtKva1PfbidFz/QESjLBVuSU=";
+    hash = "sha256-JV3Fa7LVhts6TXOWL+0vnKxH1FbMSm/AELUgYUgVLco=";
   };
 
   projectFile = "src/CrossMacro.Daemon/CrossMacro.Daemon.csproj";
@@ -29,29 +27,26 @@ buildDotnetModule rec {
   dotnet-sdk = dotnetCorePackages.sdk_10_0;
   dotnet-runtime = null;
 
+  # The upstream profile publishes a self-contained Native AOT binary without
+  # a .NET apphost; keep the builder settings aligned with that contract.
   selfContainedBuild = true;
+  useAppHost = false;
   executables = [ "CrossMacro.Daemon" ];
   buildType = "Release";
 
   nativeBuildInputs = [
     autoPatchelfHook
     clang
-    patchelf
   ];
 
   buildInputs = [
-    systemd
+    systemdLibs
     zlib
   ];
+  runtimeDependencies = [ systemdLibs ];
 
   dotnetFlags = [
-    "-p:PublishAot=true"
-    "-p:PublishReadyToRun=false"
-    "-p:OptimizationPreference=Speed"
-    "-p:StripSymbols=true"
-    "-p:IlcTrimMetadata=true"
-    "-p:DebugType=None"
-    "-p:DebugSymbols=false"
+    "-p:CrossMacroPublishProfile=native-aot"
     "-p:Version=${version}"
   ];
 
@@ -61,9 +56,6 @@ buildDotnetModule rec {
 
     install -Dm644 scripts/assets/50-crossmacro.rules \
       $out/share/polkit-1/rules.d/50-crossmacro.rules
-  ''
-  + lib.optionalString stdenv.hostPlatform.isLinux ''
-    patchelf --add-needed libsystemd.so.0 $out/lib/crossmacro-daemon/CrossMacro.Daemon
   '';
 
   passthru.updateScript = nix-update-script { };
@@ -72,7 +64,7 @@ buildDotnetModule rec {
     description = "Privileged input daemon for CrossMacro";
     homepage = "https://github.com/alper-han/CrossMacro";
     changelog = "https://github.com/alper-han/CrossMacro/releases/tag/v${version}";
-    license = lib.licenses.gpl3Plus;
+    license = lib.licenses.gpl3Only;
     platforms = lib.platforms.linux;
     mainProgram = "CrossMacro.Daemon";
     maintainers = with lib.maintainers; [ alper-han ];
