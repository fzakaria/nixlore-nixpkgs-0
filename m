From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] kanidm: add EOL notice and set for 1.6
Date: Tue, 12 Aug 2025 14:06:08 +0000
Message-ID: <433105.patch.39c5aa7a5132@nixpkgs.nixlore.dev>
In-Reply-To: <433105@nixpkgs.nixlore.dev>
References: <433105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433105/commits/39c5aa7a5132d7ac098e73257a3096ec5609336a
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8dca13f41473c44054ad10965331424fe8d7d290)
---
 nixos/modules/services/security/kanidm.nix |  2 ++
 pkgs/by-name/ka/kanidm/1_6.nix             |  1 +
 pkgs/by-name/ka/kanidm/README.md           |  1 +
 pkgs/by-name/ka/kanidm/generic.nix         | 30 +++++++++++++++-------
 4 files changed, 25 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
index 970fbbfbb182..f6e8af9e8584 100644
--- a/nixos/modules/services/security/kanidm.nix
+++ b/nixos/modules/services/security/kanidm.nix
@@ -671,6 +671,8 @@ in
   };
 
   config = mkIf (cfg.enableClient || cfg.enableServer || cfg.enablePam) {
+    warnings = lib.optionals (cfg.package.eolMessage != "") [ cfg.package.eolMessage ];
+
     assertions =
       let
         entityList =
diff --git a/pkgs/by-name/ka/kanidm/1_6.nix b/pkgs/by-name/ka/kanidm/1_6.nix
index 4253cebff2a0..894accceda72 100644
--- a/pkgs/by-name/ka/kanidm/1_6.nix
+++ b/pkgs/by-name/ka/kanidm/1_6.nix
@@ -2,4 +2,5 @@ import ./generic.nix {
   version = "1.6.4";
   hash = "sha256-ui3w1HDHXHARsjQ3WtJfZbM7Xgg3ODnUneXJMQwaOMw=";
   cargoHash = "sha256-KJGELBzScwsLd6g3GR9Vk0nfDU2EjZBfXwlXJ+bZb1k=";
+  eolDate = "2025-09-01";
 }
diff --git a/pkgs/by-name/ka/kanidm/README.md b/pkgs/by-name/ka/kanidm/README.md
index c87b4dd4bca7..c4bcd62467e2 100644
--- a/pkgs/by-name/ka/kanidm/README.md
+++ b/pkgs/by-name/ka/kanidm/README.md
@@ -19,6 +19,7 @@ For example, when upgrading from 1.4 -> 1.5
 1. `cp -r pkgs/by-name/ka/kanidm/patches/1_4 pkgs/by-name/ka/kanidm/patches/1_5`
 1. Update `1_5.nix` hashes/paths, and as needed for upstream changes, `generic.nix`
 1. Update `all-packages.nix` to add `kanidm_1_5` and `kanidmWithSecretProvisioning_1_5`, leave default
+1. Update the previous release, e.g. `1_4.nix` and set `eolDate = "YYYY-MM-DD"` where the date is 30 days from release of 1.5.
 1. Create commit, `kanidm_1_5: init at 1.5.0` - this is the only commit that will be backported
 
 ### Update default
diff --git a/pkgs/by-name/ka/kanidm/generic.nix b/pkgs/by-name/ka/kanidm/generic.nix
index ead0050257e2..7c95fa633858 100644
--- a/pkgs/by-name/ka/kanidm/generic.nix
+++ b/pkgs/by-name/ka/kanidm/generic.nix
@@ -3,6 +3,7 @@
   hash,
   cargoHash,
   unsupported ? false,
+  eolDate ? null,
 }:
 
 {
@@ -42,6 +43,13 @@ let
     (./. + "/provision-patches/${versionUnderscored}/oauth2-basic-secret-modify.patch")
     (./. + "/provision-patches/${versionUnderscored}/recover-account.patch")
   ];
+
+  upgradeNote = ''
+    Please upgrade by verifying `kanidmd domain upgrade-check` and choosing the
+    next version with `services.kanidm.package = pkgs.kanidm_1_x;`
+
+    See upgrade guide at https://kanidm.github.io/kanidm/master/server_updates.html
+  '';
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "kanidm" + (lib.optionalString enableSecretProvisioning "-with-secret-provisioning");
@@ -132,10 +140,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     };
 
     updateScript = lib.optionals (!enableSecretProvisioning) (nix-update-script {
-      # avoid spurious releases and tags such as "debs"
       extraArgs = [
         "-vr"
-        "v([0-9\\.]*)"
+        "v(${lib.versions.major kanidm.version}\\.${lib.versions.minor kanidm.version}\\.[0-9]*)"
         "--override-filename"
         "pkgs/by-name/ka/kanidm/${versionUnderscored}.nix"
       ];
@@ -143,27 +150,32 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
     inherit enableSecretProvisioning;
     withSecretProvisioning = kanidm.override { enableSecretProvisioning = true; };
+
+    eolMessage = lib.optionalString (eolDate != null) ''
+      kanidm ${lib.versions.majorMinor version} is deprecated and will reach end-of-life on ${eolDate}
+
+      ${upgradeNote}
+    '';
   };
 
   # can take over 4 hours on 2 cores and needs 16GB+ RAM
   requiredSystemFeatures = [ "big-parallel" ];
 
-  meta = with lib; {
+  meta = {
     changelog = "https://github.com/kanidm/kanidm/releases/tag/v${version}";
     description = "Simple, secure and fast identity management platform";
     homepage = "https://github.com/kanidm/kanidm";
-    license = licenses.mpl20;
-    platforms = platforms.linux ++ platforms.darwin;
-    maintainers = with maintainers; [
+    license = lib.licenses.mpl20;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    maintainers = with lib.maintainers; [
       adamcstephens
       Flakebi
     ];
     knownVulnerabilities = lib.optionals unsupported [
       ''
-        kanidm ${version} has reached EOL.
+        kanidm ${lib.versions.majorMinor version} has reached end-of-life.
 
-        Please upgrade by verifying `kanidmd domain upgrade-check` and choosing the next version with `services.kanidm.package = pkgs.kanidm_1_x;`
-        See upgrade guide at https://kanidm.github.io/kanidm/master/server_updates.html
+        ${upgradeNote}
       ''
     ];
   };
