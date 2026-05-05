From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/immich: add cuda machine-learning acceleration
Date: Tue, 05 May 2026 19:10:39 +0000
Message-ID: <516980.patch.9f538081f107@nixpkgs.nixlore.dev>
In-Reply-To: <516980@nixpkgs.nixlore.dev>
References: <516980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516980/commits/9f538081f1073b1f93d46332452b7d062d0592ce
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/immich.nix | 25 ++++++++++++++++------
 nixos/tests/web-apps/immich.nix            |  3 +--
 2 files changed, 19 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
index ab52ad8376f7..f8f9a31feb0c 100644
--- a/nixos/modules/services/web-apps/immich.nix
+++ b/nixos/modules/services/web-apps/immich.nix
@@ -55,13 +55,14 @@ let
     if cfg.database.enable then config.services.postgresql.package else pkgs.postgresql;
 
   machineLearningPackage =
-    if cfg.machine-learning.acceleration == "rocm" then
+    if cfg.machine-learning.acceleration != null then
       cfg.package.machine-learning.override {
         python3 = pkgs.python3.override {
           packageOverrides = _: pyPrev: {
             onnxruntime = pyPrev.onnxruntime.override {
               onnxruntime = pkgs.onnxruntime.override {
-                rocmSupport = true;
+                cudaSupport = cfg.machine-learning.acceleration == "cuda";
+                rocmSupport = cfg.machine-learning.acceleration == "rocm";
               };
             };
           };
@@ -215,13 +216,18 @@ in
           default = true;
         };
       acceleration = mkOption {
-        type = types.nullOr (types.enum [ "rocm" ]);
+        type = types.nullOr (
+          types.enum [
+            "cuda"
+            "rocm"
+          ]
+        );
         default = null;
-        example = "rocm";
+        example = "cuda";
         description = ''
           Hardware acceleration backend for Immich machine learning.
 
-          When set to `rocm`, this sets `DEVICE=rocm` and runs Immich machine learning with a ROCm-enabled `onnxruntime`.
+          When set, this sets `DEVICE` to the selected backend and runs Immich machine learning with an `onnxruntime` package built with the matching accelerator support.
         '';
       };
       hsaGfxVersion = mkOption {
@@ -312,6 +318,11 @@ in
         assertion = !isPostgresUnixSocket -> cfg.secretsFile != null;
         message = "A secrets file containing at least the database password must be provided when unix sockets are not used.";
       }
+      {
+        assertion =
+          cfg.machine-learning.hsaGfxVersion == null || cfg.machine-learning.acceleration == "rocm";
+        message = "`services.immich.machine-learning.hsaGfxVersion` can only be set when `services.immich.machine-learning.acceleration` is `\"rocm\"`.";
+      }
     ];
 
     services.postgresql = mkIf cfg.database.enable {
@@ -420,8 +431,8 @@ in
       IMMICH_HOST = "localhost";
       IMMICH_PORT = "3003";
     }
-    // lib.optionalAttrs (cfg.machine-learning.acceleration == "rocm") {
-      DEVICE = "rocm";
+    // lib.optionalAttrs (cfg.machine-learning.acceleration != null) {
+      DEVICE = cfg.machine-learning.acceleration;
     }
     // lib.optionalAttrs (cfg.machine-learning.hsaGfxVersion != null) {
       HSA_OVERRIDE_GFX_VERSION = cfg.machine-learning.hsaGfxVersion;
diff --git a/nixos/tests/web-apps/immich.nix b/nixos/tests/web-apps/immich.nix
index 497b53a64f84..b376cddd5af3 100644
--- a/nixos/tests/web-apps/immich.nix
+++ b/nixos/tests/web-apps/immich.nix
@@ -17,7 +17,6 @@
       services.immich = {
         enable = true;
         environment.IMMICH_LOG_LEVEL = "verbose";
-        machine-learning.hsaGfxVersion = "11.0.0";
         settings = {
           backup.database = {
             enabled = true;
@@ -46,7 +45,7 @@
     machine.wait_for_open_port(2283) # Server
     machine.wait_for_open_port(3003) # Machine learning
     machine.succeed("curl --fail http://localhost:2283/")
-    machine.succeed("systemctl show immich-machine-learning.service -p Environment | grep HSA_OVERRIDE_GFX_VERSION=11.0.0")
+    machine.succeed("curl --fail http://localhost:3003/ping")
 
     machine.succeed("""
       curl -f --json '{ "email": "test@example.com", "name": "Admin", "password": "admin" }' http://localhost:2283/api/auth/admin-sign-up
