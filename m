From: "alper-han" <89567766+alper-han@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crossmacro: 1.2.1 -> 1.3.1
Date: Tue, 07 Jul 2026 22:53:45 +0000
Message-ID: <539402.patch.c4328f7cca17@nixpkgs.nixlore.dev>
In-Reply-To: <539402@nixpkgs.nixlore.dev>
References: <539402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539402/commits/c4328f7cca17d687d3b6511fc690b4e4623d5a6a
X-GitHub-Login: alper-han
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Migrate to Native AOT (dotnet-runtime = null, selfContainedBuild = true) to align with upstream architecture.
- Add pipewire to runtimeDeps to support the Wayland screen reading backend.
- Align wrapper and ELF executable paths in postFixup to bypass KDE KWin's strict /proc/<pid>/exe authorization checks for input and screen capture.
---
 pkgs/by-name/cr/crossmacro/package.nix | 52 ++++++++++++++++++++++----
 1 file changed, 45 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/cr/crossmacro/package.nix b/pkgs/by-name/cr/crossmacro/package.nix
index bf9deb781197..efaadbb500d8 100644
--- a/pkgs/by-name/cr/crossmacro/package.nix
+++ b/pkgs/by-name/cr/crossmacro/package.nix
@@ -4,6 +4,8 @@
   dotnetCorePackages,
   fetchFromGitHub,
   installShellFiles,
+  clang,
+  autoPatchelfHook,
   nix-update-script,
   fontconfig,
   freetype,
@@ -23,33 +25,43 @@
   icu,
   openssl,
   zlib,
+  pipewire,
 }:
 
 buildDotnetModule rec {
   pname = "crossmacro";
-  version = "1.2.1";
+  version = "1.3.1";
 
   src = fetchFromGitHub {
     owner = "alper-han";
     repo = "CrossMacro";
     tag = "v${version}";
-    hash = "sha256-lMXp7ItwpZ14ATRKuR7Q8/FhfMNQ+YCgHL13oj6iBNs=";
+    hash = "sha256-2L25A2OO2Ju6n1QlblNBtKva1PfbidFz/QESjLBVuSU=";
   };
 
   projectFile = "src/CrossMacro.UI.Linux/CrossMacro.UI.Linux.csproj";
   nugetDeps = ./deps.json;
 
   dotnet-sdk = dotnetCorePackages.sdk_10_0;
-  dotnet-runtime = dotnetCorePackages.runtime_10_0;
+  dotnet-runtime = null;
 
   executables = [ "CrossMacro.UI" ];
   buildType = "Release";
+  selfContainedBuild = true;
 
   dotnetFlags = [
-    "-p:SelfContained=false"
+    "-p:PublishAot=true"
+    "-p:PublishReadyToRun=false"
+    "-p:OptimizationPreference=Speed"
+    "-p:StripSymbols=true"
+    "-p:IlcTrimMetadata=true"
+    "-p:DebugType=None"
+    "-p:DebugSymbols=false"
     "-p:Version=${version}"
   ];
 
+  buildInputs = runtimeDeps;
+
   runtimeDeps = [
     zlib
     icu
@@ -69,14 +81,21 @@ buildDotnetModule rec {
     libglvnd
     wayland
     libxkbcommon
+    pipewire
   ];
 
-  nativeBuildInputs = [ installShellFiles ];
+  nativeBuildInputs = [
+    installShellFiles
+    clang
+    autoPatchelfHook
+  ];
 
   postInstall = ''
     installManPage docs/man/crossmacro.1
 
     install -Dm644 scripts/assets/CrossMacro.desktop $out/share/applications/crossmacro.desktop
+    substituteInPlace $out/share/applications/crossmacro.desktop \
+      --replace-fail "Exec=crossmacro" "Exec=$out/lib/crossmacro/CrossMacro.UI"
 
     for size in 16 32 48 64 128 256 512; do
       install -Dm644 src/CrossMacro.UI/Assets/icons/''${size}x''${size}/apps/crossmacro.png \
@@ -85,9 +104,28 @@ buildDotnetModule rec {
 
     install -Dm644 scripts/assets/io.github.alper-han.CrossMacro.metainfo.xml \
       $out/share/metainfo/io.github.alper-han.CrossMacro.metainfo.xml
+  '';
+
+  postFixup = ''
+    # Align wrapper and ELF paths so KWin's strict /proc/<pid>/exe check grants Wayland permissions.
+    # Move the real ELF binary to .CrossMacro.UI-wrapped
+    mv $out/lib/crossmacro/CrossMacro.UI \
+       $out/lib/crossmacro/.CrossMacro.UI-wrapped
+
+    # Move the buildDotnetModule wrapper from bin/ into lib/ so
+    # its path matches what KWin resolves after unwrapping.
+    mv $out/bin/CrossMacro.UI $out/lib/crossmacro/CrossMacro.UI
+
+    # Update the wrapper's exec target to the renamed binary
+    substituteInPlace $out/lib/crossmacro/CrossMacro.UI \
+      --replace-fail \
+        "\"$out/lib/crossmacro/CrossMacro.UI\"" \
+        "\"$out/lib/crossmacro/.CrossMacro.UI-wrapped\""
 
-    mkdir -p $out/bin
-    ln -sf $out/bin/CrossMacro.UI $out/bin/crossmacro
+    # Point bin/ entries at the lib/ wrapper
+    rm -f $out/bin/crossmacro
+    ln -s $out/lib/crossmacro/CrossMacro.UI $out/bin/CrossMacro.UI
+    ln -s $out/bin/CrossMacro.UI $out/bin/crossmacro
   '';
 
   passthru.updateScript = nix-update-script { };
