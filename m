From: "Pasha Fistanto" <fistanto@ibr.cs.tu-bs.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixosTests.syncthing-many-devices: refactor IDsToDelete handling sets
Date: Thu, 05 Mar 2026 13:09:55 +0000
Message-ID: <496885.patch.a3b08b7c25de@nixpkgs.nixlore.dev>
In-Reply-To: <496885@nixpkgs.nixlore.dev>
References: <496885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496885/commits/a3b08b7c25de821931829934b25d72fd4e29c700
X-GitHub-Login: s1syph0s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make it a list and not an attribute set, and create these objects in the
server's config using a single Nix string concatenation, with as much as
possible consistency between devices & folders.
---
 nixos/tests/syncthing/many-devices.nix | 65 +++++++++++++++-----------
 1 file changed, 37 insertions(+), 28 deletions(-)

diff --git a/nixos/tests/syncthing/many-devices.nix b/nixos/tests/syncthing/many-devices.nix
index ec9505e2c4ae..520d11df0502 100644
--- a/nixos/tests/syncthing/many-devices.nix
+++ b/nixos/tests/syncthing/many-devices.nix
@@ -102,10 +102,10 @@ let
       not,
     }:
     lib.pipe IDsToDelete [
-      (lib.mapAttrsToList (
-        t: id:
+      (map (
+        obj:
         checkSettingWithId {
-          inherit t id;
+          inherit (obj) t id;
           inherit not;
         }
       ))
@@ -114,13 +114,19 @@ let
   # These IDs are added to syncthing using the API, similarly to how the
   # generated systemd unit's bash script does it. Only we add it and expect the
   # systemd unit bash script to remove them when executed.
-  IDsToDelete = {
-    # Also created using the syncthing generate command above
-    device = "LZ2CTHT-3W2M7BC-CMKDFZL-DLUQJFS-WJR73PA-NZGODWG-DZBHCHI-OXTQXAK";
-    # Intentionally this is a substring of the IDs of the 'test_folder's, as
-    # explained in: https://github.com/NixOS/nixpkgs/issues/259256
-    folder = "DeleteMe";
-  };
+  IDsToDelete = [
+    {
+      t = "device";
+      id = "LZ2CTHT-3W2M7BC-CMKDFZL-DLUQJFS-WJR73PA-NZGODWG-DZBHCHI-OXTQXAK";
+      # Arbitrary, doesn't really matter
+      name = "DeleteThisDevice";
+    }
+    # Folders' id strings also use for their path when created.
+    {
+      t = "folder";
+      id = "DeleteMe";
+    }
+  ];
   addDeviceToDeleteScript = pkgs.writers.writeBash "syncthing-add-device-to-delete.sh" ''
     set -euo pipefail
 
@@ -141,24 +147,27 @@ let
             --retry 5 --retry-delay 1 --retry-all-errors \
             "$@"
     }
-    curl -d ${
-      lib.escapeShellArg (
-        builtins.toJSON {
-          deviceID = IDsToDelete.device;
-          name = "DeleteMe";
-        }
-      )
-    } \
-        -X POST 127.0.0.1:8384/rest/config/devices
-    curl -d ${
-      lib.escapeShellArg (
-        builtins.toJSON {
-          id = IDsToDelete.folder;
-          path = "/var/lib/syncthing/DeleteMe";
-        }
-      )
-    } \
-        -X POST 127.0.0.1:8384/rest/config/folders
+    ${lib.concatMapStringsSep "\n" (obj: ''
+      curl -d ${
+        lib.escapeShellArg (
+          builtins.toJSON (
+            if obj.t == "device" then
+              {
+                deviceID = obj.id;
+                inherit (obj) name;
+              }
+            else if obj.t == "folder" then
+              {
+                inherit (obj) id;
+                path = "/var/lib/syncthing/${obj.id}";
+              }
+            else
+              throw "unsupported object type ${obj.t}"
+          )
+        )
+      } \
+        -X POST 127.0.0.1:8384/rest/config/${obj.t}s
+    '') IDsToDelete}
   '';
 in
 {
