From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/41] python3Packages.langchain-azure-dynamic-sessions: 0.2.0 -> 1.0.4
Date: Wed, 18 Nov 2026 23:30:02 +0000
Message-ID: <590152.patch.665ff00e5b9b@nixpkgs.nixlore.dev>
In-Reply-To: <590152@nixpkgs.nixlore.dev>
References: <590152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590152/commits/665ff00e5b9b45b3b80b454a6385f78397aa78a1
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 34 +++++++++----------
 1 file changed, 17 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-azure-dynamic-sessions/default.nix b/pkgs/development/python-modules/langchain-azure-dynamic-sessions/default.nix
index 5c8f6ba38faf..fb917ce10db3 100644
--- a/pkgs/development/python-modules/langchain-azure-dynamic-sessions/default.nix
+++ b/pkgs/development/python-modules/langchain-azure-dynamic-sessions/default.nix
@@ -4,12 +4,13 @@
   fetchFromGitHub,
 
   # build-system
-  poetry-core,
+  uv-build,
 
   # dependencies
+  azure-core,
   azure-identity,
   langchain-core,
-  langchain-openai,
+  requests,
 
   # tests
   freezegun,
@@ -30,30 +31,29 @@
 
 buildPythonPackage rec {
   pname = "langchain-azure-dynamic-sessions";
-  version = "0.2.0";
+  version = "1.0.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
-    repo = "langchain";
-    tag = "langchain-azure-dynamic-sessions==${version}";
-    hash = "sha256-tgvoOSr4tpi+tFBan+kw8FZUfUJHcQXv9e1nyeGP0so=";
+    repo = "langchain-azure";
+    tag = "libs/azure-dynamic-sessions/v${version}";
+    hash = "sha256-kxj1LotC3MgdWHuOpWHNJvjuCvd/nyLDvmgvm42aA/k=";
   };
 
-  sourceRoot = "${src.name}/libs/partners/azure-dynamic-sessions";
+  sourceRoot = "${src.name}/libs/azure-dynamic-sessions";
 
-  build-system = [ poetry-core ];
+  postPatch = ''
+    sed -i -E 's/"uv_build[^"]*"/"uv_build"/' pyproject.toml
+  '';
 
-  pythonRelaxDeps = [
-    # Each component release requests the exact latest core.
-    # That prevents us from updating individual components.
-    "langchain-core"
-  ];
+  build-system = [ uv-build ];
 
   dependencies = [
+    azure-core
     azure-identity
     langchain-core
-    langchain-openai
+    requests
   ];
 
   nativeCheckInputs = [
@@ -78,15 +78,15 @@ buildPythonPackage rec {
     # python updater script sets the wrong tag
     skipBulkUpdate = true;
     updateScript = gitUpdater {
-      rev-prefix = "langchain-azure-dynamic-sessions==";
+      rev-prefix = "libs/azure-dynamic-sessions/v";
       ignoredVersions = "a|b|dev|rc";
     };
   };
 
   meta = {
     description = "Integration package connecting Azure Container Apps dynamic sessions and LangChain";
-    homepage = "https://github.com/langchain-ai/langchain/tree/master/libs/partners/azure-dynamic-sessions";
-    changelog = "https://github.com/langchain-ai/langchain/releases/tag/${src.tag}";
+    homepage = "https://github.com/langchain-ai/langchain-azure/tree/main/libs/azure-dynamic-sessions";
+    changelog = "https://github.com/langchain-ai/langchain-azure/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       natsukium
