From: "Foxocube" <git@foxocube.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Apply suggestions as requested
Date: Mon, 28 Jul 2025 20:50:51 +0000
Message-ID: <429190.patch.78a645a3fe86@nixpkgs.nixlore.dev>
In-Reply-To: <429190@nixpkgs.nixlore.dev>
References: <429190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429190/commits/78a645a3fe86e7aec51b688c04b22dda2d644ac1
X-GitHub-Login: girlpunk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/nh.nix | 29 +++++++++++++++--------------
 1 file changed, 15 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/programs/nh.nix b/nixos/modules/programs/nh.nix
index 6300e620ebdb..a867d17bb857 100644
--- a/nixos/modules/programs/nh.nix
+++ b/nixos/modules/programs/nh.nix
@@ -28,9 +28,9 @@ in
         `nh os switch`. This behaviour can be overriden per-command with environment
         variables that will take priority.
 
-        - `osFlake`: will take priority for `nh os` commands.
-        - `homeFlake`: will take priority for `nh home` commands.
-        - `darwinFlake`: will take priority for `nh darwin` commands.
+        - `NH_OS_FLAKE`: will take priority for `nh os` commands.
+        - `NH_HOME_FLAKE`: will take priority for `nh home` commands.
+        - `NH_DARWIN_FLAKE`: will take priority for `nh darwin` commands.
 
         The formerly valid `FLAKE` is now deprecated by nh, and will cause hard errors
         in future releases if `NH_FLAKE` is not set.
@@ -112,17 +112,18 @@ in
         assertion = cfg.clean.enable -> cfg.enable;
         message = "programs.nh.clean.enable requires programs.nh.enable";
       }
-      map
-      (name: {
-        assertion = cfg.${name} != null -> !(lib.hasSuffix ".nix" cfg.${name});
-        message = "nh.${name} must be a directory, not a nix file";
-      })
-      [
-        "darwinFlake"
-        "flake"
-        "homeFlake"
-        "osFlake"
-      ]
+      (map
+        (name: {
+          assertion = cfg.${name} != null -> !(lib.hasSuffix ".nix" cfg.${name});
+          message = "nh.${name} must be a directory, not a nix file";
+        })
+        [
+          "darwinFlake"
+          "flake"
+          "homeFlake"
+          "osFlake"
+        ]
+      )
     ];
 
     environment = lib.mkIf cfg.enable {
