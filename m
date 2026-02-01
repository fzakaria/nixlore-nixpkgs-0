From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] ci/github-script: pin node 24
Date: Sun, 01 Feb 2026 05:29:49 +0000
Message-ID: <485846.patch.5b95c48771e3@nixpkgs.nixlore.dev>
In-Reply-To: <485846@nixpkgs.nixlore.dev>
References: <485846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485846/commits/5b95c48771e3b5431eb16b80e102ad1be8241f6a
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/github-script/default.nix   | 6 +++---
 ci/github-script/jsconfig.json | 9 ++++++++-
 ci/github-script/shell.nix     | 7 ++++---
 3 files changed, 15 insertions(+), 7 deletions(-)

diff --git a/ci/github-script/default.nix b/ci/github-script/default.nix
index 65a71edceae1..3c4754b2aa4f 100644
--- a/ci/github-script/default.nix
+++ b/ci/github-script/default.nix
@@ -1,14 +1,14 @@
 # Type check the CI scripts in ci/github-script using TypeScript
 {
   importNpmLock,
-  nodejs,
+  nodejs_24,
   runCommand,
   writeShellScriptBin,
 }:
 let
   npmDeps = importNpmLock.buildNodeModules {
     npmRoot = ./.;
-    inherit nodejs;
+    nodejs = nodejs_24;
   };
 
   # Files from ci/ that are referenced by the scripts
@@ -18,7 +18,7 @@ let
 in
 runCommand "typecheck-ci-scripts"
   {
-    nativeBuildInputs = [ nodejs ];
+    nativeBuildInputs = [ nodejs_24 ];
     passthru.driver = writeShellScriptBin "typecheck-ci-scripts" ''
       nix-build --no-out-link "$@" \
         ${toString ./..} -A typecheck-ci-scripts
diff --git a/ci/github-script/jsconfig.json b/ci/github-script/jsconfig.json
index c3ea8cf5e5e3..7377b78a8a83 100644
--- a/ci/github-script/jsconfig.json
+++ b/ci/github-script/jsconfig.json
@@ -4,7 +4,14 @@
     "allowJs": true,
     "noEmit": true,
     "target": "ES2024",
-    "lib": ["ESNext"],
+    "lib": [
+      "es2024",
+      "ESNext.Array",
+      "ESNext.Collection",
+      "ESNext.Error",
+      "ESNext.Iterator",
+      "ESNext.Promise"
+    ],
     "module": "commonjs",
     "moduleResolution": "node",
     "resolveJsonModule": true,
diff --git a/ci/github-script/shell.nix b/ci/github-script/shell.nix
index 82f03de4b1a0..b061045779e5 100644
--- a/ci/github-script/shell.nix
+++ b/ci/github-script/shell.nix
@@ -8,18 +8,19 @@ pkgs.callPackage (
     gh,
     importNpmLock,
     mkShell,
-    nodejs,
+    nodejs_24,
   }:
   mkShell {
     packages = [
       gh
       importNpmLock.hooks.linkNodeModulesHook
-      nodejs
+      nodejs_24
+      (pkgs.callPackage ./. { }).passthru.driver
     ];
 
     npmDeps = importNpmLock.buildNodeModules {
       npmRoot = ./.;
-      inherit nodejs;
+      nodejs = nodejs_24;
     };
   }
 ) { }
