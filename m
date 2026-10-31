From: "Onni Hakala" <onni@flaky.build>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] container: 1.5.0 -> 1.6.1
Date: Sat, 31 Oct 2026 19:06:07 +0000
Message-ID: <581500.patch.cd68a075442a@nixpkgs.nixlore.dev>
In-Reply-To: <581500@nixpkgs.nixlore.dev>
References: <581500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581500/commits/cd68a075442ae3a0189c5976e7225c3b241f9dcf
X-GitHub-Login: onnimonni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.6.0 renamed the k8s plugin to cluster and added the build and builder
plugins, whose executables (container-build, container-builder) are
installed under a different name, so plugins now map to their executable
and source directory, matching upstream's `make install`.

Changelog: https://github.com/apple/container/releases/tag/1.6.1
---
 pkgs/by-name/co/container/package.nix | 51 ++++++++++++++++++++-------
 1 file changed, 38 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/co/container/package.nix b/pkgs/by-name/co/container/package.nix
index b9abb47b07dd..481797bc582e 100644
--- a/pkgs/by-name/co/container/package.nix
+++ b/pkgs/by-name/co/container/package.nix
@@ -20,23 +20,48 @@
 }:
 
 let
+  # Plugin directory name -> SwiftPM executable and source directory under Sources/Plugins,
+  # matching the layout of upstream's `make install`
   plugins = {
-    container-runtime-linux = "RuntimeLinux";
-    container-network-vmnet = "NetworkVmnet";
-    container-core-images = "CoreImages";
-    machine-apiserver = "MachineAPIServer";
-    k8s = "K8s";
+    container-runtime-linux = {
+      executable = "container-runtime-linux";
+      source = "RuntimeLinux";
+    };
+    container-network-vmnet = {
+      executable = "container-network-vmnet";
+      source = "NetworkVmnet";
+    };
+    container-core-images = {
+      executable = "container-core-images";
+      source = "CoreImages";
+    };
+    machine-apiserver = {
+      executable = "machine-apiserver";
+      source = "MachineAPIServer";
+    };
+    cluster = {
+      executable = "cluster";
+      source = "Cluster";
+    };
+    build = {
+      executable = "container-build";
+      source = "ContainerBuild";
+    };
+    builder = {
+      executable = "container-builder";
+      source = "ContainerBuilder";
+    };
   };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "container";
-  version = "1.5.0";
+  version = "1.6.1";
 
   src = fetchFromGitHub {
     owner = "apple";
     repo = "container";
     tag = finalAttrs.version;
-    hash = "sha256-RJBtzWD/jTobi5VmwivInxpRFDAQ7MrHW2e3CNUxE1k=";
+    hash = "sha256-2CKREVTZvXIrGtmgj84Wnrg6ML4Bm5aAF0SPuAqEh9I=";
   };
 
   nativeBuildInputs = [
@@ -59,7 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   swiftpmDeps = fetchSwiftPMDeps {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-pKk4/AGmtumu/+JZmTIIqXiGw3zRGD79duIgteIVS+4=";
+    hash = "sha256-g2ZdIqfcNGFpRS9aN6zoB3dmm1SKzApYWwsFtrJDT8M=";
   };
 
   # Sources/Plugins/MachineAPIServer/Resources/{init,create-user.sh}
@@ -81,12 +106,12 @@ stdenv.mkDerivation (finalAttrs: {
     install -Dm755 "$binPath/container" "$out/bin/container"
     install -Dm755 "$binPath/container-apiserver" "$out/bin/container-apiserver"
     ${lib.concatStringsSep "\n" (
-      lib.mapAttrsToList (name: directory: ''
+      lib.mapAttrsToList (name: plugin: ''
         pluginDir="$out/libexec/container/plugins/${name}"
-        install -Dm755 "$binPath/${name}" "$pluginDir/bin/${name}"
-        install -Dm644 Sources/Plugins/${directory}/config.toml "$pluginDir/config.toml"
-        if [ -d Sources/Plugins/${directory}/Resources ]; then
-          cp -R Sources/Plugins/${directory}/Resources "$pluginDir/resources"
+        install -Dm755 "$binPath/${plugin.executable}" "$pluginDir/bin/${name}"
+        install -Dm644 Sources/Plugins/${plugin.source}/config.toml "$pluginDir/config.toml"
+        if [ -d Sources/Plugins/${plugin.source}/Resources ]; then
+          cp -R Sources/Plugins/${plugin.source}/Resources "$pluginDir/resources"
         fi
       '') plugins
     )}
