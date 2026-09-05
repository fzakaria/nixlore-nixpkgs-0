From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_yarr:_2.6_=E2=86=92_2.8?=
Date: Sat, 05 Sep 2026 17:29:12 +0000
Message-ID: <560264.patch.7c9019aead21@nixpkgs.nixlore.dev>
In-Reply-To: <560264@nixpkgs.nixlore.dev>
References: <560264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560264/commits/7c9019aead21e3acc303e22e0ba8438613dbbae3
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yarr/package.nix | 27 ++++++++++++++++++++++++---
 1 file changed, 24 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yarr/package.nix b/pkgs/by-name/ya/yarr/package.nix
index e659fa62f305..61a67c0ca872 100644
--- a/pkgs/by-name/ya/yarr/package.nix
+++ b/pkgs/by-name/ya/yarr/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   buildGoModule,
+  buildNpmPackage,
   fetchFromGitHub,
   versionCheckHook,
   nix-update-script,
@@ -10,15 +11,30 @@
 
 buildGoModule (finalAttrs: {
   pname = "yarr";
-  version = "2.6";
+  version = "2.8";
 
   src = fetchFromGitHub {
     owner = "nkanaev";
     repo = "yarr";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-D/049qH6CFNL7MY5e54guA9i84pbAwGf2UPHnVQWCkU=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-9JzwuDaU/dV9SXBL5cAiDl0lehfFZMnClYS94dlUh88=";
   };
 
+  assets = buildNpmPackage {
+    pname = "${finalAttrs.pname}-assets";
+    inherit (finalAttrs) version src;
+    npmDepsHash = "sha256-1WUzvlllmQhtJ2k2rw+SzBu5ktwIFaATMSNZWq9EU0k=";
+    installPhase = ''
+      runHook preInstall
+      cp -r src/assets/static "$out"
+      runHook postInstall
+    '';
+  };
+
+  postPatch = ''
+    cp ${finalAttrs.assets}/bundle.{css,js} src/assets/static
+  '';
+
   vendorHash = null;
 
   ldflags = [
@@ -31,16 +47,21 @@ buildGoModule (finalAttrs: {
   tags = [
     "sqlite_foreign_keys"
     "sqlite_json"
+    "sqlite_fts5"
   ];
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
+  checkFlags = [ "-short" ]; # skip docker tests
+
   passthru = {
     updateScript = nix-update-script { };
     tests = lib.optionalAttrs stdenv.hostPlatform.isLinux nixosTests.yarr;
   };
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Yet another rss reader";
     mainProgram = "yarr";
