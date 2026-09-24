From: "4evy" <git@evy.pink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] container: 1.1.0 -> 1.5.0, build from source
Date: Thu, 24 Sep 2026 15:30:40 +0000
Message-ID: <566547.patch.818407823cce@nixpkgs.nixlore.dev>
In-Reply-To: <566547@nixpkgs.nixlore.dev>
References: <566547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566547/commits/818407823cce3ed88e0f0b543c9a82d37472f56a
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/apple/container/compare/1.1.0...1.5.0
Changelog: https://github.com/apple/container/releases/tag/1.5.0
---
 pkgs/by-name/co/container/package.nix | 130 +++++++++++++++++++-------
 1 file changed, 96 insertions(+), 34 deletions(-)

diff --git a/pkgs/by-name/co/container/package.nix b/pkgs/by-name/co/container/package.nix
index e084654d9ce8..352dcefb5838 100644
--- a/pkgs/by-name/co/container/package.nix
+++ b/pkgs/by-name/co/container/package.nix
@@ -1,64 +1,127 @@
 {
   lib,
-  stdenvNoCC,
-  fetchurl,
+  stdenv,
+  fetchFromGitHub,
+  swift,
+  swiftpm,
+  fetchSwiftPMDeps,
+  apple-sdk_26,
+  darwinMinVersionHook,
   libarchive,
-  xar,
+  zlib,
+  bzip2,
+  xz,
+  libiconv,
   installShellFiles,
-  makeWrapper,
+  makeBinaryWrapper,
+  rcodesign,
   versionCheckHook,
   nix-update-script,
 }:
 
-stdenvNoCC.mkDerivation (finalAttrs: {
+let
+  plugins = {
+    container-runtime-linux = "RuntimeLinux";
+    container-network-vmnet = "NetworkVmnet";
+    container-core-images = "CoreImages";
+    machine-apiserver = "MachineAPIServer";
+    k8s = "K8s";
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
   pname = "container";
-  version = "1.1.0";
+  version = "1.5.0";
 
-  src = fetchurl {
-    url = "https://github.com/apple/container/releases/download/${finalAttrs.version}/container-${finalAttrs.version}-installer-signed.pkg";
-    hash = "sha256-DKHEKiJpwlV++x2CsbOKxVPmo6PaGxF5xDm87h59ZxQ=";
+  src = fetchFromGitHub {
+    owner = "apple";
+    repo = "container";
+    tag = finalAttrs.version;
+    hash = "sha256-RJBtzWD/jTobi5VmwivInxpRFDAQ7MrHW2e3CNUxE1k=";
   };
 
   nativeBuildInputs = [
-    libarchive
-    xar
+    swift
+    swiftpm
     installShellFiles
-    makeWrapper
+    makeBinaryWrapper
+    rcodesign
   ];
 
-  dontUnpack = true;
+  buildInputs = [
+    apple-sdk_26
+    (darwinMinVersionHook "15.0")
+    libarchive
+    zlib
+    bzip2
+    xz
+    libiconv
+  ];
 
-  installPhase = ''
-    runHook preInstall
+  swiftpmDeps = fetchSwiftPMDeps {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-pKk4/AGmtumu/+JZmTIIqXiGw3zRGD79duIgteIVS+4=";
+  };
 
-    mkdir -p $out
-    xar -xf $src Payload
-    bsdtar --extract --file Payload --directory $out
+  # Sources/Plugins/MachineAPIServer/Resources/{init,create-user.sh}
+  # are copied into Linux guests and must retain /bin/sh
+  # macOS Nix store paths do not exist there
+  dontPatchShebangs = true;
 
-    runHook postInstall
-  '';
+  RELEASE_VERSION = finalAttrs.version;
+
+  # The release archive has no Git metadata
+  GIT_COMMIT = "unknown";
 
-  postInstall = lib.optionalString (stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform) ''
-    installShellCompletion --cmd ${finalAttrs.meta.mainProgram} \
-      --bash <($out/bin/${finalAttrs.meta.mainProgram} --generate-completion-script bash) \
-      --fish <($out/bin/${finalAttrs.meta.mainProgram} --generate-completion-script fish) \
-      --zsh <($out/bin/${finalAttrs.meta.mainProgram} --generate-completion-script zsh)
+  # SwiftPM's default installer does not provide upstream's plugin layout
+  installPhase = ''
+    runHook preInstall
+    binPath="$(swiftpmBinPath)"
+    install -Dm755 "$binPath/container" "$out/bin/container"
+    install -Dm755 "$binPath/container-apiserver" "$out/bin/container-apiserver"
+    ${lib.concatStringsSep "\n" (
+      lib.mapAttrsToList (name: directory: ''
+        pluginDir="$out/libexec/container/plugins/${name}"
+        install -Dm755 "$binPath/${name}" "$pluginDir/bin/${name}"
+        install -Dm644 Sources/Plugins/${directory}/config.toml "$pluginDir/config.toml"
+        if [ -d Sources/Plugins/${directory}/Resources ]; then
+          cp -R Sources/Plugins/${directory}/Resources "$pluginDir/resources"
+        fi
+      '') plugins
+    )}
+    runHook postInstall
   '';
 
   postFixup = ''
-    wrapProgram $out/bin/container \
-      --set-default CONTAINER_INSTALL_ROOT "$out"
-    wrapProgram $out/bin/container-apiserver \
-      --set-default CONTAINER_INSTALL_ROOT "$out"
+    for name in container-runtime-linux container-network-vmnet; do
+      rcodesign sign --entitlements-xml-file "signing/$name.entitlements" \
+        "$out/libexec/container/plugins/$name/bin/$name"
+    done
+    wrapProgram "$out/bin/container" --set-default CONTAINER_INSTALL_ROOT "$out"
+    wrapProgram "$out/bin/container-apiserver" --set-default CONTAINER_INSTALL_ROOT "$out"
+  ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    for shell in bash fish zsh; do
+      "$out/bin/container" --generate-completion-script "$shell" > "container.$shell"
+    done
+    installShellCompletion --cmd container \
+      --bash container.bash \
+      --fish container.fish \
+      --zsh container.zsh
   '';
 
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   doInstallCheck = true;
 
   passthru = {
-    updateScript = nix-update-script { };
+    # nix-update does not detect SwiftPM dependencies automatically
+    swiftpmVendor = finalAttrs.swiftpmDeps.vendorStaging;
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--custom-dep"
+        "swiftpmVendor"
+      ];
+    };
   };
 
   meta = {
@@ -72,6 +135,5 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       Br1ght0ne
     ];
     platforms = [ "aarch64-darwin" ];
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
 })
