From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos/immich: add ROCm machine-learning options
Date: Tue, 05 May 2026 19:10:38 +0000
Message-ID: <516980.patch.fc87510d2bb0@nixpkgs.nixlore.dev>
In-Reply-To: <516980@nixpkgs.nixlore.dev>
References: <516980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516980/commits/fc87510d2bb0ad6b262428177234f5b2e759e7b1
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/immich.nix | 44 +++++++++++++++++++++-
 nixos/tests/web-apps/immich.nix            |  2 +
 2 files changed, 45 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
index a45a4d5492cc..ab52ad8376f7 100644
--- a/nixos/modules/services/web-apps/immich.nix
+++ b/nixos/modules/services/web-apps/immich.nix
@@ -53,6 +53,22 @@ let
 
   postgresqlPackage =
     if cfg.database.enable then config.services.postgresql.package else pkgs.postgresql;
+
+  machineLearningPackage =
+    if cfg.machine-learning.acceleration == "rocm" then
+      cfg.package.machine-learning.override {
+        python3 = pkgs.python3.override {
+          packageOverrides = _: pyPrev: {
+            onnxruntime = pyPrev.onnxruntime.override {
+              onnxruntime = pkgs.onnxruntime.override {
+                rocmSupport = true;
+              };
+            };
+          };
+        };
+      }
+    else
+      cfg.package.machine-learning;
 in
 {
   imports = [
@@ -198,6 +214,26 @@ in
         // {
           default = true;
         };
+      acceleration = mkOption {
+        type = types.nullOr (types.enum [ "rocm" ]);
+        default = null;
+        example = "rocm";
+        description = ''
+          Hardware acceleration backend for Immich machine learning.
+
+          When set to `rocm`, this sets `DEVICE=rocm` and runs Immich machine learning with a ROCm-enabled `onnxruntime`.
+        '';
+      };
+      hsaGfxVersion = mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        example = "11.0.0";
+        description = ''
+          Override what ROCm detects the GPU model as for Immich machine learning.
+
+          This sets `HSA_OVERRIDE_GFX_VERSION` when non-null. Leave this as `null` to preserve native ROCm gfx detection. For example, RX 7900 XTX users may need `"11.0.0"`.
+        '';
+      };
       environment = mkOption {
         type = types.submodule { freeformType = types.attrsOf types.str; };
         default = { };
@@ -383,6 +419,12 @@ in
       XDG_CACHE_HOME = "/var/cache/immich";
       IMMICH_HOST = "localhost";
       IMMICH_PORT = "3003";
+    }
+    // lib.optionalAttrs (cfg.machine-learning.acceleration == "rocm") {
+      DEVICE = "rocm";
+    }
+    // lib.optionalAttrs (cfg.machine-learning.hsaGfxVersion != null) {
+      HSA_OVERRIDE_GFX_VERSION = cfg.machine-learning.hsaGfxVersion;
     };
 
     systemd.slices.system-immich = {
@@ -428,7 +470,7 @@ in
       wantedBy = [ "multi-user.target" ];
       inherit (cfg.machine-learning) environment;
       serviceConfig = commonServiceConfig // {
-        ExecStart = lib.getExe cfg.package.machine-learning;
+        ExecStart = lib.getExe machineLearningPackage;
         Slice = "system-immich.slice";
         CacheDirectory = "immich";
         User = cfg.user;
diff --git a/nixos/tests/web-apps/immich.nix b/nixos/tests/web-apps/immich.nix
index 406b51600c4e..497b53a64f84 100644
--- a/nixos/tests/web-apps/immich.nix
+++ b/nixos/tests/web-apps/immich.nix
@@ -17,6 +17,7 @@
       services.immich = {
         enable = true;
         environment.IMMICH_LOG_LEVEL = "verbose";
+        machine-learning.hsaGfxVersion = "11.0.0";
         settings = {
           backup.database = {
             enabled = true;
@@ -45,6 +46,7 @@
     machine.wait_for_open_port(2283) # Server
     machine.wait_for_open_port(3003) # Machine learning
     machine.succeed("curl --fail http://localhost:2283/")
+    machine.succeed("systemctl show immich-machine-learning.service -p Environment | grep HSA_OVERRIDE_GFX_VERSION=11.0.0")
 
     machine.succeed("""
       curl -f --json '{ "email": "test@example.com", "name": "Admin", "password": "admin" }' http://localhost:2283/api/auth/admin-sign-up
