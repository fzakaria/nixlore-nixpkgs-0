From: "kinnrai" <me@kinnrai.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] python3Packages.mlx{,-bin}: exclude callPackage helpers from tests
Date: Tue, 26 May 2026 15:35:55 +0000
Message-ID: <524484.patch.79b4a3dc4da6@nixpkgs.nixlore.dev>
In-Reply-To: <524484@nixpkgs.nixlore.dev>
References: <524484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524484/commits/79b4a3dc4da624d7632c981b321b7a374706df9b
X-GitHub-Login: kinnrai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mlx/bin.nix     | 11 ++++++-----
 pkgs/development/python-modules/mlx/default.nix |  9 +++++----
 2 files changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/mlx/bin.nix b/pkgs/development/python-modules/mlx/bin.nix
index 8e48a1411eea..de087cb705ee 100644
--- a/pkgs/development/python-modules/mlx/bin.nix
+++ b/pkgs/development/python-modules/mlx/bin.nix
@@ -74,11 +74,12 @@ buildPythonPackage (finalAttrs: {
     };
   };
 
-  passthru.tests = callPackage ./tests.nix {
-    mlx = finalAttrs.finalPackage;
-    metalSupport = true;
-    src = finalAttrs.passthru.srcs.testSource;
-  };
+  passthru.tests.mlxTest =
+    (callPackage ./tests.nix {
+      mlx = finalAttrs.finalPackage;
+      metalSupport = true;
+      src = finalAttrs.passthru.srcs.testSource;
+    }).mlxTest;
 
   meta = {
     description = "Prebuilt MLX wheel for Apple silicon with Metal runtime";
diff --git a/pkgs/development/python-modules/mlx/default.nix b/pkgs/development/python-modules/mlx/default.nix
index d43d963b347d..ee9a3195b4a8 100644
--- a/pkgs/development/python-modules/mlx/default.nix
+++ b/pkgs/development/python-modules/mlx/default.nix
@@ -148,10 +148,11 @@ buildPythonPackage (finalAttrs: {
   passthru = {
     inherit gguf-tools;
 
-    tests = callPackage ./tests.nix {
-      mlx = finalAttrs.finalPackage;
-      inherit (finalAttrs) src;
-    };
+    tests.mlxTest =
+      (callPackage ./tests.nix {
+        mlx = finalAttrs.finalPackage;
+        inherit (finalAttrs) src;
+      }).mlxTest;
 
     updateScript = lib.getExe (writeShellApplication {
       name = "mlx-update";
