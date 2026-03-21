From: "Jules Lamur" <contact@juleslamur.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/bind: fix check of config file
Date: Sat, 21 Mar 2026 14:49:52 +0000
Message-ID: <501959.patch.260d78cbac89@nixpkgs.nixlore.dev>
In-Reply-To: <501959@nixpkgs.nixlore.dev>
References: <501959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501959/commits/260d78cbac89d1684a3435b2642d7d12d45db868
X-GitHub-Login: jlamur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The check was silently failing and did not check anything at all.

Fixes 1020145d49afaccb4fc2ab99d3486503e1c97883
(https://github.com/NixOS/nixpkgs/pull/389406).
---
 nixos/modules/services/networking/bind.nix | 35 ++++++++++++++--------
 1 file changed, 23 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/services/networking/bind.nix b/nixos/modules/services/networking/bind.nix
index 5d1ce87344d2..28b4a1b306bb 100644
--- a/nixos/modules/services/networking/bind.nix
+++ b/nixos/modules/services/networking/bind.nix
@@ -76,25 +76,26 @@ let
     text = ''
       key "rndc-key" {
         algorithm ${bindRndcMacType};
-        secret "0123456789abcdefghijklmnopqrstuvw=";
+        secret "Ini0XSebb9LrYz7zprobBLZ2iwBEK5S9vh9zj/DozR8=";
       };
     '';
   };
 
+  testFakeDir = "/tmp/test-fake-directory-for-named-checkconf";
+
   confFile = pkgs.writeTextFile {
     name = "named.conf";
     checkPhase = ''
-      runHook preCheck
-      echo "Checking named configuration file...";
-      ${lib.getExe' bindPkg "named-checkconf"} -z $target -t ${cfg.directory}
-      runHook postCheck
+      ${lib.optionalString cfg.checkConfig ''
+        echo "Checking named configuration file...";
+        mkdir -p ${testFakeDir}
+        ${lib.getExe' bindPkg "named-checkconf"} -z $target
+      ''}
+
+      substituteInPlace $target \
+        --replace-fail ${testRndcKey} ${bindRndcKeyFile} \
+        --replace-fail ${testFakeDir} ${cfg.directory}
     '';
-    derivationArgs = {
-      doCheck = true;
-      postCheck = ''
-        substituteInPlace $target --replace-fail ${testRndcKey} ${bindRndcKeyFile}
-      '';
-    };
 
     # The include path in the first line will be replaced in the postCheck hook.
     text = ''
@@ -117,7 +118,7 @@ let
         blackhole { badnetworks; };
         forward ${cfg.forward};
         forwarders { ${lib.concatMapStrings (entry: " ${entry}; ") cfg.forwarders} };
-        directory "${cfg.directory}";
+        directory "${testFakeDir}";
         pid-file "/run/named/named.pid";
         ${cfg.extraOptions}
       };
@@ -323,6 +324,16 @@ in
         '';
       };
 
+      checkConfig = lib.mkOption {
+        type = lib.types.bool;
+        default = true;
+        description = ''
+          Check configuration.
+
+          The configuration will not be checked if you override the config file
+          with `configFile`.
+        '';
+      };
     };
 
   };
