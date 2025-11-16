From: "Benjamin" <gabonnie1234@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] add final newlines and proper formating
Date: Sun, 16 Nov 2025 07:09:14 +0000
Message-ID: <462157.patch.dded550a4a35@nixpkgs.nixlore.dev>
In-Reply-To: <462157@nixpkgs.nixlore.dev>
References: <462157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462157/commits/dded550a4a35c91ef385e3491ee3bf2a00090927
X-GitHub-Login: t7ru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/check-by-name.sh          |  2 +-
 nixos/modules/services/misc/robloxapid.nix    |  2 +-
 nixos/tests/robloxapid.nix                    | 72 ++++++++++---------
 pkgs/by-name/ro/robloxapid/package.nix        |  4 +-
 .../libraries/readline/update-patch-set.sh    |  2 +-
 5 files changed, 42 insertions(+), 40 deletions(-)

diff --git a/maintainers/scripts/check-by-name.sh b/maintainers/scripts/check-by-name.sh
index bb24eb6878c0..9392f1181526 120000
--- a/maintainers/scripts/check-by-name.sh
+++ b/maintainers/scripts/check-by-name.sh
@@ -1 +1 @@
-../../ci/nixpkgs-vet.sh
\ No newline at end of file
+../../ci/nixpkgs-vet.sh
diff --git a/nixos/modules/services/misc/robloxapid.nix b/nixos/modules/services/misc/robloxapid.nix
index e62f50b0f338..3fd71fe4bde8 100644
--- a/nixos/modules/services/misc/robloxapid.nix
+++ b/nixos/modules/services/misc/robloxapid.nix
@@ -60,4 +60,4 @@ in
       wantedBy = [ "multi-user.target" ];
     };
   };
-}
\ No newline at end of file
+}
diff --git a/nixos/tests/robloxapid.nix b/nixos/tests/robloxapid.nix
index 4dd3a068eab9..50cd8206f50e 100644
--- a/nixos/tests/robloxapid.nix
+++ b/nixos/tests/robloxapid.nix
@@ -4,43 +4,45 @@ pkgs.lib.nixosTest {
   name = "robloxapid";
 
   nodes = {
-    machine = { pkgs, ... }: {
-      imports = [ ../modules/services/misc/robloxapid.nix ];
+    machine =
+      { pkgs, ... }:
+      {
+        imports = [ ../modules/services/misc/robloxapid.nix ];
 
-      services.robloxapid.enable = true;
+        services.robloxapid.enable = true;
 
-      services.robloxapid.configFile = pkgs.writeText "robloxapid-config.json" ''
-{
-  "server": {
-    "categoryCheckInterval": "1m",
-    "dataRefreshInterval": "30m"
-  },
-  "wiki": {
-    "apiUrl": "https://example.org/api.php",
-    "username": "bot",
-    "password": "secret",
-    "namespace": "Module"
-  },
-  "dynamicEndpoints": {
-    "categoryPrefix": "robloxapid-queue",
-    "apiMap": {
-      "badges": "https://badges.roblox.com/v1/badges/%s"
-    },
-    "refreshIntervals": {
-      "badges": "30m",
-      "about": "1h"
-    }
-  },
-  "openCloud": { "apiKey": "dummy" },
-  "roblox": { "cookie": "dummy" }
-}
-'';
-    };
+        services.robloxapid.configFile = pkgs.writeText "robloxapid-config.json" ''
+          {
+            "server": {
+              "categoryCheckInterval": "1m",
+              "dataRefreshInterval": "30m"
+            },
+            "wiki": {
+              "apiUrl": "https://example.org/api.php",
+              "username": "bot",
+              "password": "secret",
+              "namespace": "Module"
+            },
+            "dynamicEndpoints": {
+              "categoryPrefix": "robloxapid-queue",
+              "apiMap": {
+                "badges": "https://badges.roblox.com/v1/badges/%s"
+              },
+              "refreshIntervals": {
+                "badges": "30m",
+                "about": "1h"
+              }
+            },
+            "openCloud": { "apiKey": "dummy" },
+            "roblox": { "cookie": "dummy" }
+          }
+        '';
+      };
   };
 
   testScript = ''
-start_all();
-machine.wait_for_unit("robloxapid.service");
-machine.succeed("systemctl status robloxapid.service");
-'';
-}
\ No newline at end of file
+    start_all();
+    machine.wait_for_unit("robloxapid.service");
+    machine.succeed("systemctl status robloxapid.service");
+  '';
+}
diff --git a/pkgs/by-name/ro/robloxapid/package.nix b/pkgs/by-name/ro/robloxapid/package.nix
index 61e707426dc0..7e79f410319b 100644
--- a/pkgs/by-name/ro/robloxapid/package.nix
+++ b/pkgs/by-name/ro/robloxapid/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-buildGoModule rec {
+buildGoModule {
   pname = "robloxapid";
   version = "0.0.16";
 
@@ -29,4 +29,4 @@ buildGoModule rec {
     maintainers = with lib.maintainers; [ t7ru ];
     platforms = lib.platforms.linux;
   };
-}
\ No newline at end of file
+}
diff --git a/pkgs/development/libraries/readline/update-patch-set.sh b/pkgs/development/libraries/readline/update-patch-set.sh
index d4f5cd2f3126..df0398787609 120000
--- a/pkgs/development/libraries/readline/update-patch-set.sh
+++ b/pkgs/development/libraries/readline/update-patch-set.sh
@@ -1 +1 @@
-../../../shells/bash/update-patch-set.sh
\ No newline at end of file
+../../../shells/bash/update-patch-set.sh
