From: "airone01" <airone01@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blockbench: 5.1.6 -> 5.2.2
Date: Tue, 03 Nov 2026 15:40:33 +0000
Message-ID: <582726.patch.36ba318e34e9@nixpkgs.nixlore.dev>
In-Reply-To: <582726@nixpkgs.nixlore.dev>
References: <582726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582726/commits/36ba318e34e94aed77023ccaf7df7793e2e687a1
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Bump
- Update `app.asar` patch for codebase changes
- Fix a FreeDesktop icon warning
---
 .../blockbench/dont-assume-opening-app-asar.patch   | 13 ++++++-------
 pkgs/by-name/bl/blockbench/package.nix              | 11 +++++++----
 2 files changed, 13 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/bl/blockbench/dont-assume-opening-app-asar.patch b/pkgs/by-name/bl/blockbench/dont-assume-opening-app-asar.patch
index bb663d2dde2b..306b8ee0c4b9 100644
--- a/pkgs/by-name/bl/blockbench/dont-assume-opening-app-asar.patch
+++ b/pkgs/by-name/bl/blockbench/dont-assume-opening-app-asar.patch
@@ -1,15 +1,14 @@
-diff --git a/js/desktop.js b/js/desktop.js
-index f3fcb25..a92a884 100644
---- a/js/desktop.js
-+++ b/js/desktop.js
-@@ -123,7 +123,9 @@ export function loadOpenWithBlockbenchFile() {
+diff --git a/js/desktop.ts b/js/desktop.ts
+index edd28a5..84d30d4 100644
+--- a/js/desktop.ts
++++ b/js/desktop.ts
+@@ -131,7 +131,8 @@ export function loadOpenWithBlockbenchFile() {
  	})
  	if (electron.process.argv.length >= 2) {
  		let path = electron.process.argv.last();
 -		load(path);
-+		if (!path.endsWith("app.asar")) {
++		if (!path.endsWith("app.asar"))
 +			load(path);
-+		}
  	}
  }
  console.log('Electron '+process.versions.electron+', Node '+process.versions.node)
diff --git a/pkgs/by-name/bl/blockbench/package.nix b/pkgs/by-name/bl/blockbench/package.nix
index 0fa75c7ebcc2..23c7ee8b692c 100644
--- a/pkgs/by-name/bl/blockbench/package.nix
+++ b/pkgs/by-name/bl/blockbench/package.nix
@@ -12,13 +12,13 @@
 
 buildNpmPackage rec {
   pname = "blockbench";
-  version = "5.1.6";
+  version = "5.2.2";
 
   src = fetchFromGitHub {
     owner = "JannisX11";
     repo = "blockbench";
     tag = "v${version}";
-    hash = "sha256-CMLTtwvNMvRULOR9VpsPDOfF7710lxzeSPfArX7MTYE=";
+    hash = "sha256-Vm3n2IgAbmbRNC/RZhgf+XNffgQzPCyumrCQlOCltYw=";
   };
 
   patches = [
@@ -36,7 +36,7 @@ buildNpmPackage rec {
     copyDesktopItems
   ];
 
-  npmDepsHash = "sha256-EYtpxi9sTpn5Xpvf84UGAFkqJS+/p9vHwNUu/Vve4pg=";
+  npmDepsHash = "sha256-92dswMIbCDixBYqruWsZAveewkKlyhdNhCvo5Gt/DNc=";
   makeCacheWritable = true;
 
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
@@ -94,7 +94,10 @@ buildNpmPackage rec {
       icon = "blockbench";
       desktopName = "Blockbench";
       comment = meta.description;
-      categories = [ "3DGraphics" ];
+      categories = [
+        "3DGraphics"
+        "Graphics"
+      ];
       startupWMClass = "Blockbench";
       terminal = false;
     })
