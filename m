From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] kanidm: use package version in tests
Date: Fri, 01 Aug 2025 20:06:39 +0000
Message-ID: <430205.patch.9b6cad46ea7f@nixpkgs.nixlore.dev>
In-Reply-To: <430205@nixpkgs.nixlore.dev>
References: <430205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430205/commits/9b6cad46ea7f139329bc067a1abfc7772b841557
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix           | 14 ++++++++++++--
 nixos/tests/kanidm-provisioning.nix | 16 +++++++++-------
 nixos/tests/kanidm.nix              | 16 +++++++++-------
 pkgs/by-name/ka/kanidm/generic.nix  |  3 ++-
 4 files changed, 32 insertions(+), 17 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 76867b74b49d..1279ec80ddc4 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -765,8 +765,18 @@ in
   k3s = handleTest ./k3s { };
   kafka = handleTest ./kafka { };
   kanboard = runTest ./web-apps/kanboard.nix;
-  kanidm = runTest ./kanidm.nix;
-  kanidm-provisioning = runTest ./kanidm-provisioning.nix;
+  kanidm =
+    kanidmVersion:
+    runTest {
+      imports = [ ./kanidm.nix ];
+      _module.args = { inherit kanidmVersion; };
+    };
+  kanidm-provisioning =
+    kanidmVersion:
+    runTest {
+      imports = [ ./kanidm-provisioning.nix ];
+      _module.args = { inherit kanidmVersion; };
+    };
   karma = runTest ./karma.nix;
   kavita = runTest ./kavita.nix;
   kbd-setfont-decompress = runTest ./kbd-setfont-decompress.nix;
diff --git a/nixos/tests/kanidm-provisioning.nix b/nixos/tests/kanidm-provisioning.nix
index b04fb4d65e4a..f51c34eae245 100644
--- a/nixos/tests/kanidm-provisioning.nix
+++ b/nixos/tests/kanidm-provisioning.nix
@@ -1,4 +1,4 @@
-{ pkgs, ... }:
+{ kanidmVersion, pkgs, ... }:
 let
   certs = import ./common/acme/server/snakeoil-certs.nix;
   serverDomain = certs.domain;
@@ -13,6 +13,8 @@ let
   provisionAdminPassword = "very-strong-password-for-admin";
   provisionIdmAdminPassword = "very-strong-password-for-idm-admin";
   provisionIdmAdminPassword2 = "very-strong-alternative-password-for-idm-admin";
+
+  kanidmPackage = pkgs."kanidmWithSecretProvisioning_${kanidmVersion}";
 in
 {
   name = "kanidm-provisioning";
@@ -22,7 +24,7 @@ in
     { pkgs, lib, ... }:
     {
       services.kanidm = {
-        package = pkgs.kanidmWithSecretProvisioning_1_6;
+        package = kanidmPackage;
         enableServer = true;
         serverSettings = {
           origin = "https://${serverDomain}";
@@ -273,11 +275,11 @@ in
 
       users.users.kanidm.shell = pkgs.bashInteractive;
 
-      environment.systemPackages = with pkgs; [
-        kanidm
-        openldap
-        ripgrep
-        jq
+      environment.systemPackages = [
+        kanidmPackage
+        pkgs.openldap
+        pkgs.ripgrep
+        pkgs.jq
       ];
     };
 
diff --git a/nixos/tests/kanidm.nix b/nixos/tests/kanidm.nix
index f2f4981da276..be91be64d2f0 100644
--- a/nixos/tests/kanidm.nix
+++ b/nixos/tests/kanidm.nix
@@ -1,4 +1,4 @@
-{ pkgs, ... }:
+{ kanidmVersion, pkgs, ... }:
 let
   certs = import ./common/acme/server/snakeoil-certs.nix;
   serverDomain = certs.domain;
@@ -13,6 +13,8 @@ let
     cp ${certs."${serverDomain}".cert} $out/snakeoil.crt
     cp ${certs."${serverDomain}".key} $out/snakeoil.key
   '';
+
+  kanidmPackage = pkgs."kanidm_${kanidmVersion}";
 in
 {
   name = "kanidm";
@@ -25,7 +27,7 @@ in
     { pkgs, ... }:
     {
       services.kanidm = {
-        package = pkgs.kanidm_1_6;
+        package = kanidmPackage;
         enableServer = true;
         serverSettings = {
           origin = "https://${serverDomain}";
@@ -44,10 +46,10 @@ in
 
       users.users.kanidm.shell = pkgs.bashInteractive;
 
-      environment.systemPackages = with pkgs; [
-        kanidm
-        openldap
-        ripgrep
+      environment.systemPackages = [
+        kanidmPackage
+        pkgs.openldap
+        pkgs.ripgrep
       ];
     };
 
@@ -55,7 +57,7 @@ in
     { nodes, ... }:
     {
       services.kanidm = {
-        package = pkgs.kanidm_1_6;
+        package = kanidmPackage;
         enableClient = true;
         clientSettings = {
           uri = "https://${serverDomain}";
diff --git a/pkgs/by-name/ka/kanidm/generic.nix b/pkgs/by-name/ka/kanidm/generic.nix
index 4ba7bd113250..0810710fc854 100644
--- a/pkgs/by-name/ka/kanidm/generic.nix
+++ b/pkgs/by-name/ka/kanidm/generic.nix
@@ -136,7 +136,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   passthru = {
     tests = {
-      inherit (nixosTests) kanidm kanidm-provisioning;
+      kanidm = nixosTests.kanidm versionUnderscored;
+      kanidm-provisioning = nixosTests.kanidm-provisioning versionUnderscored;
     };
 
     updateScript = lib.optionals (!enableSecretProvisioning) (nix-update-script {
