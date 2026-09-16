From: "Lucas Zhuang" <lucaszhuang1210@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zeroclaw: include zerocode terminal interface
Date: Wed, 16 Sep 2026 08:50:24 +0000
Message-ID: <563820.patch.5d6eee547a59@nixpkgs.nixlore.dev>
In-Reply-To: <563820@nixpkgs.nixlore.dev>
References: <563820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563820/commits/5d6eee547a59b57392e99130b8374aac426b36fe
X-GitHub-Login: lucaszhuang1210
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build and test the zerocode workspace member alongside the daemon.
Install both executables together to preserve the sibling daemon lookup.

Provide which for clipboard-tool discovery and its unit test, using
makeBinaryWrapper for the runtime PATH. Keep the existing daemon
version check.

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/ze/zeroclaw/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/ze/zeroclaw/package.nix b/pkgs/by-name/ze/zeroclaw/package.nix
index 906ed02cd0b1..7f31ef76f098 100644
--- a/pkgs/by-name/ze/zeroclaw/package.nix
+++ b/pkgs/by-name/ze/zeroclaw/package.nix
@@ -12,6 +12,8 @@
   gitMinimal,
   jq,
   versionCheckHook,
+  makeBinaryWrapper,
+  which,
   nix-update-script,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -27,6 +29,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-Pycl0MMyxWtfcssoFhvDT4UQJuVVBDNzN536eBFlND4=";
 
+  # zerocode is a separate workspace member and expects the daemon beside it.
+  cargoBuildFlags = [
+    "--package"
+    "zeroclawlabs"
+    "--package"
+    "zerocode"
+  ];
+  cargoTestFlags = finalAttrs.cargoBuildFlags;
+
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) src;
     sourceRoot = "${finalAttrs.src.name}/web";
@@ -50,6 +61,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     protobuf
     nodejs
     npmHooks.npmConfigHook
+    makeBinaryWrapper
   ];
 
   buildInputs = [
@@ -68,6 +80,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     writableTmpDirAsHomeHook
     gitMinimal
     jq
+    which
   ];
 
   # wiremock tests require socket binding, which is denied in the darwin sandbox
@@ -87,6 +100,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   postInstall = ''
     mkdir -p $out/bin/web
     cp -r web/dist $out/bin/web/dist
+    wrapProgram $out/bin/zerocode --prefix PATH : ${lib.makeBinPath [ which ]}
   '';
 
   doInstallCheck = true;
