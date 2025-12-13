From: "Boris Dudelsack" <bdudelsack@progeek.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] jetbrains.idea: init at 2025.3
Date: Sat, 13 Dec 2025 17:21:48 +0000
Message-ID: <470498.patch.4eb684d82b65@nixpkgs.nixlore.dev>
In-Reply-To: <470498@nixpkgs.nixlore.dev>
References: <470498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470498/commits/4eb684d82b650ae7641469819aa8f5d2d8f07982
X-GitHub-Login: bdudelsack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add new unified IntelliJ IDEA package. Starting with version 2025.3,
JetBrains offers a unified release combining features from both
Community and Ultimate editions.

https://www.jetbrains.com/idea/
---
 pkgs/applications/editors/jetbrains/bin/ides.json | 12 ++++++++++++
 pkgs/applications/editors/jetbrains/default.nix   |  8 ++++++++
 2 files changed, 20 insertions(+)

diff --git a/pkgs/applications/editors/jetbrains/bin/ides.json b/pkgs/applications/editors/jetbrains/bin/ides.json
index a4ec3d82583f..d96272dfcb0d 100644
--- a/pkgs/applications/editors/jetbrains/bin/ides.json
+++ b/pkgs/applications/editors/jetbrains/bin/ides.json
@@ -90,6 +90,18 @@
       "homepage": "https://www.jetbrains.com/idea/"
     }
   },
+  "idea": {
+    "product": "IntelliJ IDEA",
+    "productShort": "IDEA",
+    "wmClass": "jetbrains-idea",
+    "meta": {
+      "isOpenSource": false,
+      "description": "Unified Java, Kotlin, Groovy and Scala IDE from JetBrains",
+      "maintainers": [ ],
+      "longDescription": "IntelliJ IDEA is a powerful IDE for JVM languages. It provides intelligent coding assistance, refactoring, debugging, and integration with build tools, version control systems, and application servers. Starting with version 2025.3, JetBrains offers a unified release combining features from both Community and Ultimate editions.",
+      "homepage": "https://www.jetbrains.com/idea/"
+    }
+  },
   "mps": {
     "product": "MPS",
     "wmClass": "jetbrains-MPS",
diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
index ccf66339bb76..48cd58d54ebb 100644
--- a/pkgs/applications/editors/jetbrains/default.nix
+++ b/pkgs/applications/editors/jetbrains/default.nix
@@ -293,6 +293,14 @@ rec {
     ];
   };
 
+  idea = buildIdea {
+    pname = "idea";
+    extraBuildInputs = [
+      lldb
+      musl
+    ];
+  };
+
   mps = mkJetBrainsProduct { pname = "mps"; };
 
   phpstorm = mkJetBrainsProduct {
