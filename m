From: "John Wiegley" <johnw@newartisans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] task-master-ai: 0.19.0 -> 0.25.1
Date: Sat, 23 Aug 2025 19:19:30 +0000
Message-ID: <436267.patch.89dab7dab7ea@nixpkgs.nixlore.dev>
In-Reply-To: <436267@nixpkgs.nixlore.dev>
References: <436267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436267/commits/89dab7dab7eafc47d3f6efacb9d5a17778502b89
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/task-master-ai/package.nix | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ta/task-master-ai/package.nix b/pkgs/by-name/ta/task-master-ai/package.nix
index 87aaf1ba4d5c..bf33addd584d 100644
--- a/pkgs/by-name/ta/task-master-ai/package.nix
+++ b/pkgs/by-name/ta/task-master-ai/package.nix
@@ -7,16 +7,16 @@
 }:
 buildNpmPackage (finalAttrs: {
   pname = "task-master-ai";
-  version = "0.19.0";
+  version = "0.25.1";
 
   src = fetchFromGitHub {
     owner = "eyaltoledano";
     repo = "claude-task-master";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-OxfY1F30MKrv6sv3ksEy6wMRpWAg5d47w62dA6IDul8=";
+    tag = "task-master-ai@${finalAttrs.version}";
+    hash = "sha256-7Vs8k8/ym2K+FzX3fAke344S9gEhjPCnzz1z+OlounE=";
   };
 
-  npmDepsHash = "sha256-GStmiG+ZwRQl4pQD3Q0lonCsnwB2ReoC5b9vEPGZ5+o=";
+  npmDepsHash = "sha256-6dPIZtbTmLVrJgaSAZE7pT1+xbKVkBS+UF8xfy/micc=";
 
   dontNpmBuild = true;
 
@@ -24,6 +24,16 @@ buildNpmPackage (finalAttrs: {
 
   passthru.updateScript = nix-update-script { };
 
+  postInstall = ''
+    mkdir -p $out/lib/node_modules/task-master-ai/apps
+    cp -r apps/extension $out/lib/node_modules/task-master-ai/apps/extension
+    cp -r apps/docs $out/lib/node_modules/task-master-ai/apps/docs
+  '';
+
+  env = {
+    PUPPETEER_SKIP_DOWNLOAD = 1;
+  };
+
   meta = with lib; {
     description = "Node.js agentic AI workflow orchestrator";
     homepage = "https://task-master.dev";
