From: "KangaZero" <samuelyongw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whatsapp-electron: 1.1.1 -> 1.2.9
Date: Wed, 05 Aug 2026 08:16:42 +0000
Message-ID: <549441.patch.0f7bd3331bb4@nixpkgs.nixlore.dev>
In-Reply-To: <549441@nixpkgs.nixlore.dev>
References: <549441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549441/commits/0f7bd3331bb402b93018a3f70a0fac7decf68645
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`icon.path` refactored to target `src/main.js` now as upstream has
renamed from `index.js` to `main.js`
---
 pkgs/by-name/wh/whatsapp-electron/icon.patch  | 20 +++++++++----------
 pkgs/by-name/wh/whatsapp-electron/package.nix |  6 +++---
 2 files changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/wh/whatsapp-electron/icon.patch b/pkgs/by-name/wh/whatsapp-electron/icon.patch
index 7a110bb3c156..b173a96ed40a 100644
--- a/pkgs/by-name/wh/whatsapp-electron/icon.patch
+++ b/pkgs/by-name/wh/whatsapp-electron/icon.patch
@@ -1,13 +1,13 @@
-diff --git a/src/index.js b/src/index.js
-index cf77b75..4ceb2da 100644
---- a/src/index.js
-+++ b/src/index.js
-@@ -14,7 +14,7 @@ class WhatsAppElectron
+diff --git a/src/main.js b/src/main.js
+index 339d5a1..0301844 100644
+--- a/src/main.js
++++ b/src/main.js
+@@ -13,7 +13,7 @@ class WhatsAppElectron
  {
  	constructor() {
- 		this.store    = new Store();
--		this.baseIcon = isDev ? path.join(__dirname, "../assets/whatsapp-icon-512x512.png") : path.join(process.resourcesPath, "app.asar.unpacked/assets/whatsapp-icon-512x512.png");
-+		this.baseIcon = isDev ? path.join(__dirname, "../assets/whatsapp-icon-512x512.png") : path.join(app.getAppPath(), "assets/whatsapp-icon-512x512.png");
- 		this.isQuit   = false;
+ 		this.store      = new Store();
+-		this.baseIcon   = !app.isPackaged ? path.join(__dirname, "../assets/whatsapp-icon-512x512.png") : path.join(process.resourcesPath, "app.asar.unpacked/assets/whatsapp-icon-512x512.png");
++		this.baseIcon   = !app.isPackaged ? path.join(__dirname, "../assets/whatsapp-icon-512x512.png") : path.join(app.getAppPath(), "assets/whatsapp-icon-512x512.png");
+ 		this.isQuit     = false;
+ 		this.spellLangs = ["en-US", "pt-BR"];
  
- 		this.bounds = this.store.get("bounds");
diff --git a/pkgs/by-name/wh/whatsapp-electron/package.nix b/pkgs/by-name/wh/whatsapp-electron/package.nix
index d06527c789ba..09227dc1dab3 100644
--- a/pkgs/by-name/wh/whatsapp-electron/package.nix
+++ b/pkgs/by-name/wh/whatsapp-electron/package.nix
@@ -13,18 +13,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "whatsapp";
-  version = "1.1.1";
+  version = "1.2.9";
 
   src = fetchFromGitHub {
     owner = "dagmoller";
     repo = "whatsapp-electron";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-i3rk/wAr2MtJqXv7Z9uG0YzIsvaxrDvcXsXQhDEmzxw=";
+    hash = "sha256-g7EYdPYN1KRS8JQtO0RMkoHyp/2A14YekI1MAzLFoFA=";
   };
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-5AlnAtxiQDbJEbxthGT8DQhZG5tdkrFk0+47czalnlU=";
+    hash = "sha256-Z+dukXaK5V/eWBCyKqp1/Nm9rDQcUqH8XJSi1WqPPL8=";
   };
 
   patches = [ ./icon.patch ];
