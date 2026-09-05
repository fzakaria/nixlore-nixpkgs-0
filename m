From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wox: 2.4.6 -> 2.4.7
Date: Sat, 05 Sep 2026 06:03:43 +0000
Message-ID: <560123.patch.324bc7496614@nixpkgs.nixlore.dev>
In-Reply-To: <560123@nixpkgs.nixlore.dev>
References: <560123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560123/commits/324bc74966145617a65326d76970f7f254468c54
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Wox-launcher/Wox/compare/v2.4.6...v2.4.7

Changelog: https://github.com/Wox-launcher/Wox/blob/refs/tags/v2.4.7/CHANGELOG.md
---
 pkgs/by-name/wo/wox/package.nix               |  7 +++--
 pkgs/by-name/wo/wox/plugin-host-nodejs.nix    |  8 +++--
 .../wo/wox/plugin-nodejs-fix-rootDir.patch    | 30 +++++++++++++++++++
 3 files changed, 39 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/wo/wox/plugin-nodejs-fix-rootDir.patch

diff --git a/pkgs/by-name/wo/wox/package.nix b/pkgs/by-name/wo/wox/package.nix
index 83ef4bb84505..f16afd9039f2 100644
--- a/pkgs/by-name/wo/wox/package.nix
+++ b/pkgs/by-name/wo/wox/package.nix
@@ -27,16 +27,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "wox";
-  version = "2.4.6";
+  version = "2.4.7";
 
   src = fetchFromGitHub {
     owner = "Wox-launcher";
     repo = "Wox";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VkzC+GsUAcedWFVjhWAM6LD9y3x50SRmdAkw0csWYH4=";
+    hash = "sha256-xERmX59tBZprs0xuVAf+gjRTgy37HWOQSjEHv0HCKtI=";
   };
 
-  vendorHash = "sha256-jRZY147Z7OBWrHrs1Ljh47bdROsUWUIj2O1B0MOumTw=";
+  vendorHash = "sha256-xrolIqDtEWpdBoYATc72Q75XvRHffLNyCNUJEb1mgnc=";
 
   sourceRoot = "${finalAttrs.src.name}/wox.core";
 
@@ -64,6 +64,7 @@ buildGoModule (finalAttrs: {
     # The program will not run if this is missing.
     mkdir -p resource/ai/skills
     cp -R ${finalAttrs.src}/.agents/skills/wox-plugin-creator resource/ai/skills
+    cp -R ${finalAttrs.src}/.agents/skills/wox-theme-creator resource/ai/skills
   '';
 
   proxyVendor = true;
diff --git a/pkgs/by-name/wo/wox/plugin-host-nodejs.nix b/pkgs/by-name/wo/wox/plugin-host-nodejs.nix
index d9174cebd394..d933ab9004c6 100644
--- a/pkgs/by-name/wo/wox/plugin-host-nodejs.nix
+++ b/pkgs/by-name/wo/wox/plugin-host-nodejs.nix
@@ -38,9 +38,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   preBuild = ''
     # Build the SDK
-    chmod -R +w ../wox.plugin.nodejs
-    (cd ../wox.plugin.nodejs && tsc)
-    chmod -R -w ../wox.plugin.nodejs
+    pushd ../wox.plugin.nodejs
+    chmod -R +w .
+    patch -p2 -i ${./plugin-nodejs-fix-rootDir.patch} && tsc
+    chmod -R -w .
+    popd
 
     # Replace symlink with a real copy so ncc bundles the SDK
     rm -rf node_modules/@wox-launcher/wox-plugin
diff --git a/pkgs/by-name/wo/wox/plugin-nodejs-fix-rootDir.patch b/pkgs/by-name/wo/wox/plugin-nodejs-fix-rootDir.patch
new file mode 100644
index 000000000000..98eef1f830e6
--- /dev/null
+++ b/pkgs/by-name/wo/wox/plugin-nodejs-fix-rootDir.patch
@@ -0,0 +1,30 @@
+Subject: [PATCH] fix(plugin): add rootDir to nodejs
+
+to fix TS5011 with TypeScript 7:
+
+```
+> tsconfig.json:10:5 - error TS5011: The common source directory of 'tsconfig.json' is './src'. The 'rootDir' setting must be explicitly set to this or another path to adjust your output's file layout.
+>   Visit https://aka.ms/ts6 for migration information.
+>
+> 10     "outDir": "./dist",
+>        ~~~~~~~~
+```
+---
+ wox.plugin.nodejs/tsconfig.json | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/wox.plugin.nodejs/tsconfig.json b/wox.plugin.nodejs/tsconfig.json
+index 0ad196f8a..46a7e320b 100644
+--- a/wox.plugin.nodejs/tsconfig.json
++++ b/wox.plugin.nodejs/tsconfig.json
+@@ -8,6 +8,7 @@
+     "module": "NodeNext",
+     "declaration": false,
+     "outDir": "./dist",
++    "rootDir": "./src",
+     "noEmit": false,
+     "strict": true,
+     "noImplicitAny": true,
+-- 
+2.54.0
+
