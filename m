From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] nixosTests.syncthing-many-devices: nixfmt
Date: Wed, 24 Dec 2025 02:04:19 +0000
Message-ID: <473739.patch.c9eabb5e68a7@nixpkgs.nixlore.dev>
In-Reply-To: <473739@nixpkgs.nixlore.dev>
References: <473739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473739/commits/c9eabb5e68a782f3da6a1c2abce792548367b9eb
X-GitHub-Login: ngaro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8c7309198743ddaf55732d7c2c8f5343678a0545)
---
 nixos/tests/syncthing/many-devices.nix | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/syncthing/many-devices.nix b/nixos/tests/syncthing/many-devices.nix
index dd2d509601a3..b69c06181c9a 100644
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
