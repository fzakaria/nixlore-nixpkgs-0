From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] python3Packages.langgraph-prebuilt: apply skipBulkUpdate
Date: Tue, 26 Aug 2025 16:40:09 +0000
Message-ID: <437178.patch.02fc1bdb2cb5@nixpkgs.nixlore.dev>
In-Reply-To: <437178@nixpkgs.nixlore.dev>
References: <437178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437178/commits/02fc1bdb2cb5e725769aa031c6b92255741d80fc
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langgraph-prebuilt/default.nix         | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langgraph-prebuilt/default.nix b/pkgs/development/python-modules/langgraph-prebuilt/default.nix
index 0cf2805c131c..59d69db2ba02 100644
--- a/pkgs/development/python-modules/langgraph-prebuilt/default.nix
+++ b/pkgs/development/python-modules/langgraph-prebuilt/default.nix
@@ -89,8 +89,12 @@ buildPythonPackage rec {
     "tests/conftest.py"
   ];
 
-  passthru.updateScript = gitUpdater {
-    rev-prefix = "prebuilt==";
+  passthru = {
+    # python updater script sets the wrong tag
+    skipBulkUpdate = true;
+    updateScript = gitUpdater {
+      rev-prefix = "prebuilt==";
+    };
   };
 
   meta = {
