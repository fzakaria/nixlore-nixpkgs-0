From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/18] python3Packages.langchain-google-genai: apply skipBulkUpdate
Date: Mon, 25 Aug 2025 22:55:19 +0000
Message-ID: <436925.patch.e939491d8a00@nixpkgs.nixlore.dev>
In-Reply-To: <436925@nixpkgs.nixlore.dev>
References: <436925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436925/commits/e939491d8a000e495362284eedc9a9fd7ca13e72
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langchain-google-genai/default.nix     | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-google-genai/default.nix b/pkgs/development/python-modules/langchain-google-genai/default.nix
index 9ebf4abbc76d..37f2485556ba 100644
--- a/pkgs/development/python-modules/langchain-google-genai/default.nix
+++ b/pkgs/development/python-modules/langchain-google-genai/default.nix
@@ -72,8 +72,12 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "langchain_google_genai" ];
 
-  passthru.updateScript = gitUpdater {
-    rev-prefix = "libs/genai/v";
+  passthru = {
+    # python updater script sets the wrong tag
+    skipBulkUpdate = true;
+    updateScript = gitUpdater {
+      rev-prefix = "libs/genai/v";
+    };
   };
 
   meta = {
