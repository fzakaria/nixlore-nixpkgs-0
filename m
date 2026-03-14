From: "dichgrem" <brcefy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gui-for-singbox: 1.19.0 -> 1.21.0
Date: Sat, 14 Mar 2026 09:00:46 +0000
Message-ID: <499782.patch.18e478f0ca0e@nixpkgs.nixlore.dev>
In-Reply-To: <499782@nixpkgs.nixlore.dev>
References: <499782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499782/commits/18e478f0ca0ea5be7195d109d889abe55994ee50
X-GitHub-Login: Dichgrem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/gui-for-singbox/package.nix   | 12 +++++-----
 .../xdg-path-and-restart-patch.patch          | 22 ++-----------------
 2 files changed, 8 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/gu/gui-for-singbox/package.nix b/pkgs/by-name/gu/gui-for-singbox/package.nix
index aa4972bdb927..b0db33032e12 100644
--- a/pkgs/by-name/gu/gui-for-singbox/package.nix
+++ b/pkgs/by-name/gu/gui-for-singbox/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  buildGoModule,
+  buildGo126Module,
   fetchFromGitHub,
   autoPatchelfHook,
   copyDesktopItems,
@@ -18,13 +18,13 @@
 
 let
   pname = "gui-for-singbox";
-  version = "1.19.0";
+  version = "1.21.0";
 
   src = fetchFromGitHub {
     owner = "GUI-for-Cores";
     repo = "GUI.for.SingBox";
     tag = "v${version}";
-    hash = "sha256-CY5i5+ObqPVCPiqHLttjxhMOi9fiHp5HWX33fq43txw=";
+    hash = "sha256-IGsH8QHoj2CvrSEc9eIisxySXQkjPSDBXsCPOXqANVM=";
   };
 
   metaCommon = {
@@ -54,7 +54,7 @@ let
         ;
       pnpm = pnpm_10;
       fetcherVersion = 2;
-      hash = "sha256-AHGPAYw/6FRKO2FY1J84NrLcp+bZOclOF6UFY61npFI=";
+      hash = "sha256-dWqwEnXPT+5N+36szm4AF1ChM9M6UJltct+EtQAofGQ=";
     };
 
     buildPhase = ''
@@ -80,7 +80,7 @@ let
   });
 in
 
-buildGoModule {
+buildGo126Module {
   inherit pname version src;
 
   patches = [ ./xdg-path-and-restart-patch.patch ];
@@ -91,7 +91,7 @@ buildGoModule {
       --subst-var out
   '';
 
-  vendorHash = "sha256-xQ6TeVoBe8906+/5X1q4e5QHVo+KHymB+yoxM+Obk18=";
+  vendorHash = "sha256-EeIxt0BzSaZh1F38btUXN9kAvj12nlqEerVgWVGkiuk=";
 
   nativeBuildInputs = [
     autoPatchelfHook
diff --git a/pkgs/by-name/gu/gui-for-singbox/xdg-path-and-restart-patch.patch b/pkgs/by-name/gu/gui-for-singbox/xdg-path-and-restart-patch.patch
index 0044effd817a..b5d9ed7175c1 100644
--- a/pkgs/by-name/gu/gui-for-singbox/xdg-path-and-restart-patch.patch
+++ b/pkgs/by-name/gu/gui-for-singbox/xdg-path-and-restart-patch.patch
@@ -1,27 +1,9 @@
 --- a/bridge/bridge.go
 +++ b/bridge/bridge.go
-@@ -55,9 +55,14 @@ func CreateApp(fs embed.FS) *App {
- 
- 	app := NewApp()
- 
--	if Env.OS == "darwin" {
--		createMacOSSymlink()
--		createMacOSMenus(app)
-+	if Env.OS == "linux" || Env.OS == "darwin" {
-+		userConfigDir, err := os.UserConfigDir()
-+		if err == nil {
-+			targetPath := filepath.Join(userConfigDir, Env.AppName)
-+			if err := os.MkdirAll(targetPath, 0755); err == nil {
-+				Env.BasePath = targetPath
-+			}
-+		}
- 	}
- 
- 	if Env.OS == "windows" {
-@@ -80,7 +85,10 @@ func (a *App) IsStartup() bool {
- }
+@@ -93,7 +93,10 @@
  
  func (a *App) RestartApp() FlagResult {
+ 	log.Printf("RestartApp")
 -	exePath := Env.BasePath + "/" + Env.AppName
 +	exePath, err := os.Executable()
 +	if err != nil {
