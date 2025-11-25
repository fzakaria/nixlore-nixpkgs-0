From: "RXDA" <sxfscool@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gui-for-singbox: 1.13.0 -> 1.15.1
Date: Tue, 25 Nov 2025 01:53:48 +0000
Message-ID: <464771.patch.980b3c9c5f52@nixpkgs.nixlore.dev>
In-Reply-To: <464771@nixpkgs.nixlore.dev>
References: <464771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464771/commits/980b3c9c5f5230c4b2786dedc09ee237e1f9b4d7
X-GitHub-Login: rxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/GUI-for-Cores/GUI.for.SingBox/compare/v1.13.0...v1.15.1
---
 pkgs/by-name/gu/gui-for-singbox/package.nix   |  8 ++--
 .../xdg-path-and-restart-patch.patch          | 47 ++++++++++---------
 2 files changed, 28 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/gu/gui-for-singbox/package.nix b/pkgs/by-name/gu/gui-for-singbox/package.nix
index 9e0b4fcf0533..3a704590eb7a 100644
--- a/pkgs/by-name/gu/gui-for-singbox/package.nix
+++ b/pkgs/by-name/gu/gui-for-singbox/package.nix
@@ -16,13 +16,13 @@
 
 let
   pname = "gui-for-singbox";
-  version = "1.13.0";
+  version = "1.15.1";
 
   src = fetchFromGitHub {
     owner = "GUI-for-Cores";
     repo = "GUI.for.SingBox";
     tag = "v${version}";
-    hash = "sha256-oReDI6w+N82f+DSv1mPvr0hPG7CJ7CbIFljhSNQ86cI=";
+    hash = "sha256-OMZrLceu/7QTyLCPPIIx4c+iyfZlVyOiDKLCTeXoEbE=";
   };
 
   metaCommon = {
@@ -50,7 +50,7 @@ let
         sourceRoot
         ;
       fetcherVersion = 2;
-      hash = "sha256-gSgryNui5uXuJEKoojz+knZ8rlJpjaR2+XF3xTwV5YI=";
+      hash = "sha256-MA0CNF2MTCGvsxvEpRbTFu5Diap4XkIHKnxeROkgwnU=";
     };
 
     buildPhase = ''
@@ -87,7 +87,7 @@ buildGoModule {
       --subst-var out
   '';
 
-  vendorHash = "sha256-3kQWCjxCom/Sb4RzRF55NsDfSA9F9mOLy9sYVFUaevY=";
+  vendorHash = "sha256-A39CVQTWMmOGa/XwM+cZQBsqINiN2UoUYC9voQTL7aU=";
 
   nativeBuildInputs = [
     autoPatchelfHook
diff --git a/pkgs/by-name/gu/gui-for-singbox/xdg-path-and-restart-patch.patch b/pkgs/by-name/gu/gui-for-singbox/xdg-path-and-restart-patch.patch
index bae3b26457e2..0044effd817a 100644
--- a/pkgs/by-name/gu/gui-for-singbox/xdg-path-and-restart-patch.patch
+++ b/pkgs/by-name/gu/gui-for-singbox/xdg-path-and-restart-patch.patch
@@ -1,31 +1,32 @@
 --- a/bridge/bridge.go
 +++ b/bridge/bridge.go
-@@ -41,13 +41,13 @@
- }
-
- func CreateApp(fs embed.FS) *App {
--	exePath, err := os.Executable()
--	if err != nil {
--		panic(err)
-+	Env.AppName = "GUI.for.SingBox"
-+	xdgDataHome := os.Getenv("XDG_DATA_HOME")
-+	if xdgDataHome == "" {
-+		homeDir, _ := os.UserHomeDir()
-+		xdgDataHome = filepath.Join(homeDir, ".local", "share")
+@@ -55,9 +55,14 @@ func CreateApp(fs embed.FS) *App {
+ 
+ 	app := NewApp()
+ 
+-	if Env.OS == "darwin" {
+-		createMacOSSymlink()
+-		createMacOSMenus(app)
++	if Env.OS == "linux" || Env.OS == "darwin" {
++		userConfigDir, err := os.UserConfigDir()
++		if err == nil {
++			targetPath := filepath.Join(userConfigDir, Env.AppName)
++			if err := os.MkdirAll(targetPath, 0755); err == nil {
++				Env.BasePath = targetPath
++			}
++		}
  	}
--
--	Env.BasePath = filepath.Dir(exePath)
--	Env.AppName = filepath.Base(exePath)
-+	Env.BasePath = filepath.Join(xdgDataHome, Env.AppName)
-
- 	if slices.Contains(os.Args, "tasksch") {
- 		Env.FromTaskSch = true
-@@ -76,7 +76,7 @@
+ 
+ 	if Env.OS == "windows" {
+@@ -80,7 +85,10 @@ func (a *App) IsStartup() bool {
  }
-
+ 
  func (a *App) RestartApp() FlagResult {
 -	exePath := Env.BasePath + "/" + Env.AppName
-+	exePath := "@basepath@/bin" + "/" + Env.AppName
-
++	exePath, err := os.Executable()
++	if err != nil {
++		exePath = filepath.Join(Env.BasePath, Env.AppName)
++	}
+ 
  	cmd := exec.Command(exePath)
  	SetCmdWindowHidden(cmd)
