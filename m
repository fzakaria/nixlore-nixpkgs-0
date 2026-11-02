From: "Pascal Bach" <pascal.bach@siemens.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sonarqube-cli: fix libsecret for auth login
Date: Mon, 02 Nov 2026 09:52:12 +0000
Message-ID: <582167.patch.db0232d0bb28@nixpkgs.nixlore.dev>
In-Reply-To: <582167@nixpkgs.nixlore.dev>
References: <582167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582167/commits/db0232d0bb280354d09dd8edaf0b4630328c302e
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sonarqube-cli/package.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/by-name/so/sonarqube-cli/package.nix b/pkgs/by-name/so/sonarqube-cli/package.nix
index 0b5ebff466de..618733373f2d 100644
--- a/pkgs/by-name/so/sonarqube-cli/package.nix
+++ b/pkgs/by-name/so/sonarqube-cli/package.nix
@@ -3,8 +3,17 @@
   stdenv,
   fetchurl,
   autoPatchelfHook,
+  makeBinaryWrapper,
+  glib,
+  libsecret,
 }:
 
+let
+  libPath = lib.makeLibraryPath [
+    libsecret
+    glib
+  ];
+in
 stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
 
@@ -35,6 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     autoPatchelfHook
+    makeBinaryWrapper
   ];
 
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
@@ -57,6 +67,14 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  # The binary dlopen()s libsecret-1.so.0, libgobject-2.0.so.0 and
+  # libglib-2.0.so.0 for keychain storage. Patching the ELF (RPATH/NEEDED)
+  # corrupts the Bun payload, so expose them via LD_LIBRARY_PATH.
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    wrapProgram $out/bin/sonar \
+      --prefix LD_LIBRARY_PATH : ${libPath}
+  '';
+
   doInstallCheck = true;
   installCheckPhase = ''
     runHook preInstallCheck
