From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fluux-messenger: 0.17.4 -> 0.18.1
Date: Fri, 30 Oct 2026 21:48:28 +0000
Message-ID: <577369.c6534193487@nixpkgs.nixlore.dev>
In-Reply-To: <577369@nixpkgs.nixlore.dev>
References: <577369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577369#issuecomment-6534193487
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built on aarch64-linux but not aarch64-darwin. Here's a patch Sol worked out
```diff
commit 85c16610f51e99edd0989a7249901248960e6813
Author: Adam C. Stephens <adam@valkor.net>
Date:   Fri Oct 30 16:38:17 2026 -0400

    fluux-messenger: fix macos share extension bundling
    
    Assisted-By: OpenAI GPT-6.1 Sol high in omp/18.13.1

diff --git a/pkgs/by-name/fl/fluux-messenger/package.nix b/pkgs/by-name/fl/fluux-messenger/package.nix
index 3f840fa2e01b..a6eff1c14cf6 100644
--- a/pkgs/by-name/fl/fluux-messenger/package.nix
+++ b/pkgs/by-name/fl/fluux-messenger/package.nix
@@ -15,6 +15,7 @@
   wrapGAppsHook3,
   autoPatchelfHook,
   nix-update-script,
+  swift,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -44,6 +45,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   postPatch = ''
     substituteInPlace ${finalAttrs.cargoRoot}/Cargo.toml \
       --replace-fail 'swift-rs = { git = ' '# swift-rs = { git = '
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace ${finalAttrs.cargoRoot}/tauri.macos.conf.json \
+      --replace-fail 'node scripts/tauri-macos-share.mjs' 'node apps/fluux/scripts/tauri-macos-share.mjs'
+    substituteInPlace apps/fluux/scripts/tauri-macos-share.mjs \
+      --replace-fail "run('/usr/bin/xcrun', ['swiftc'," "run('swiftc', [" \
+      --replace-fail "run('/usr/bin/xcrun', ['lipo'," "run('lipo', ["
   '';
 
   cargoHash = "sha256-BEhToIykuf4ZMHlYETzZ3hdaVcjbp25FLSflLawcj6s=";
@@ -54,6 +62,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     npmHooks.npmConfigHook
     pkg-config
   ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ swift ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     wrapGAppsHook3
     autoPatchelfHook
@@ -78,6 +87,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   preInstall = "pushd $buildAndTestSubdir";
   postInstall = "popd";
 
+  # Stripping the Share Extension executable invalidates its bundle signature.
+  stripExclude = lib.optionals stdenv.hostPlatform.isDarwin [ "FluuxShare" ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
```
