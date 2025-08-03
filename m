From: "Oliver Smith" <ollieparanoid@postmarketos.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] [mobile] skipDisabledFeatures: add skip by func
Date: Sun, 03 Aug 2025 13:21:57 +0000
Message-ID: <430636.patch.851e5052f37e@nixpkgs.nixlore.dev>
In-Reply-To: <430636@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636/commits/851e5052f37e69e5e52daed18ee9321d7cdaeda4
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make it possible to skip features by defining a skip function.
---
 .../src/modules/mobile/mobile.qml             | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/mobile.qml b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/mobile.qml
index e274d53380eb..f21cc1e1cefd 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/mobile.qml
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/mobile.qml
@@ -174,17 +174,28 @@ Page
     function navNextFeature() {
         var id = featureIdByScreen[screen] + 1;
 
-        /* Skip disabled features by checking "config.featureSshd" etc.*/
+        /* Skip disabled features */
         do {
+            /* First letter uppercase */
             var name = features[id]["name"];
-            var configOption = "feature";
-            configOption += name.charAt(0).toUpperCase();
-            configOption += name.slice(1);
+            var nameUp = name.charAt(0).toUpperCase() + name.slice(1);
+
+            /* Check config.Feature<Name> */
+            var configOption = "feature" + nameUp;
             if (config[configOption] === false) {
                 console.log("Skipping feature (disabled in config): " + name);
                 id += 1;
                 continue;
             }
+
+            /* Check skipFeature<Name>() */
+            var funcName = "skipFeature" + nameUp;
+            if (eval("typeof " + funcName) === "function"
+                && eval(funcName + "()")) {
+                console.log("Skipping feature (skip function): " + name);
+                id += 1;
+                continue;
+            }
         } while(false);
 
         console.log("Navigating to feature: " + features[id]["name"]);
