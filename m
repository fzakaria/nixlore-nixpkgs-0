From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] artalk: switch to finalAttrs; split frontend package
Date: Sat, 25 Jul 2026 10:00:12 +0000
Message-ID: <545556.patch.b06abb1a820c@nixpkgs.nixlore.dev>
In-Reply-To: <545556@nixpkgs.nixlore.dev>
References: <545556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545556/commits/b06abb1a820ccb5e60df1817473e9e6c7be51cc4
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/artalk/frontend.nix | 52 +++++++++++++++++++++
 pkgs/by-name/ar/artalk/package.nix  | 72 +++++------------------------
 2 files changed, 64 insertions(+), 60 deletions(-)
 create mode 100644 pkgs/by-name/ar/artalk/frontend.nix

diff --git a/pkgs/by-name/ar/artalk/frontend.nix b/pkgs/by-name/ar/artalk/frontend.nix
new file mode 100644
index 000000000000..06a994fe568a
--- /dev/null
+++ b/pkgs/by-name/ar/artalk/frontend.nix
@@ -0,0 +1,52 @@
+{
+  stdenvNoCC,
+  nodejs,
+  pnpmConfigHook,
+  pnpm_10,
+  fetchPnpmDeps,
+
+  artalk,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "${artalk.pname}-frontend";
+
+  inherit (artalk) src version;
+
+  nativeBuildInputs = [
+    nodejs
+    pnpmConfigHook
+    pnpm_10
+  ];
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    pnpm = pnpm_10;
+    fetcherVersion = 4;
+    hash = "sha256-RSz/bx8/BAqLZH3/yQ6/H/nnwGvcCg8EzIEJ4/xkQgQ=";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    pnpm build:all
+    pnpm build:auth
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{dist/{i18n,plugins},sidebar}
+
+    # dist
+    cp ./ui/artalk/dist/{Artalk,ArtalkLite}.{css,js} $out/dist
+    cp ./ui/artalk/dist/i18n/*.js $out/dist/i18n
+    cp ./ui/plugin-*/dist/*.js $out/dist/plugins
+
+    # sidebar
+    cp -r ./ui/artalk-sidebar/dist/* $out/sidebar
+
+    runHook postInstall
+  '';
+})
diff --git a/pkgs/by-name/ar/artalk/package.nix b/pkgs/by-name/ar/artalk/package.nix
index 335492c06806..1735181981c3 100644
--- a/pkgs/by-name/ar/artalk/package.nix
+++ b/pkgs/by-name/ar/artalk/package.nix
@@ -1,84 +1,33 @@
 {
   lib,
   buildGoModule,
+  callPackage,
   fetchFromGitHub,
-  nodejs,
-  pnpm_10,
-  fetchPnpmDeps,
-  pnpmConfigHook,
   installShellFiles,
   versionCheckHook,
   stdenv,
   nixosTests,
 }:
 
-let
+buildGoModule (finalAttrs: {
   pname = "artalk";
   version = "2.9.1";
 
   src = fetchFromGitHub {
     owner = "ArtalkJS";
     repo = "artalk";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-gzagE3muNpX/dwF45p11JAN9ElsGXNFQ3fCvF1QhvdU=";
   };
 
-  frontend = stdenv.mkDerivation (finalAttrs: {
-    pname = "${pname}-frontend";
-
-    inherit src version;
-
-    nativeBuildInputs = [
-      nodejs
-      pnpmConfigHook
-      pnpm_10
-    ];
-
-    pnpmDeps = fetchPnpmDeps {
-      inherit (finalAttrs) pname version src;
-      pnpm = pnpm_10;
-      fetcherVersion = 4;
-      hash = "sha256-RSz/bx8/BAqLZH3/yQ6/H/nnwGvcCg8EzIEJ4/xkQgQ=";
-    };
-
-    buildPhase = ''
-      runHook preBuild
-
-      pnpm build:all
-      pnpm build:auth
-
-      runHook postBuild
-    '';
-
-    installPhase = ''
-      runHook preInstall
-
-      mkdir -p $out/{dist/{i18n,plugins},sidebar}
-
-      # dist
-      cp ./ui/artalk/dist/{Artalk,ArtalkLite}.{css,js} $out/dist
-      cp ./ui/artalk/dist/i18n/*.js $out/dist/i18n
-      cp ./ui/plugin-*/dist/*.js $out/dist/plugins
-
-      # sidebar
-      cp -r ./ui/artalk-sidebar/dist/* $out/sidebar
-
-      runHook postInstall
-    '';
-  });
-in
-buildGoModule {
-  inherit src pname version;
-
   vendorHash = "sha256-oAqYQzOUjly97H5L5PQ9I2SO2KqiUVxdJA+eoPrHD6Q=";
 
   ldflags = [
     "-s"
-    "-w"
   ];
 
-  preBuild = ''
-    cp -r ${frontend}/* ./public
+  preConfigure = ''
+    cp -r ${finalAttrs.passthru.frontend}/* ./public
   '';
 
   nativeBuildInputs = [ installShellFiles ];
@@ -94,16 +43,19 @@ buildGoModule {
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "-v";
 
-  passthru.tests = {
-    inherit (nixosTests) artalk;
+  passthru = {
+    tests = {
+      inherit (nixosTests) artalk;
+    };
+    frontend = callPackage ./frontend.nix { artalk = finalAttrs.finalPackage; };
   };
 
   meta = {
     description = "Self-hosted comment system";
     homepage = "https://github.com/ArtalkJS/Artalk";
-    changelog = "https://github.com/ArtalkJS/Artalk/releases/tag/v${version}";
+    changelog = "https://github.com/ArtalkJS/Artalk/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ moraxyc ];
     mainProgram = "artalk";
   };
-}
+})
