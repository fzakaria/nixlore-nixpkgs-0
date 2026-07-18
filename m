From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] stdenv: inline the replacement stage
Date: Sat, 18 Jul 2026 21:46:23 +0000
Message-ID: <543332.patch.6183cdb31171@nixpkgs.nixlore.dev>
In-Reply-To: <543332@nixpkgs.nixlore.dev>
References: <543332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543332/commits/6183cdb311710a1883044fdc5fbc8f3cbbf18ad2
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The replaceStdenv branch already guarantees that the appended stage is required.

Assisted-by: codex with gpt-5.6-sol-high
---
 pkgs/stdenv/custom/default.nix | 26 --------------------------
 pkgs/stdenv/default.nix        | 21 +++++++++++----------
 2 files changed, 11 insertions(+), 36 deletions(-)
 delete mode 100644 pkgs/stdenv/custom/default.nix

diff --git a/pkgs/stdenv/custom/default.nix b/pkgs/stdenv/custom/default.nix
deleted file mode 100644
index 5f8fedf5dceb..000000000000
--- a/pkgs/stdenv/custom/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  localSystem,
-  crossSystem,
-  config,
-  overlays,
-  bootStages,
-}:
-
-assert crossSystem == localSystem;
-
-bootStages
-++ [
-
-  # Additional stage, built using custom stdenv
-  (vanillaPackages: {
-    inherit config overlays;
-    stdenv =
-      assert vanillaPackages.stdenv.hostPlatform == localSystem;
-      assert vanillaPackages.stdenv.targetPlatform == localSystem;
-      let
-        fn = config.replaceStdenv or null;
-      in
-      if fn == null then vanillaPackages.stdenv else fn { pkgs = vanillaPackages; };
-  })
-
-]
diff --git a/pkgs/stdenv/default.nix b/pkgs/stdenv/default.nix
index 76e441039b34..bc24cd9a198f 100644
--- a/pkgs/stdenv/default.nix
+++ b/pkgs/stdenv/default.nix
@@ -74,20 +74,21 @@ let
 
   stagesCross = import ./cross (commonArgs // { inherit crossOverlays bootStages; });
 
-  stagesCustom = import ./custom {
-    inherit
-      localSystem
-      crossSystem
-      config
-      overlays
-      bootStages
-      ;
-  };
+  replaceStdenvStage =
+    vanillaPackages:
+    assert crossSystem == localSystem;
+    {
+      inherit config overlays;
+      stdenv =
+        assert vanillaPackages.stdenv.hostPlatform == localSystem;
+        assert vanillaPackages.stdenv.targetPlatform == localSystem;
+        config.replaceStdenv { pkgs = vanillaPackages; };
+    };
 
 in
 if useCrossStdenv then
   stagesCross
 else if useCustomStdenv then
-  stagesCustom
+  bootStages ++ [ replaceStdenvStage ]
 else
   bootStages
