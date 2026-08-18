From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fmd-server: init test
Date: Tue, 18 Aug 2026 15:21:47 +0000
Message-ID: <553969.patch.e365d6f78659@nixpkgs.nixlore.dev>
In-Reply-To: <553969@nixpkgs.nixlore.dev>
References: <553969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553969/commits/e365d6f78659f68e697c95141b6300c3adbaaf43
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 nixos/tests/all-tests.nix              |  1 +
 nixos/tests/web-apps/fmd-server.nix    | 29 ++++++++++++++
 pkgs/by-name/fm/fmd-server/package.nix | 53 ++++++++++++++------------
 3 files changed, 59 insertions(+), 24 deletions(-)
 create mode 100644 nixos/tests/web-apps/fmd-server.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 02ed0d9ed077..0f3f5fbb08d3 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -646,6 +646,7 @@ in
   fluent-bit = runTest ./fluent-bit.nix;
   fluentd = runTest ./fluentd.nix;
   fluidd = runTest ./fluidd.nix;
+  fmd-server = runTest ./web-apps/fmd-server.nix;
   fontconfig-bitmap-fonts = runTest ./fontconfig-bitmap-fonts.nix;
   fontconfig-default-fonts = runTest ./fontconfig-default-fonts.nix;
   forgejo = import ./forgejo.nix {
diff --git a/nixos/tests/web-apps/fmd-server.nix b/nixos/tests/web-apps/fmd-server.nix
new file mode 100644
index 000000000000..c10715f47636
--- /dev/null
+++ b/nixos/tests/web-apps/fmd-server.nix
@@ -0,0 +1,29 @@
+{ lib, ... }:
+
+{
+  name = "fmd-server";
+
+  nodes = {
+    machine = {
+      services.fmd-server = {
+        enable = true;
+        settings = {
+          PortInsecure = 80;
+          MetricsAddrPort = "[::1]:9100";
+        };
+      };
+    };
+  };
+
+  testScript = ''
+    machine.wait_for_unit("fmd-server.service")
+
+    machine.wait_for_open_port(80)
+    machine.succeed("curl --fail http://localhost", timeout=10)
+
+    machine.wait_for_open_port(9100)
+    machine.succeed("curl --fail http://localhost:9100/metrics", timeout=10)
+  '';
+
+  meta.maintainers = with lib.maintainers; [ ungeskriptet ];
+}
diff --git a/pkgs/by-name/fm/fmd-server/package.nix b/pkgs/by-name/fm/fmd-server/package.nix
index 32b1c46d4a24..abba2691b292 100644
--- a/pkgs/by-name/fm/fmd-server/package.nix
+++ b/pkgs/by-name/fm/fmd-server/package.nix
@@ -9,6 +9,7 @@
   pnpmConfigHook,
   stdenv,
   versionCheckHook,
+  nixosTests,
 }:
 buildGoModule (
   finalAttrs:
@@ -43,39 +44,43 @@ buildGoModule (
     versionCheckProgramArg = "version";
 
     doInstallCheck = true;
-    passthru.updateScript = nix-update-script { };
+    passthru = {
+      tests = { inherit (nixosTests) fmd-server; };
 
-    passthru.ui = stdenv.mkDerivation {
-      inherit (finalAttrs) version src pnpmDeps;
-      pname = "${finalAttrs.pname}-web-ui";
+      updateScript = nix-update-script { };
 
-      pnpmRoot = "web";
-      distRoot = "dist";
+      ui = stdenv.mkDerivation {
+        inherit (finalAttrs) version src pnpmDeps;
+        pname = "${finalAttrs.pname}-web-ui";
 
-      nativeBuildInputs = [
-        nodejs
-        pnpmConfigHook
-        pnpm_11
-      ];
+        pnpmRoot = "web";
+        distRoot = "dist";
+
+        nativeBuildInputs = [
+          nodejs
+          pnpmConfigHook
+          pnpm_11
+        ];
 
-      buildPhase = ''
-        runHook preBuild
+        buildPhase = ''
+          runHook preBuild
 
-        pushd web
-        pnpm build
-        popd
+          pushd web
+          pnpm build
+          popd
 
-        runHook postBuild
-      '';
+          runHook postBuild
+        '';
 
-      installPhase = ''
-        runHook preInstall
+        installPhase = ''
+          runHook preInstall
 
-        mkdir -p "$out"
-        cp -r '${ui.pnpmRoot}/${ui.distRoot}' "$out"
+          mkdir -p "$out"
+          cp -r '${ui.pnpmRoot}/${ui.distRoot}' "$out"
 
-        runHook postInstall
-      '';
+          runHook postInstall
+        '';
+      };
     };
 
     meta = {
