From: "azban" <me@azban.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eas-cli: fix missing commands
Date: Fri, 24 Apr 2026 03:13:23 +0000
Message-ID: <512975.patch.56523b744749@nixpkgs.nixlore.dev>
In-Reply-To: <512975@nixpkgs.nixlore.dev>
References: <512975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512975/commits/56523b7447499a4bf1a28a4eafc5c054a55f99bc
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After moving to Yarn 4, "yarn build" is required to build subpackages.
This also adds a test to confirm that the build is configured properly,
as a similar issue has happened once before. This moves to patching
shebangs rather than wrapping the executable so this can execute in a
chroot environment for tests.
---
 pkgs/by-name/ea/eas-cli/package.nix | 30 +++++++++++++++++++++++------
 1 file changed, 24 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ea/eas-cli/package.nix b/pkgs/by-name/ea/eas-cli/package.nix
index fcbe647131d1..8cb83b7f9dd8 100644
--- a/pkgs/by-name/ea/eas-cli/package.nix
+++ b/pkgs/by-name/ea/eas-cli/package.nix
@@ -8,6 +8,8 @@
   makeWrapper,
   pkg-config,
   python3,
+  runCommand,
+  eas-cli,
 }:
 let
   version = "18.7.0";
@@ -54,6 +56,12 @@ stdenv.mkDerivation (finalAttrs: {
     mv "$tmpfile" lerna.json
   '';
 
+  buildPhase = ''
+    runHook preBuild
+    yarn build
+    runHook postBuild
+  '';
+
   # yarnInstallHook strips out build outputs within packages/eas-cli resulting in most commands missing from eas-cli.
   installPhase = ''
     runHook preInstall
@@ -61,16 +69,26 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p $out/lib/node_modules/eas-cli-root
     cp -r . $out/lib/node_modules/eas-cli-root
 
-    runHook postInstall
-  '';
-
-  # postFixup is used to override the symlink created in the fixupPhase
-  postFixup = ''
     mkdir -p $out/bin
+    patchShebangs $out/lib/node_modules/eas-cli-root/packages/eas-cli/bin/run
     ln -sf $out/lib/node_modules/eas-cli-root/packages/eas-cli/bin/run $out/bin/eas
-    wrapProgram $out/bin/eas --suffix PATH : ${lib.makeBinPath [ nodejs ]}
+
+    runHook postInstall
   '';
 
+  passthru.tests = {
+    # CLI command registration is dynamic. There have been multiple issues
+    # where the build succeeds and the CLI executes, but the author does not
+    # catch that the install caused command registration to fail. This tests
+    # that a TOPICS section exists. In the previous failure modes, only a
+    # COMMAND section exists.
+    check-topics = runCommand "${finalAttrs.pname}-check-topics" { nativeBuildInputs = [ eas-cli ]; } ''
+      if eas | grep -q "^TOPICS$"; then
+          touch $out
+      fi
+    '';
+  };
+
   meta = {
     changelog = "https://github.com/expo/eas-cli/releases/tag/v${finalAttrs.version}";
     description = "EAS command line tool from submodule";
