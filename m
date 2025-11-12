From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] python3Packages.langchain-mongodb: switch to new home repo
Date: Wed, 12 Nov 2025 19:23:31 +0000
Message-ID: <461021.patch.9d459aab0107@nixpkgs.nixlore.dev>
In-Reply-To: <461021@nixpkgs.nixlore.dev>
References: <461021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461021/commits/9d459aab010795f295bafc1af6914f08fbceffc5
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langchain-mongodb/default.nix     | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-mongodb/default.nix b/pkgs/development/python-modules/langchain-mongodb/default.nix
index 293aebc76c04..a25566f7de56 100644
--- a/pkgs/development/python-modules/langchain-mongodb/default.nix
+++ b/pkgs/development/python-modules/langchain-mongodb/default.nix
@@ -30,12 +30,12 @@ buildPythonPackage rec {
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
-    repo = "langchain";
-    tag = "langchain-mongodb==${version}";
+    repo = "langchain-mongodb";
+    tag = "libs/langchain-mongodb/v${version}";
     hash = "sha256-Jd9toXkS9dGtSIrJQ/5W+swV1z2BJOJKBtkyGzj3oSc=";
   };
 
-  sourceRoot = "${src.name}/libs/partners/mongodb";
+  sourceRoot = "${src.name}/libs/langchain-mongodb";
 
   build-system = [ poetry-core ];
 
@@ -70,14 +70,14 @@ buildPythonPackage rec {
     # python updater script sets the wrong tag
     skipBulkUpdate = true;
     updateScript = gitUpdater {
-      rev-prefix = "langchain-mongodb==";
+      rev-prefix = "libs/langchain-mongodb/v";
     };
   };
 
   meta = {
-    changelog = "https://github.com/langchain-ai/langchain/releases/tag/${src.tag}";
+    changelog = "https://github.com/langchain-ai/langchain-mongodb/releases/tag/${src.tag}";
     description = "Integration package connecting MongoDB and LangChain";
-    homepage = "https://github.com/langchain-ai/langchain/tree/master/libs/partners/mongodb";
+    homepage = "https://github.com/langchain-ai/langchain-mongodb";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       natsukium
