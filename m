From: "Foxocube" <git@foxocube.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nh: Apply PR review comments
Date: Mon, 28 Jul 2025 20:50:50 +0000
Message-ID: <429190.patch.d728e6c6ff4e@nixpkgs.nixlore.dev>
In-Reply-To: <429190@nixpkgs.nixlore.dev>
References: <429190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429190/commits/d728e6c6ff4e90f821f99d6465b303feb44d14bf
X-GitHub-Login: girlpunk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/nh.nix | 62 +++++++++++++++--------------------
 1 file changed, 26 insertions(+), 36 deletions(-)

diff --git a/nixos/modules/programs/nh.nix b/nixos/modules/programs/nh.nix
index 5455c0f8cbb0..6300e620ebdb 100644
--- a/nixos/modules/programs/nh.nix
+++ b/nixos/modules/programs/nh.nix
@@ -112,48 +112,38 @@ in
         assertion = cfg.clean.enable -> cfg.enable;
         message = "programs.nh.clean.enable requires programs.nh.enable";
       }
-
-      {
-        assertion = (cfg.flake != null) -> !(lib.hasSuffix ".nix" cfg.flake);
-        message = "nh.flake must be a directory, not a nix file";
-      }
-      {
-        assertion = (cfg.osFlake != null) -> !(lib.hasSuffix ".nix" cfg.osFlake);
-        message = "nh.osFlake must be a directory, not a nix file";
-      }
-      {
-        assertion = (cfg.homeFlake != null) -> !(lib.hasSuffix ".nix" cfg.homeFlake);
-        message = "nh.homeFlake must be a directory, not a nix file";
-      }
-      {
-        assertion = (cfg.darwinFlake != null) -> !(lib.hasSuffix ".nix" cfg.darwinFlake);
-        message = "nh.darwinFlake must be a directory, not a nix file";
-      }
+      map
+      (name: {
+        assertion = cfg.${name} != null -> !(lib.hasSuffix ".nix" cfg.${name});
+        message = "nh.${name} must be a directory, not a nix file";
+      })
+      [
+        "darwinFlake"
+        "flake"
+        "homeFlake"
+        "osFlake"
+      ]
     ];
 
     environment = lib.mkIf cfg.enable {
       systemPackages = [ cfg.package ];
       variables = lib.mkMerge [
-        lib.mkIf
-        (cfg.flake != null)
-        {
+        (lib.mkIf (cfg.flake != null) {
           NH_FLAKE = cfg.flake;
-        }
-        lib.mkIf
-        (cfg.osFlake != null)
-        {
-          NH_OS_FLAKE = cfg.osFlake;
-        }
-        lib.mkIf
-        (cfg.homeFlake != null)
-        {
-          NH_HOME_FLAKE = cfg.homeFlake;
-        }
-        lib.mkIf
-        (cfg.darwinFlake != null)
-        {
-          NH_DARWIN_FLAKE = cfg.darwinFlake;
-        }
+        })
+        (map
+          (
+            name:
+            lib.mkIf (cfg."${nane}Flake" != null) {
+              "NH_${lib.toUpper name}_FLAKE" = cfg."${name}Flake";
+            }
+          )
+          [
+            "darwin"
+            "home"
+            "os"
+          ]
+        )
       ];
     };
 
