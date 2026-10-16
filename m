From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] versitygw: re-enable tests
Date: Fri, 16 Oct 2026 18:14:44 +0000
Message-ID: <574927.patch.2aa31bf617bd@nixpkgs.nixlore.dev>
In-Reply-To: <574927@nixpkgs.nixlore.dev>
References: <574927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574927/commits/2aa31bf617bd10afe2e3d8a9d97f26ad331337bb
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e55ac21e86f162fd4fd4a9130675902e11cf9397)
---
 pkgs/by-name/ve/versitygw/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ve/versitygw/package.nix b/pkgs/by-name/ve/versitygw/package.nix
index 1b569b45971c..df2c75f61e10 100644
--- a/pkgs/by-name/ve/versitygw/package.nix
+++ b/pkgs/by-name/ve/versitygw/package.nix
@@ -19,10 +19,11 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-8WrGFLIoXmHQmyFGhOjBAFkaYZ1xhx0aldpyZULfAL4=";
 
-  subPackages = [ "./cmd/versitygw" ];
-
-  # Require access to online S3 services
-  doCheck = false;
+  excludedPackages = [
+    "plugins/noop"
+    "tests/checker"
+    "tests/rest_scripts"
+  ];
 
   # Needed for "versitygw --version" to not show placeholders
   ldflags = [
@@ -31,10 +32,11 @@ buildGoModule (finalAttrs: {
     "-X main.Version=v${finalAttrs.version}"
   ];
 
-  doInstallCheck = true;
+  # requires real s3
+  checkFlags = [ "-skip=^TestIntegration$" ];
 
+  doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
-
   versionCheckProgramArg = "--version";
 
   passthru = {
