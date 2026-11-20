From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] autobrr: clean up
Date: Fri, 20 Nov 2026 18:28:13 +0000
Message-ID: <590949.patch.526187fd17fa@nixpkgs.nixlore.dev>
In-Reply-To: <590949@nixpkgs.nixlore.dev>
References: <590949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590949/commits/526187fd17fa3eab14d2f71707c11670610f4a14
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autobrr/package.nix | 132 ++++++++++++++--------------
 1 file changed, 64 insertions(+), 68 deletions(-)

diff --git a/pkgs/by-name/au/autobrr/package.nix b/pkgs/by-name/au/autobrr/package.nix
index 4d31d1b4e47f..24c9949a4357 100644
--- a/pkgs/by-name/au/autobrr/package.nix
+++ b/pkgs/by-name/au/autobrr/package.nix
@@ -1,105 +1,101 @@
 {
-  lib,
-  stdenv,
-  buildGo127Module,
+  buildGoModule,
   fetchFromGitHub,
-  stdenvNoCC,
+  fetchPnpmDeps,
+  lib,
   nix-update-script,
   nixosTests,
-  nodejs,
-  pnpm_11,
-  fetchPnpmDeps,
+  nodejs-slim_24,
+  pnpmBuildHook,
   pnpmConfigHook,
+  pnpm_11,
+  stdenvNoCC,
   versionCheckHook,
 }:
-
 let
+  nodejs-slim = nodejs-slim_24;
+  pnpm = pnpm_11.override { inherit nodejs-slim; };
+in
+buildGoModule (finalAttrs: {
   pname = "autobrr";
   version = "1.90.0";
+
   src = fetchFromGitHub {
     owner = "autobrr";
     repo = "autobrr";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-Her0vuexuxzeW/cVLLQUMSTQVbMnOP0tkJRfqg0ZkL0=";
   };
 
-  autobrr-web = stdenvNoCC.mkDerivation {
-    pname = "${pname}-web";
-    inherit src version;
-
-    nativeBuildInputs = [
-      nodejs
-      pnpmConfigHook
-      pnpm_11
-    ];
-
-    sourceRoot = "${src.name}/web";
-
-    pnpmDeps = fetchPnpmDeps {
-      inherit (autobrr-web)
-        pname
-        version
-        src
-        sourceRoot
-        ;
-      pnpm = pnpm_11;
-      fetcherVersion = 4;
-      hash = "sha256-W9AyLENbaWICgEwWGsgYGWxkXl6eBw1NmgeghVR207c=";
-    };
-
-    postBuild = ''
-      pnpm run build
-    '';
-
-    installPhase = ''
-      cp -r dist $out
-    '';
-  };
-in
-buildGo127Module (finalAttrs: {
-  inherit
-    pname
-    version
-    src
-    ;
-
   vendorHash = "sha256-97U3ZOJK/3klKxV8L68Ul6DvFQN1Ow/igtUE94DAfD0=";
 
+  excludedPackages = [
+    "test/mockdiscord"
+    "test/mockindexer"
+  ];
+
   preBuild = ''
-    cp -r ${finalAttrs.passthru.autobrr-web}/* web/dist
+    cp -rT ${finalAttrs.passthru.web} web/dist
   '';
 
   ldflags = [
+    "-s"
     "-X main.version=${finalAttrs.version}"
-    "-X main.commit=${src.tag}"
   ];
 
-  # In darwin, tests try to access /etc/protocols, which is not permitted.
-  doCheck = !stdenv.hostPlatform.isDarwin;
-  doInstallCheck = !stdenv.hostPlatform.isDarwin;
-
-  nativeInstallCheckInputs = [
-    versionCheckHook
+  checkFlags = lib.optionals stdenvNoCC.hostPlatform.isDarwin [
+    # stats /etc/passwd, which the darwin sandbox denies
+    "-skip=^TestIsOwnedByCurrentUser_OtherUser$"
   ];
-  versionCheckProgram = "${placeholder "out"}/bin/autobrrctl";
+
+  __darwinAllowLocalNetworking = true;
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "version";
 
   passthru = {
-    inherit autobrr-web;
-    updateScript = nix-update-script {
-      extraArgs = [
-        "--subpackage"
-        "autobrr-web"
+    tests = { inherit (nixosTests) autobrr; };
+    updateScript = nix-update-script { extraArgs = [ "--subpackage=web" ]; };
+    web = stdenvNoCC.mkDerivation (finalAttrs': {
+      pname = "${finalAttrs.pname}-web";
+      inherit (finalAttrs) version src;
+
+      sourceRoot = "${finalAttrs'.src.name}/web";
+
+      nativeBuildInputs = [
+        nodejs-slim
+        pnpm
+        pnpmBuildHook
+        pnpmConfigHook
       ];
-    };
-    tests.testService = nixosTests.autobrr;
+
+      pnpmDeps = fetchPnpmDeps {
+        inherit (finalAttrs')
+          pname
+          version
+          src
+          sourceRoot
+          ;
+        inherit pnpm;
+        fetcherVersion = 5;
+        hash = "sha256-JYD+zmxx/kWijYjwHpjLeMgH/Lk61R/3xpgxVtjN+EI=";
+      };
+
+      installPhase = ''
+        runHook preInstall
+        cp -r dist "$out"
+        runHook postInstall
+      '';
+    });
   };
 
   meta = {
-    description = "Modern, easy to use download automation for torrents and usenet";
-    license = lib.licenses.gpl2Plus;
+    description = "Download automation for torrents and usenet";
     homepage = "https://autobrr.com/";
-    changelog = "https://autobrr.com/release-notes/v${finalAttrs.version}";
+    changelog = "https://github.com/autobrr/autobrr/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl2Plus;
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
     maintainers = with lib.maintainers; [
       av-gal
       connor-grady
