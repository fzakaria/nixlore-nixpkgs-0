From: "Can H. Tartanoglu" <git@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/immich: preserve machine-learning interpreter and package overlays
Date: Tue, 05 May 2026 19:10:40 +0000
Message-ID: <516980.patch.f370c522716d@nixpkgs.nixlore.dev>
In-Reply-To: <516980@nixpkgs.nixlore.dev>
References: <516980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516980/commits/f370c522716d047e333092288f747671bbd4ebbc
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Published through GitHub’s verified commit API during the hosted-only PR maintenance pass.
---
 nixos/modules/services/web-apps/immich.nix | 26 ++++++++++++----------
 1 file changed, 14 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
index f8f9a31feb0c..f5d464b58f6d 100644
--- a/nixos/modules/services/web-apps/immich.nix
+++ b/nixos/modules/services/web-apps/immich.nix
@@ -56,18 +56,20 @@ let
 
   machineLearningPackage =
     if cfg.machine-learning.acceleration != null then
-      cfg.package.machine-learning.override {
-        python3 = pkgs.python3.override {
-          packageOverrides = _: pyPrev: {
-            onnxruntime = pyPrev.onnxruntime.override {
-              onnxruntime = pkgs.onnxruntime.override {
-                cudaSupport = cfg.machine-learning.acceleration == "cuda";
-                rocmSupport = cfg.machine-learning.acceleration == "rocm";
-              };
-            };
-          };
-        };
-      }
+      cfg.package.machine-learning.override (prevArgs: {
+        python3 = prevArgs.python3.override (prevPythonArgs: {
+          packageOverrides = lib.composeExtensions (prevPythonArgs.packageOverrides or (_: _: { })) (
+            _: pyPrev: {
+              onnxruntime = pyPrev.onnxruntime.override (prevOnnxArgs: {
+                onnxruntime = prevOnnxArgs.onnxruntime.override {
+                  cudaSupport = cfg.machine-learning.acceleration == "cuda";
+                  rocmSupport = cfg.machine-learning.acceleration == "rocm";
+                };
+              });
+            }
+          );
+        });
+      })
     else
       cfg.package.machine-learning;
 in
