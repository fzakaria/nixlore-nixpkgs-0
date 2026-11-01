From: "Saurabh" <jhanjeesaurabh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] codexbar: add Linux support
Date: Sun, 01 Nov 2026 00:44:53 +0000
Message-ID: <581605.patch.13ee15361d98@nixpkgs.nixlore.dev>
In-Reply-To: <581605@nixpkgs.nixlore.dev>
References: <581605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581605/commits/13ee15361d9849869ff13a6c17d0842c07ad69e4
X-GitHub-Login: Shrub24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build the Linux CLI from source with SwiftPM; the macOS app is still
the upstream release archive.

Sparkle is removed from the Linux manifest because it is a prebuilt
macOS binary target that SwiftPM would otherwise download. The
SweetCookieKit checkout is made writable because SwiftPM copies its
documentation resources with their read-only permissions. The resource
bundle and VERSION file are installed beside the executable, where the
CLI looks for them.

Assisted-by: Pi-Bolt (OpenAI gpt-6.1-sol)
---
 pkgs/by-name/co/codexbar/package.nix | 148 +++++++++++++++++++++------
 1 file changed, 118 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/co/codexbar/package.nix b/pkgs/by-name/co/codexbar/package.nix
index 8a152e518ea1..bb84ae02ee6c 100644
--- a/pkgs/by-name/co/codexbar/package.nix
+++ b/pkgs/by-name/co/codexbar/package.nix
@@ -1,44 +1,36 @@
 {
   lib,
+  stdenv,
   stdenvNoCC,
   fetchurl,
-  nix-update-script,
+  fetchFromGitHub,
+  fetchSwiftPMDeps,
   makeWrapper,
   unzip,
+  swift,
+  swiftpm,
+  sqlite,
+  versionCheckHook,
+  writeShellScript,
+  nix-update,
+  jq,
+  common-updater-scripts,
 }:
 
-stdenvNoCC.mkDerivation (finalAttrs: {
+let
   pname = "codexbar";
   version = "0.76.0";
-  __structuredAttrs = true;
-  strictDeps = true;
 
-  src = fetchurl {
-    url = "https://github.com/steipete/CodexBar/releases/download/v${finalAttrs.version}/CodexBar-macos-universal-${finalAttrs.version}.zip";
-    hash = "sha256-abKC78odg8FNhK1nzsW55PmM/qHORuAO+QJ5LsWCp6Q=";
-  };
-
-  sourceRoot = ".";
-
-  nativeBuildInputs = [
-    makeWrapper
-    unzip
-  ];
-
-  installPhase = ''
-    runHook preInstall
+  passthru.updateScript = writeShellScript "update-codexbar" ''
+    set -euo pipefail
 
-    mkdir -p $out/Applications
-    cp -r CodexBar.app $out/Applications
-    makeWrapper $out/Applications/CodexBar.app/Contents/MacOS/CodexBar $out/bin/codexbar
-
-    runHook postInstall
+    ${lib.getExe nix-update} codexbar --system x86_64-linux --custom-dep swiftpmVendor
+    version=$(nix eval --raw --file . codexbar.version)
+    url=$(nix eval --raw --file . codexbar.src.url --system aarch64-darwin)
+    hash=$(nix store prefetch-file --json "$url" | ${lib.getExe jq} --raw-output .hash)
+    ${lib.getExe' common-updater-scripts "update-source-version"} codexbar "$version" "$hash" --system=aarch64-darwin --ignore-same-version --ignore-same-hash
   '';
 
-  passthru.updateScript = nix-update-script {
-    extraArgs = [ "--url=https://github.com/steipete/CodexBar" ];
-  };
-
   meta = {
     description = "Show usage stats for AI coding-provider limits";
     homepage = "https://codex.bar/";
@@ -47,8 +39,104 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       Br1ght0ne
       kinnrai
     ];
-    platforms = lib.platforms.darwin;
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    platforms = lib.platforms.darwin ++ [
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
     mainProgram = "codexbar";
   };
-})
+in
+if stdenvNoCC.hostPlatform.isDarwin then
+  stdenvNoCC.mkDerivation (finalAttrs: {
+    inherit pname version passthru;
+    __structuredAttrs = true;
+    strictDeps = true;
+
+    src = fetchurl {
+      url = "https://github.com/steipete/CodexBar/releases/download/v${finalAttrs.version}/CodexBar-macos-universal-${finalAttrs.version}.zip";
+      hash = "sha256-abKC78odg8FNhK1nzsW55PmM/qHORuAO+QJ5LsWCp6Q=";
+    };
+
+    sourceRoot = ".";
+
+    nativeBuildInputs = [
+      makeWrapper
+      unzip
+    ];
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/Applications
+      cp -r CodexBar.app $out/Applications
+      makeWrapper $out/Applications/CodexBar.app/Contents/MacOS/CodexBar $out/bin/codexbar
+
+      runHook postInstall
+    '';
+
+    meta = meta // {
+      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    };
+  })
+else
+  stdenv.mkDerivation (finalAttrs: {
+    inherit pname version meta;
+    __structuredAttrs = true;
+    strictDeps = true;
+
+    src = fetchFromGitHub {
+      owner = "steipete";
+      repo = "CodexBar";
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-8zRvGTtxMxzz3Pkj4FWtJWAIAPV3auCKxaWC9ITqwhI=";
+    };
+
+    swiftpmDeps = fetchSwiftPMDeps {
+      inherit (finalAttrs) pname version src;
+      hash = "sha256-VqleMLzhrt/1zNcx29YpRx1746zJJScW6Wnx3B+xors=";
+    };
+
+    postPatch = ''
+      # Sparkle is a prebuilt macOS-only binary target
+      sed -i '/github\.com\/sparkle-project\/Sparkle"/d' Package.swift
+
+      # SwiftPM copies SweetCookieKit's resources with their read-only permissions
+      rm Packages
+      mkdir Packages
+      ln -s $swiftpmDeps/Packages/* Packages/
+      rm Packages/SweetCookieKit
+      cp -r --no-preserve=mode $swiftpmDeps/Packages/SweetCookieKit Packages/
+    '';
+
+    nativeBuildInputs = [
+      swift
+      swiftpm
+    ];
+
+    buildInputs = [ sqlite ];
+
+    swiftpmFlags = [
+      "--product"
+      "CodexBarCLI"
+    ];
+
+    installPhase = ''
+      runHook preInstall
+
+      binPath="$(swiftpmBinPath)"
+      install -Dm755 "$binPath/CodexBarCLI" $out/libexec/codexbar/codexbar
+      cp -r "$binPath/CodexBar_CodexBarCore.bundle" $out/libexec/codexbar/
+      echo ${finalAttrs.version} > $out/libexec/codexbar/VERSION
+      mkdir -p $out/bin
+      ln -s ../libexec/codexbar/codexbar $out/bin/codexbar
+
+      runHook postInstall
+    '';
+
+    nativeInstallCheckInputs = [ versionCheckHook ];
+    doInstallCheck = true;
+
+    passthru = passthru // {
+      swiftpmVendor = finalAttrs.swiftpmDeps.vendorStaging;
+    };
+  })
