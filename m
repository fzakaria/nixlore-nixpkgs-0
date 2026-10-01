From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] xcaddy: 0.4.6 -> 0.4.7
Date: Thu, 01 Oct 2026 21:17:13 +0000
Message-ID: <569183.patch.d8cd5d645718@nixpkgs.nixlore.dev>
In-Reply-To: <569183@nixpkgs.nixlore.dev>
References: <569183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569183/commits/d8cd5d645718e99d2071b4ef3286b95d01d3f3aa
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/caddy/plugins.test.nix        |  2 +-
 .../xc/xcaddy/inject_version_info.diff        | 16 --------------
 pkgs/by-name/xc/xcaddy/package.nix            | 22 +++++++++----------
 .../xc/xcaddy/use_tmpdir_on_darwin.diff       | 13 -----------
 4 files changed, 12 insertions(+), 41 deletions(-)
 delete mode 100644 pkgs/by-name/xc/xcaddy/inject_version_info.diff
 delete mode 100644 pkgs/by-name/xc/xcaddy/use_tmpdir_on_darwin.diff

diff --git a/pkgs/by-name/ca/caddy/plugins.test.nix b/pkgs/by-name/ca/caddy/plugins.test.nix
index e34d19fa25b4..70bb530a8480 100644
--- a/pkgs/by-name/ca/caddy/plugins.test.nix
+++ b/pkgs/by-name/ca/caddy/plugins.test.nix
@@ -14,7 +14,7 @@
 
         package = pkgs.caddy.withPlugins {
           plugins = [ "github.com/caddyserver/replace-response@v0.0.0-20250618171559-80962887e4c6" ];
-          hash = "sha256-ZXv/2HW/tiUl9/1xmVjZHjCeuLZknVWN7hM20uJXPto=";
+          hash = "sha256-RvnrhgktjwNkG/3/th2q/ec6g7fMfGn6qLlGcz2B4TI=";
         };
 
         globalConfig = ''
diff --git a/pkgs/by-name/xc/xcaddy/inject_version_info.diff b/pkgs/by-name/xc/xcaddy/inject_version_info.diff
deleted file mode 100644
index 4d87aa687878..000000000000
--- a/pkgs/by-name/xc/xcaddy/inject_version_info.diff
+++ /dev/null
@@ -1,16 +0,0 @@
-diff --git a/cmd/main.go b/cmd/main.go
-index ede7cd8..c553140 100644
---- a/cmd/main.go
-+++ b/cmd/main.go
-@@ -401,8 +401,11 @@ func splitWith(arg string) (module, version, replace string, err error) {
- 	return
- }
-
-+var customVersion string
-+
- // xcaddyVersion returns a detailed version string, if available.
- func xcaddyVersion() string {
-+	return customVersion
- 	mod := goModule()
- 	ver := mod.Version
- 	if mod.Sum != "" {
diff --git a/pkgs/by-name/xc/xcaddy/package.nix b/pkgs/by-name/xc/xcaddy/package.nix
index c73018fc6f83..ae92e2b86dab 100644
--- a/pkgs/by-name/xc/xcaddy/package.nix
+++ b/pkgs/by-name/xc/xcaddy/package.nix
@@ -2,33 +2,33 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "xcaddy";
-  version = "0.4.6";
+  version = "0.4.7";
+
+  __structuredAttrs = true;
 
   subPackages = [ "cmd/xcaddy" ];
 
   src = fetchFromGitHub {
     owner = "caddyserver";
     repo = "xcaddy";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-SXCOKrGaTwcdrVhPenQGjdBaDl8/bUGmm1B3spk8eUA=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-q69Ey6gf/Uyui9x3nKkGFHiwTpMB0N3ix89JLgTsR1A=";
   };
 
-  patches = [
-    ./inject_version_info.diff
-    ./use_tmpdir_on_darwin.diff
-  ];
-
   ldflags = [
     "-s"
-    "-w"
-    "-X github.com/caddyserver/xcaddy/cmd.customVersion=v${finalAttrs.version}"
+    "-X github.com/caddyserver/xcaddy/cmd.CustomVersion=v${finalAttrs.version}"
   ];
 
-  vendorHash = "sha256-K5+Gj4Lqla6q9vx95BtCS67mZMWkMjgIHVYpBUdx/Wc=";
+  vendorHash = "sha256-bZs+2XrwVwfJdNLBZk6FPNi26ctVQ82ywesEU0o5Gkc=";
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
 
   meta = {
     homepage = "https://github.com/caddyserver/xcaddy";
diff --git a/pkgs/by-name/xc/xcaddy/use_tmpdir_on_darwin.diff b/pkgs/by-name/xc/xcaddy/use_tmpdir_on_darwin.diff
deleted file mode 100644
index 064d8feb5a05..000000000000
--- a/pkgs/by-name/xc/xcaddy/use_tmpdir_on_darwin.diff
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/builder.go b/builder.go
-index ed6c5ef..36e8055 100644
---- a/builder.go
-+++ b/builder.go
-@@ -200,7 +200,7 @@ func NewReplace(old, new string) Replace {
- // It is the caller's responsibility to remove the folder when finished.
- func newTempFolder() (string, error) {
- 	var parentDir string
--	if runtime.GOOS == "darwin" {
-+	if false && runtime.GOOS == "darwin" {
- 		// After upgrading to macOS High Sierra, Caddy builds mysteriously
- 		// started missing the embedded version information that -ldflags
- 		// was supposed to produce. But it only happened on macOS after
