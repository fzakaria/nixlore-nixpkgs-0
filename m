From: "tlvince" <tlvince@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/immich: add machine-learning acceleration options
Date: Fri, 23 Oct 2026 13:51:04 +0000
Message-ID: <516980.c6366462277@nixpkgs.nixlore.dev>
In-Reply-To: <516980@nixpkgs.nixlore.dev>
References: <516980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516980#issuecomment-6366462277
X-GitHub-Login: tlvince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps something like:

```diff
diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
index ad890f60..8bde0dd4 100644
--- a/nixos/modules/services/web-apps/immich.nix
+++ b/nixos/modules/services/web-apps/immich.nix
@@ -53,20 +53,9 @@ let
 
   machineLearningPackage =
     if cfg.machine-learning.acceleration != null then
-      cfg.package.machine-learning.override (prevArgs: {
-        python3 = prevArgs.python3.override (prevPythonArgs: {
-          packageOverrides = lib.composeExtensions (prevPythonArgs.packageOverrides or (_: _: { })) (
-            _: pyPrev: {
-              onnxruntime = pyPrev.onnxruntime.override (prevOnnxArgs: {
-                onnxruntime = prevOnnxArgs.onnxruntime.override {
-                  cudaSupport = cfg.machine-learning.acceleration == "cuda";
-                  rocmSupport = cfg.machine-learning.acceleration == "rocm";
-                };
-              });
-            }
-          );
-        });
-      })
+      cfg.package.machine-learning.override {
+        acceleration = cfg.machine-learning.acceleration;
+      }
     else
       cfg.package.machine-learning;
 in
@@ -234,7 +223,11 @@ in
         description = ''
           Hardware acceleration backend for Immich machine learning.
 
-          When set, this sets `DEVICE` to the selected backend and runs Immich machine learning with an `onnxruntime` package built with the matching accelerator support.
+          When set, the machine learning service runs an
+          `immich-machine-learning` package whose `onnxruntime` is built with the
+          matching execution provider support, mirroring the upstream `"-cuda"`
+          and `"-rocm"` image tags. See
+          {option}`services.immich.accelerationDevices` for device access.
         '';
       };
       hsaGfxVersion = mkOption {
@@ -514,13 +507,19 @@ in
       after = [ "network.target" ] ++ lib.optionals cfg.database.enable [ "postgresql.target" ];
       wantedBy = [ "multi-user.target" ];
       inherit (cfg.machine-learning) environment;
-      serviceConfig = commonServiceConfig // {
-        ExecStart = lib.getExe machineLearningPackage;
-        Slice = "system-immich.slice";
-        CacheDirectory = "immich";
-        User = cfg.user;
-        Group = cfg.group;
-      };
+      serviceConfig =
+        commonServiceConfig
+        // lib.optionalAttrs (cfg.machine-learning.acceleration != null && cfg.accelerationDevices == [ ]) {
+          # Acceleration devices must be reachable for inference.
+          PrivateDevices = false;
+        }
+        // {
+          ExecStart = lib.getExe machineLearningPackage;
+          Slice = "system-immich.slice";
+          CacheDirectory = "immich";
+          User = cfg.user;
+          Group = cfg.group;
+        };
     };
 
     systemd.tmpfiles.settings = {
diff --git a/pkgs/by-name/im/immich-machine-learning/package.nix b/pkgs/by-name/im/immich-machine-learning/package.nix
index d56a2256..cebd2860 100644
--- a/pkgs/by-name/im/immich-machine-learning/package.nix
+++ b/pkgs/by-name/im/immich-machine-learning/package.nix
@@ -4,11 +4,28 @@
   python3,
   nixosTests,
   stdenv,
+  # "cpu" (default), "cuda" or "rocm".
+  acceleration ? "cpu",
 }:
 let
-  python = python3.override {
-    self = python;
-  };
+  python = python3.override (
+    prevPythonArgs:
+    {
+      self = python;
+    }
+    // lib.optionalAttrs (acceleration != "cpu") {
+      packageOverrides = lib.composeExtensions (prevPythonArgs.packageOverrides or (_: _: { })) (
+        _: pyPrev: {
+          onnxruntime = pyPrev.onnxruntime.override (prevOrtArgs: {
+            onnxruntime = prevOrtArgs.onnxruntime.override {
+              cudaSupport = acceleration == "cuda";
+              rocmSupport = acceleration == "rocm";
+            };
+          });
+        }
+      );
+    }
+  );
 in
 python.pkgs.buildPythonApplication rec {
   pname = "immich-machine-learning";
```
