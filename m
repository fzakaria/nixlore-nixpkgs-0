From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] picoclaw: add picoclaw-launcher frontend
Date: Mon, 22 Jun 2026 10:57:11 +0000
Message-ID: <534211.patch.82e2f3b1774a@nixpkgs.nixlore.dev>
In-Reply-To: <534211@nixpkgs.nixlore.dev>
References: <534211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534211/commits/82e2f3b1774a51018f1c842b7a989b1a162be6f6
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picoclaw/frontend.nix | 48 +++++++++++++++++++++++++++
 pkgs/by-name/pi/picoclaw/package.nix  | 16 +++++++++
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/pi/picoclaw/frontend.nix

diff --git a/pkgs/by-name/pi/picoclaw/frontend.nix b/pkgs/by-name/pi/picoclaw/frontend.nix
new file mode 100644
index 000000000000..f202d17d1d18
--- /dev/null
+++ b/pkgs/by-name/pi/picoclaw/frontend.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildNpmPackage,
+  picoclaw,
+
+  fetchPnpmDeps,
+  nodejs,
+  pnpmConfigHook,
+  pnpm_10,
+}:
+let
+  pnpm = pnpm_10;
+in
+buildNpmPackage (finalAttrs: {
+  pname = "picoclaw-launcher-frontend";
+  inherit (picoclaw) src version;
+
+  sourceRoot = "${finalAttrs.src.name}/web/frontend";
+
+  nativeBuildInputs = [
+    nodejs
+    pnpm
+  ];
+
+  npmDeps = null;
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      sourceRoot
+      ;
+    inherit pnpm;
+    fetcherVersion = 4;
+    hash = "sha256-ECZBq/miLE9dkEOx8e8WI68tI0HBb+iFVeztwMVeeKw=";
+  };
+  npmConfigHook = pnpmConfigHook;
+
+  installPhase = ''
+    runHook preInstall
+
+    cp -r dist $out
+
+    runHook postInstall
+  '';
+
+  meta = lib.removeAttrs picoclaw.meta [ "mainProgram" ];
+})
diff --git a/pkgs/by-name/pi/picoclaw/package.nix b/pkgs/by-name/pi/picoclaw/package.nix
index 4f5e81ba43ea..104b1d2093d4 100644
--- a/pkgs/by-name/pi/picoclaw/package.nix
+++ b/pkgs/by-name/pi/picoclaw/package.nix
@@ -1,9 +1,11 @@
 {
   lib,
   buildGoModule,
+  callPackage,
   fetchFromGitHub,
   olm,
   versionCheckHook,
+  nix-update-script,
 }:
 
 buildGoModule (finalAttrs: {
@@ -23,6 +25,9 @@ buildGoModule (finalAttrs: {
   buildInputs = [ olm ];
 
   preBuild = ''
+    rm -rf web/backend/dist
+    cp -r ${finalAttrs.passthru.frontend} web/backend/dist
+
     go generate ./...
   '';
 
@@ -32,6 +37,12 @@ buildGoModule (finalAttrs: {
     "-X github.com/sipeed/picoclaw/pkg/config.Version=${finalAttrs.version}"
   ];
 
+  postInstall = ''
+    ln -sf $out/bin/{backend,picoclaw-launcher}
+    install -Dm644 web/picoclaw-launcher.png -t $out/share/icons/hicolor/256x256/apps
+    install -Dm444 web/picoclaw-launcher.desktop -t $out/share/applications
+  '';
+
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "version";
@@ -49,6 +60,11 @@ buildGoModule (finalAttrs: {
     in
     [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
 
+  passthru = {
+    frontend = callPackage ./frontend.nix { picoclaw = finalAttrs.finalPackage; };
+    updateScript = nix-update-script { extraArgs = [ "--subpackage=frontend" ]; };
+  };
+
   meta = {
     description = "Tiny, Fast, and Deployable anywhere - automate the mundane, unleash your creativity";
     homepage = "https://github.com/sipeed/picoclaw";
