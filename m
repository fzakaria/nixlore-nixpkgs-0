From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] [Backport release-26.05] xcaddy: 0.4.6 -> 0.4.7
Date: Mon, 05 Oct 2026 11:08:46 +0000
Message-ID: <570464.patch.d5a2c59689ef@nixpkgs.nixlore.dev>
In-Reply-To: <570464@nixpkgs.nixlore.dev>
References: <570464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570464/commits/d5a2c59689efee738633fb3a6f13a99ffe07b567
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d8cd5d645718e99d2071b4ef3286b95d01d3f3aa)
---
 .../xc/xcaddy/inject_version_info.diff        | 16 -------------
 pkgs/by-name/xc/xcaddy/package.nix            | 23 ++++++++++---------
 .../xc/xcaddy/use_tmpdir_on_darwin.diff       | 13 -----------
 3 files changed, 12 insertions(+), 40 deletions(-)
 delete mode 100644 pkgs/by-name/xc/xcaddy/inject_version_info.diff
 delete mode 100644 pkgs/by-name/xc/xcaddy/use_tmpdir_on_darwin.diff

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
index 9b0be4e6d9ef..2bbe2ff01cec 100644
--- a/pkgs/by-name/xc/xcaddy/package.nix
+++ b/pkgs/by-name/xc/xcaddy/package.nix
@@ -2,38 +2,39 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "xcaddy";
-  version = "0.4.5";
+  version = "0.4.7";
+
+  __structuredAttrs = true;
 
   subPackages = [ "cmd/xcaddy" ];
 
   src = fetchFromGitHub {
     owner = "caddyserver";
     repo = "xcaddy";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-2cP0bkG16bRdLycLx7gpnQuALgO8hDowp/4cRBO4KuM=";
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
 
-  vendorHash = "sha256-2OZoSOUCkt94uG+54Dx/1di/RZxZ2UOsmTC6YDA5cKo=";
+  vendorHash = "sha256-bZs+2XrwVwfJdNLBZk6FPNi26ctVQ82ywesEU0o5Gkc=";
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
 
   meta = {
     homepage = "https://github.com/caddyserver/xcaddy";
     description = "Build Caddy with plugins";
     mainProgram = "xcaddy";
     license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.stepbrobd ];
   };
 })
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
