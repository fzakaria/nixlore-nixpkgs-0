From: "Oliver Smith" <ollieparanoid@postmarketos.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] [mobile] navNextFeature: support skipping features
Date: Sun, 03 Aug 2025 13:21:45 +0000
Message-ID: <430636.patch.bb79dd6a5425@nixpkgs.nixlore.dev>
In-Reply-To: <430636@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636/commits/bb79dd6a54252a9c8dde67c1333e09b0c5919898
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Skip whole features if a featureSshd (example for feature "sshd") or
smilar config key exists and is set to false.
---
 .../src/modules/mobile/mobile.qml                  | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/mobile.qml b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/mobile.qml
index 1d5c63bb251b..0578209311ba 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/mobile.qml
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/mobile.qml
@@ -166,6 +166,20 @@ Page
     }
     function navNextFeature() {
         var id = featureIdByScreen[screen] + 1;
+
+        /* Skip disabled features by checking "config.featureSshd" etc.*/
+        do {
+            var name = features[id]["name"];
+            var configOption = "feature";
+            configOption += name.charAt(0).toUpperCase();
+            configOption += name.slice(1);
+            if (config[configOption] === false) {
+                console.log("Skipping feature (disabled in config): " + name);
+                id += 1;
+                continue;
+            }
+        } while(false);
+
         console.log("Navigating to feature: " + features[id]["name"]);
         return navTo(features[id]["screens"][0]);
     }
