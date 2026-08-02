From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yarn-zpm: add simple package test
Date: Sun, 02 Aug 2026 12:00:44 +0000
Message-ID: <548398.patch.b7ff06865420@nixpkgs.nixlore.dev>
In-Reply-To: <548398@nixpkgs.nixlore.dev>
References: <548398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548398/commits/b7ff0686542079b336cc1d60ab6f0d423131bdba
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yarn-zpm/package.nix | 32 ++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/pkgs/by-name/ya/yarn-zpm/package.nix b/pkgs/by-name/ya/yarn-zpm/package.nix
index 064bc55e440a..388fb901531f 100644
--- a/pkgs/by-name/ya/yarn-zpm/package.nix
+++ b/pkgs/by-name/ya/yarn-zpm/package.nix
@@ -1,7 +1,10 @@
 {
   lib,
   fetchFromGitHub,
+  git,
+  jq,
   nix-update-script,
+  runCommand,
   rustPlatform,
   versionCheckHook,
 }:
@@ -33,6 +36,35 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   passthru = {
     updateScript = nix-update-script { };
+    tests = {
+      simple-test =
+        runCommand "yarn-zpm-simple-test"
+          {
+            nativeBuildInputs = [
+              jq
+              git
+              finalAttrs.finalPackage
+            ];
+          }
+          ''
+            export HOME=$(mktemp -d)
+            git config --global user.name nixbld
+            git config --global user.email nixbld@localhost
+            cat > .yarnrc.yml <<EOF
+            nodeLinker: node-modules
+            EOF
+            yarn init
+            jq -e '.packageManager == "yarn@${finalAttrs.finalPackage.version}.local"' package.json
+            jq '. + {workspaces: ["workspace-test"]}' package.json > package.json.tmp
+            mv package.json.tmp package.json
+            mkdir workspace-test
+            jq -n '{name: "workspace-test"}' > workspace-test/package.json
+            yarn install
+            jq -e '.name == "workspace-test"' node_modules/workspace-test/package.json
+            jq -e '.workspaces | has("workspace-test")' yarn.lock
+            touch $out
+          '';
+    };
   };
 
   meta = {
