From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] nixosTests.syncthing-many-devices: nixfmt
Date: Sat, 20 Dec 2025 01:17:57 +0000
Message-ID: <472564.patch.69c90f23c49e@nixpkgs.nixlore.dev>
In-Reply-To: <472564@nixpkgs.nixlore.dev>
References: <472564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472564/commits/69c90f23c49e0879591f6c014e8d00208e30562e
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8c7309198743ddaf55732d7c2c8f5343678a0545)
---
 nixos/tests/syncthing/many-devices.nix | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/syncthing/many-devices.nix b/nixos/tests/syncthing/many-devices.nix
index 7400a970e256..f644ce1d2bef 100644
--- a/nixos/tests/syncthing/many-devices.nix
+++ b/nixos/tests/syncthing/many-devices.nix
@@ -141,9 +141,23 @@ let
             --retry 5 --retry-delay 1 --retry-all-errors \
             "$@"
     }
-    curl -d ${lib.escapeShellArg (builtins.toJSON { deviceID = IDsToDelete.device; name = "DeleteMe"; })} \
+    curl -d ${
+      lib.escapeShellArg (
+        builtins.toJSON {
+          deviceID = IDsToDelete.device;
+          name = "DeleteMe";
+        }
+      )
+    } \
         -X POST 127.0.0.1:8384/rest/config/devices
-    curl -d ${lib.escapeShellArg (builtins.toJSON { id = IDsToDelete.folder; path = "/var/lib/syncthing/DeleteMe"; })} \
+    curl -d ${
+      lib.escapeShellArg (
+        builtins.toJSON {
+          id = IDsToDelete.folder;
+          path = "/var/lib/syncthing/DeleteMe";
+        }
+      )
+    } \
         -X POST 127.0.0.1:8384/rest/config/folders
   '';
 in
