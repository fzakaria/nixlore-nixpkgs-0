From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] nixosTests.syncthing: avoid `rec`
Date: Tue, 29 Sep 2026 12:45:12 +0000
Message-ID: <568245.patch.53a4ff9dda04@nixpkgs.nixlore.dev>
In-Reply-To: <568245@nixpkgs.nixlore.dev>
References: <568245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568245/commits/53a4ff9dda04247a2e4d69e22926beda6edc3952
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/syncthing/folders.nix | 82 +++++++++++++++++--------------
 nixos/tests/syncthing/main.nix    | 28 ++++++-----
 2 files changed, 60 insertions(+), 50 deletions(-)

diff --git a/nixos/tests/syncthing/folders.nix b/nixos/tests/syncthing/folders.nix
index 9899cd6ead6e..6a2d8070a39c 100644
--- a/nixos/tests/syncthing/folders.nix
+++ b/nixos/tests/syncthing/folders.nix
@@ -39,55 +39,61 @@ let
 
   nodeFolderConfigModules = [
     # "foo" is a folder that is synchronised only between nodes a and b.
-    rec {
-      a = {
-        services.syncthing.settings.folders.foo = {
-          path = "/var/lib/syncthing/foo";
-          devices = [
-            "a"
-            "b"
-          ];
+    (
+      let
+        abFooConfig = {
+          services.syncthing.settings.folders.foo = {
+            path = "/var/lib/syncthing/foo";
+            devices = [
+              "a"
+              "b"
+            ];
+          };
         };
-      };
-
-      b = a;
-
-      c = { };
-    }
+      in
+      {
+        a = abFooConfig;
+        b = abFooConfig;
+        c = { };
+      }
+    )
 
     # "bar" is synchronised between a and c, and between b and c, but c only
     # gets an encrypted copy, and a and b never synchronise directly to each
     # other.
-    rec {
-      a =
-        { config, ... }:
-        {
-          environment.etc.bar-encryption-password.text = testPassword;
-
+    (
+      let
+        abBarConfig =
+          { config, ... }:
+          {
+            environment.etc.bar-encryption-password.text = testPassword;
+
+            services.syncthing.settings.folders.bar = {
+              path = "/var/lib/syncthing/bar";
+              devices = [
+                {
+                  name = "c";
+                  encryptionPasswordFile = "/etc/${config.environment.etc.bar-encryption-password.target}";
+                }
+              ];
+            };
+          };
+      in
+      {
+        a = abBarConfig;
+        b = abBarConfig;
+        c = {
           services.syncthing.settings.folders.bar = {
             path = "/var/lib/syncthing/bar";
             devices = [
-              {
-                name = "c";
-                encryptionPasswordFile = "/etc/${config.environment.etc.bar-encryption-password.target}";
-              }
+              "a"
+              "b"
             ];
+            type = "receiveencrypted";
           };
         };
-
-      b = a;
-
-      c = {
-        services.syncthing.settings.folders.bar = {
-          path = "/var/lib/syncthing/bar";
-          devices = [
-            "a"
-            "b"
-          ];
-          type = "receiveencrypted";
-        };
-      };
-    }
+      }
+    )
 
     # "baz" is synchronised between all three nodes, but has filters on b and c
     # that mean they shouldn't receive certain files.
diff --git a/nixos/tests/syncthing/main.nix b/nixos/tests/syncthing/main.nix
index de45b64cd8e6..55cf5529fc1c 100644
--- a/nixos/tests/syncthing/main.nix
+++ b/nixos/tests/syncthing/main.nix
@@ -6,20 +6,24 @@
     me-and
   ];
 
-  containers = rec {
-    a = { pkgs, ... }: {
-      environment.systemPackages = with pkgs; [
-        curl
-        libxml2
-        syncthing
-      ];
-      services.syncthing = {
-        enable = true;
-        openDefaultPorts = true;
+  containers =
+    let
+      containerModule = { pkgs, ... }: {
+        environment.systemPackages = with pkgs; [
+          curl
+          libxml2
+          syncthing
+        ];
+        services.syncthing = {
+          enable = true;
+          openDefaultPorts = true;
+        };
       };
+    in
+    {
+      a = containerModule;
+      b = containerModule;
     };
-    b = a;
-  };
 
   testScript = ''
     import json
