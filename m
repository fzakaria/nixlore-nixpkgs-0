From: "Sean Missingham" <sean@missingham.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] krunvm: fix Darwin support
Date: Sun, 13 Sep 2026 01:59:59 +0000
Message-ID: <562743.patch.dc30aa17a7d1@nixpkgs.nixlore.dev>
In-Reply-To: <562743@nixpkgs.nixlore.dev>
References: <562743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562743/commits/dc30aa17a7d1eeeca4f011c2ed9497b61db4be43
X-GitHub-Login: smissingham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Use libkrun-efi on aarch64-darwin and include its supported platforms.
- Fix macOS entitlement typo
- Use vfs storage driver on Darwin.

Assisted-by: OpenCode 1.18.20 using GPT-6 Astra Fast
Co-authored-by: Quinn Edenfield <quinn@qeden.dev>
---
 pkgs/by-name/kr/krunvm/package.nix | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/kr/krunvm/package.nix b/pkgs/by-name/kr/krunvm/package.nix
index ccc5c7e136c3..e1b286ef55c0 100644
--- a/pkgs/by-name/kr/krunvm/package.nix
+++ b/pkgs/by-name/kr/krunvm/package.nix
@@ -10,10 +10,14 @@
   darwin,
   libiconv,
   libkrun,
+  libkrun-efi,
   makeWrapper,
   rustc,
 }:
 
+let
+  libkrun' = if stdenv.hostPlatform.isDarwin then libkrun-efi else libkrun;
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "krunvm";
   version = "0.2.6";
@@ -43,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.sigtool ];
 
   buildInputs = [
-    libkrun
+    libkrun'
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     libiconv
@@ -55,6 +59,12 @@ stdenv.mkDerivation (finalAttrs: {
     # do not pollute etc
     substituteInPlace src/utils.rs \
       --replace-fail "etc/containers" "share/krunvm/containers"
+
+    # Fix upstream typo so macOS accepts the library-validation entitlement.
+    ${lib.optionalString stdenv.hostPlatform.isDarwin ''
+      substituteInPlace krunvm.entitlements \
+        --replace-fail "disable-library-validationr" "disable-library-validation"
+    ''}
   '';
 
   postInstall = ''
@@ -69,15 +79,19 @@ stdenv.mkDerivation (finalAttrs: {
 
   postFixup = ''
     wrapProgram $out/bin/krunvm \
-      --prefix PATH : ${lib.makeBinPath [ buildah ]}
+      --prefix PATH : ${lib.makeBinPath [ buildah ]} \
+      ${lib.optionalString stdenv.hostPlatform.isDarwin "--set STORAGE_DRIVER vfs"}
   '';
 
   meta = {
     description = "CLI-based utility for creating microVMs from OCI images";
     homepage = "https://github.com/libkrun/krunvm";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ nickcao ];
-    platforms = libkrun.meta.platforms;
+    maintainers = with lib.maintainers; [
+      nickcao
+      smissingham
+    ];
+    platforms = lib.unique (libkrun.meta.platforms ++ libkrun-efi.meta.platforms);
     mainProgram = "krunvm";
   };
 })
