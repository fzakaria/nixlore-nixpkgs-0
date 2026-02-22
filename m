From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.markdown-preview-nvim: use yarnConfigHook
Date: Sun, 22 Feb 2026 15:28:08 +0000
Message-ID: <493064.patch.4cd2fa40c461@nixpkgs.nixlore.dev>
In-Reply-To: <493064@nixpkgs.nixlore.dev>
References: <493064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493064/commits/4cd2fa40c4619de566159ae7dd03b1e74f94ec87
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addresses #324246 .
---
 .../editors/vim/plugins/overrides.nix         | 20 ++++----
 .../markdown-preview-nvim/package.json        | 48 -------------------
 2 files changed, 12 insertions(+), 56 deletions(-)
 delete mode 100644 pkgs/applications/editors/vim/plugins/patches/markdown-preview-nvim/package.json

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 9735adc0505a..0d034d4a55dd 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -10,7 +10,7 @@
   replaceVars,
   # Language dependencies
   fetchYarnDeps,
-  mkYarnModules,
+  yarnConfigHook,
   python3,
   # Misc dependencies
   charm-freeze,
@@ -1951,14 +1951,18 @@ assertNoAdditions {
   markdown-preview-nvim =
     let
       # We only need its dependencies `node-modules`.
-      nodeDep = mkYarnModules rec {
-        inherit (super.markdown-preview-nvim) pname version;
-        packageJSON = ./patches/markdown-preview-nvim/package.json;
-        yarnLock = "${super.markdown-preview-nvim.src}/yarn.lock";
-        offlineCache = fetchYarnDeps {
-          inherit yarnLock;
+      nodeDep = stdenv.mkDerivation {
+        inherit (super.markdown-preview-nvim) pname version src;
+        nativeBuildInputs = [
+          yarnConfigHook
+        ];
+        yarnOfflineCache = fetchYarnDeps {
+          yarnLock = "${super.markdown-preview-nvim.src}/yarn.lock";
           hash = "sha256-kzc9jm6d9PJ07yiWfIOwqxOTAAydTpaLXVK6sEWM8gg=";
         };
+        installPhase = ''
+          cp -r node_modules $out
+        '';
       };
     in
     super.markdown-preview-nvim.overrideAttrs {
@@ -1968,7 +1972,7 @@ assertNoAdditions {
         })
       ];
       postInstall = ''
-        ln -s ${nodeDep}/node_modules $out/app
+        cp -r ${nodeDep} $out/app/node_modules
       '';
 
       nativeBuildInputs = [ nodejs ];
diff --git a/pkgs/applications/editors/vim/plugins/patches/markdown-preview-nvim/package.json b/pkgs/applications/editors/vim/plugins/patches/markdown-preview-nvim/package.json
deleted file mode 100644
index 4dba5c951f6f..000000000000
--- a/pkgs/applications/editors/vim/plugins/patches/markdown-preview-nvim/package.json
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  "name": "markdown-preview",
-  "version": "0.0.10",
-  "description": "markdown preview plugin for (neo)vim",
-  "bin": "./app/server.js",
-  "repository": "https://github.com/iamcco/markdown-preview.nvim.git",
-  "author": "年糕小豆汤 <ooiss@qq.com>",
-  "license": "MIT",
-  "private": true,
-  "scripts": {
-    "watch": "tsc -w -p ./",
-    "build-app": "cd app && rm -rf ./.next && next build && next export",
-    "build-lib": "tsc -p ./",
-    "build": "tsc -p ./ && cd app && rm -rf ./.next && next build && next export && yarn && pkg --targets node16-linux-x64,node16-macos-x64,node16-win-x64 --out-path ./bin . && rm -rf ./node_modules ./.next"
-  },
-  "dependencies": {
-    "@chemzqm/neovim": "^5.7.9",
-    "chart.js": "^2.7.3",
-    "highlight.js": "^10.4.1",
-    "log4js": "^6.4.0",
-    "markdown-it": "^12.3.2",
-    "markdown-it-anchor": "^5.2.4",
-    "markdown-it-deflist": "^2.0.3",
-    "markdown-it-emoji": "^1.4.0",
-    "markdown-it-footnote": "^3.0.1",
-    "markdown-it-task-lists": "^2.1.1",
-    "markdown-it-toc-done-right": "^4.0.1",
-    "md-it-meta": "^0.0.2",
-    "msgpack-lite": "^0.1.26",
-    "next": "^7.0.2",
-    "next-routes": "^1.4.2",
-    "plantuml-encoder": "^1.4.0",
-    "react": "^16.5.2",
-    "react-dom": "^16.5.2",
-    "socket.io": "^2.1.1",
-    "socket.io-client": "^2.1.1"
-  },
-  "devDependencies": {
-    "@types/node": "16",
-    "pkg": "^5.6.0",
-    "prettier": "^2.6.2",
-    "tslint": "^6.1.3",
-    "tslint-config-prettier": "^1.18.0",
-    "tslint-plugin-prettier": "^2.3.0",
-    "typescript": "^4.6.4",
-    "yuuko-tsconfig": "^1.0.0"
-  }
-}
