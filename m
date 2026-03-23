From: "jthulhu" <jthulhu@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fmd-server: 1.13.0 -> 1.14.1
Date: Mon, 23 Mar 2026 13:50:42 +0000
Message-ID: <502650.patch.6c0eb16a329a@nixpkgs.nixlore.dev>
In-Reply-To: <502650@nixpkgs.nixlore.dev>
References: <502650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502650/commits/6c0eb16a329a5179c21faf831ac2b13e3ca8c559
X-GitHub-Login: jthulhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added jthulhu as a maintainer.
---
 pkgs/by-name/fm/fmd-server/package.nix | 118 ++++++++++++++++++-------
 1 file changed, 87 insertions(+), 31 deletions(-)

diff --git a/pkgs/by-name/fm/fmd-server/package.nix b/pkgs/by-name/fm/fmd-server/package.nix
index 824e4bf40cda..5ffd26968563 100644
--- a/pkgs/by-name/fm/fmd-server/package.nix
+++ b/pkgs/by-name/fm/fmd-server/package.nix
@@ -2,37 +2,93 @@
   lib,
   buildGoModule,
   fetchFromGitLab,
+  fetchPnpmDeps,
   nix-update-script,
+  nodejs,
+  pnpm,
+  pnpmConfigHook,
+  stdenv,
   versionCheckHook,
 }:
-let
-  version = "0.13.0";
-in
-buildGoModule {
-  pname = "fmd-server";
-  inherit version;
-  src = fetchFromGitLab {
-    owner = "fmd-foss";
-    repo = "fmd-server";
-    tag = "v${version}";
-    hash = "sha256-pIVsdoen45YWG/V8qW/DE/yet4o+8MqpVHgHh70Fty8=";
-  };
-
-  vendorHash = "sha256-d8QP6k7vEX0jBcpIMZymgOFYyKqGhND4Xa+mANg172s=";
-
-  nativeInstallCheckInputs = [ versionCheckHook ];
-  versionCheckProgramArg = "version";
-
-  doInstallCheck = true;
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Server to communicate with the FindMyDevice app and save the latest (encrypted) location";
-    homepage = "https://fmd-foss.org/";
-    downloadPage = "https://gitlab.com/fmd-foss/fmd-server";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ j0hax ];
-    teams = [ lib.teams.ngi ];
-    mainProgram = "fmd-server";
-  };
-}
+buildGoModule (
+  finalAttrs:
+  let
+    inherit (finalAttrs.finalPackage.passthru) ui;
+  in
+  {
+    pname = "fmd-server";
+    version = "0.14.1";
+    src = fetchFromGitLab {
+      owner = "fmd-foss";
+      repo = "fmd-server";
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-UmiYtriLC9qztv7nW+1tFpYv9I0NAOsApAJWP72OINg=";
+    };
+
+    pnpmDeps = fetchPnpmDeps {
+      inherit (ui) pname;
+      inherit pnpm;
+      sourceRoot = "${finalAttrs.src.name}/${ui.pnpmRoot}";
+      fetcherVersion = 3;
+      hash = "sha256-fgqNaFQ4+uJxXzDJJq+D0+EFaLaYR+WUzi5kGq5ezjs=";
+    };
+
+    vendorHash = "sha256-cFIg9mOSQbrYHW4kg4aTeTaF+gy1jNpAlg8qepb81Jc=";
+
+    nativeInstallCheckInputs = [ versionCheckHook ];
+    versionCheckProgramArg = "version";
+
+    doInstallCheck = true;
+    passthru.updateScript = nix-update-script { };
+
+    passthru.ui = stdenv.mkDerivation {
+      inherit (finalAttrs) version src pnpmDeps;
+      pname = "${finalAttrs.pname}-web-ui";
+
+      pnpmRoot = "web";
+      distRoot = "dist";
+
+      nativeBuildInputs = [
+        nodejs
+        pnpmConfigHook
+        pnpm
+      ];
+
+      buildPhase = ''
+        runHook preBuild
+
+        pushd web
+        pnpm build
+        popd
+
+        runHook postBuild
+      '';
+
+      installPhase = ''
+        runHook preInstall
+
+        mkdir -p "$out"
+        cp -r '${ui.pnpmRoot}/${ui.distRoot}' "$out"
+
+        runHook postInstall
+      '';
+    };
+
+    postUnpack = ''
+      cp -r ${ui}/${ui.distRoot} /build/source/web/
+    '';
+
+    meta = {
+      description = "Server to communicate with the FindMyDevice app and save the latest (encrypted) location";
+      homepage = "https://fmd-foss.org/";
+      downloadPage = "https://gitlab.com/fmd-foss/fmd-server";
+      license = lib.licenses.gpl3Plus;
+      maintainers = with lib.maintainers; [
+        j0hax
+        jthulhu
+      ];
+      teams = [ lib.teams.ngi ];
+      mainProgram = "fmd-server";
+    };
+  }
+)
